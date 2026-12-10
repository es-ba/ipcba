"use strict";

/**
 * Recorrido del dispositivo móvil contra la base: preparar, cargar, respaldar y descargar.
 * Se ejecuta desde test.ts, sobre el período, los informantes y el panel que éste genera.
 */

import * as pg from "pg-promise-strict";
import * as Assert from "assert";
import { Estructura, HojaDeRuta, RelAtr, RelInf, RelPre, RelVis } from "../unlogged/dm-tipos";
import { cargarProcedimientos, Contexto, Procedimientos } from "./unit/app-de-prueba";

// la hoja de ruta que arma la base trae además el período y la visita en cada registro
type ConVisita = {periodo:string, visita:number};
type HdrDeBase = HojaDeRuta & {
    informantes:(RelInf & {formularios:(RelVis & ConVisita)[], observaciones:(RelPre & ConVisita & {atributos:(RelAtr & ConVisita)[]})[]})[]
};
type Preparada = {status:string, estructura:Estructura, hdr:HdrDeBase};

const PK_TAREA = {periodo:'a1900m01', panel:1, tarea:1};
const TOKEN = 'TEST token';
const ENCUESTADOR = '-902';
const RECEPCIONISTA = '-901';

export function testsDelDM(obtenerCliente:()=>pg.Client){
    describe("dispositivo móvil", function(){
        var client:pg.Client;
        var procedimientos:Procedimientos;
        var contexto:Contexto;
        var hdr:HdrDeBase;
        /** como en el servidor, cada procedimiento corre en su propia transacción */
        async function ejecutar<T>(accion:string, parametros:object):Promise<T>{
            await client.query(`COMMIT`).execute();
            await client.query(`BEGIN`).execute();
            try{
                var resultado = await procedimientos.ejecutar<T>(accion, contexto, parametros);
                await client.query(`COMMIT`).execute();
                return resultado;
            }catch(err){
                await client.query(`ROLLBACK`).execute();
                throw err;
            }finally{
                await client.query(`BEGIN`).execute();
            }
        }
        async function valor<T>(sql:string, parametros:unknown[] = []):Promise<T>{
            return (await client.query(sql, parametros).fetchUniqueValue()).value;
        }
        function precio(informante:number, producto:string){
            return client.query(
                `SELECT precio::float, tipoprecio, comentariosrelpre FROM relpre WHERE periodo=$1 AND informante=$2 AND producto=$3 AND observacion=1`,
                [PK_TAREA.periodo, informante, producto]
            ).fetchUniqueRow().then(result=>result.row);
        }
        before(async function(){
            this.timeout(60000);
            client = obtenerCliente();
            procedimientos = await cargarProcedimientos();
            contexto = procedimientos.contexto(client, 'programador', 'test_recepcion');
            // la base vincula personas con instalaciones, hay que soltar el vínculo antes de borrar
            await client.query(`UPDATE personal SET id_instalacion = null WHERE id_instalacion IN (SELECT id_instalacion FROM instalaciones WHERE token_instalacion = $1)`, [TOKEN]).execute();
            await client.query(`DELETE FROM instalaciones WHERE token_instalacion = $1`, [TOKEN]).execute();
            await client.query(`DELETE FROM personal WHERE nombre like 'TEST %'`).execute();
            await client.query(
                `INSERT INTO personal (persona, labor, nombre, apellido, username) VALUES
                    ($1, 'R', 'TEST Recepcion', 'TEST', 'test_recepcion'),
                    ($2, 'E', 'TEST Encuestador', 'TEST', 'test_encuestador')`,
                [RECEPCIONISTA, ENCUESTADOR]
            ).execute();
            await client.query(`UPDATE reltar SET encuestador=$1 WHERE periodo=$2 AND panel=$3 AND tarea=$4`,
                [ENCUESTADOR, PK_TAREA.periodo, PK_TAREA.panel, PK_TAREA.tarea]).execute();
        });
        it("prepara la estructura y la hoja de ruta", async function(){
            this.timeout(20000);
            var result = await ejecutar<Preparada>('dm2_preparar', {...PK_TAREA, informante:null, visita:null, demo:false});
            Assert.strictEqual(result.status, 'ok');
            hdr = result.hdr;
            Assert.deepStrictEqual(hdr.informantes.map(i=>i.informante).sort(), [888001, 888002]);
            Assert.deepStrictEqual(Object.keys(result.estructura.productos).sort(), ['P01', 'P02', 'P03']);
            Assert.strictEqual(result.estructura.tipoPrecioPredeterminado.tipoprecio, 'P');
            Assert.ok(await valor(`SELECT archivo_hdr is not null AND archivo_estructura is not null FROM reltar WHERE periodo='a1900m01' AND panel=1 AND tarea=1`));
        });
        it("registra la carga en una instalación", async function(){
            await client.query(
                `INSERT INTO instalaciones (token_instalacion, fecha_hora, encuestador, ipad, version_sistema, token_original)
                    VALUES ($1, current_timestamp, $2, 'TEST', 'TEST', $1)`,
                [TOKEN, ENCUESTADOR]
            ).execute();
            Assert.strictEqual(await ejecutar('dm2_cargar', {...PK_TAREA, token_instalacion:TOKEN}), 'ok');
            Assert.ok(await valor(`SELECT cargado is not null AND descargado is null FROM reltar WHERE periodo='a1900m01' AND panel=1 AND tarea=1`));
        });
        it("guarda el backup del dispositivo", async function(){
            Assert.strictEqual(await ejecutar('dm2_backup_hacer', {token_instalacion:TOKEN, hoja_de_ruta:hdr}), 'backup completado');
            Assert.ok(await valor(`SELECT backup is not null AND fecha_backup is not null FROM reltar WHERE periodo='a1900m01' AND panel=1 AND tarea=1`));
        });
        it("descarga lo relevado", async function(){
            this.timeout(20000);
            hdr.informantes.forEach(informante=>{
                informante.observaciones_campo = 'TEST campo';
                informante.formularios.forEach(formulario=>formulario.razon = 1);
                informante.observaciones.filter(o=>o.producto=='P02' && o.observacion==1).forEach(observacion=>{
                    observacion.tipoprecio = 'P';
                    observacion.precio = 33;
                    observacion.comentariosrelpre = 'subió à';
                });
            });
            Assert.strictEqual(await ejecutar('dm2_descargar', {token_instalacion:TOKEN, hoja_de_ruta:hdr, custom_data:false, current_token:null}), 'descarga completa');
            var guardado = await precio(888001, 'P02');
            Assert.strictEqual(guardado.precio, 33);
            Assert.strictEqual(guardado.tipoprecio, 'P');
            // se conservan los acentos del castellano y se simplifican otros caracteres
            Assert.strictEqual(guardado.comentariosrelpre, 'subió á');
            Assert.strictEqual(await valor(`SELECT recepcionista::text FROM relvis WHERE periodo='a1900m01' AND informante=888001 AND formulario=-71`), RECEPCIONISTA);
            Assert.strictEqual(await valor(`SELECT observaciones_campo FROM relpantarinf WHERE periodo='a1900m01' AND informante=888001`), 'TEST campo');
        });
        it("no descarga dos veces la misma carga", async function(){
            var mensaje = await ejecutar<string>('dm2_descargar', {token_instalacion:TOKEN, hoja_de_ruta:hdr, custom_data:false, current_token:null});
            Assert.match(mensaje, /No se pudo descargar/);
        });
        it("no permite blanquear una carga ya descargada", async function(){
            await Assert.rejects(ejecutar('dm2_carga_blanquear', PK_TAREA), /Solo se permiten blanquear/);
        });
    });
}
