"use strict";

// Arma la base de los tests (cvp_test_db) a partir del dump que genera `npm run dump`.
// Uso: npm run test:db:preparar [-- --recrear]
// El servidor sale de db.host y db.port de local-config.yaml (es al que se van a conectar los tests).
// Pregunta el usuario y la contraseña de un superusuario de PostgreSQL; si están las variables PGUSER y PGPASSWORD no pregunta.
// El rol cvpowner (el dueño de la base, con el que se conectan los tests) se crea con la contraseña de db.password de local-config.yaml.
// Los catálogos que necesitan los tests los inserta el propio test (src/test/catalogo.ts).

import * as ChildProcess from "child_process";
import * as Fs from "fs";
import * as MiniTools from "mini-tools";
import * as Readline from "readline";
import { Writable } from "stream";

const BASE = 'cvp_test_db'; // el nombre está fijado en test.ts: nunca apuntar a una base en uso
const ARCHIVO_DUMP = 'local-db-dump.sql';
const SALIDA_NULA = process.platform === 'win32' ? 'NUL' : '/dev/null';
const ESCAPE = '\x1b';
const SALTO_DE_LINEA = '\r\n';

type ConfigDb = {host?:string, port?:number|string, user?:string, password?:string};
type Conexion = {host:string, port:string, usuario:string, clave:string};
type ResultadoPsql = {estado:number|null, salida:string, errores:string};
type Preguntador = {preguntar:(texto:string, oculto:boolean)=>Promise<string>, cerrar:()=>void};

// una sola lectura de teclado para todas las preguntas; con oculto no se muestra lo que se escribe.
// readline escribe la pregunta, los códigos de control y cada letra tipeada por separado: en modo oculto sólo se descartan las letras.
function abrirPreguntador():Preguntador{
    var silenciar = false;
    var pregunta = '';
    var salida = new Writable({
        write(trozo:Buffer|string, _codificacion:BufferEncoding, listo:(error?:Error|null)=>void):void{
            var texto = trozo.toString();
            if(!silenciar || texto.startsWith(ESCAPE) || texto === pregunta || texto === SALTO_DE_LINEA){
                process.stdout.write(texto);
            }else if(texto.startsWith(pregunta)){
                process.stdout.write(pregunta); // al redibujar la línea readline repite la pregunta seguida de lo escrito
            }
            listo();
        }
    });
    var lectura = Readline.createInterface({input: process.stdin, output: salida, terminal: true});
    return {
        preguntar: (texto:string, oculto:boolean)=>new Promise<string>(resolver=>{
            pregunta = texto;
            silenciar = oculto;
            lectura.question(texto, respuesta=>{
                silenciar = false;
                resolver(respuesta);
            });
        }),
        cerrar: ()=>lectura.close(),
    };
}

async function leerConfigDb():Promise<ConfigDb>{
    var config:{db:ConfigDb} = await MiniTools.readConfig([{db:{}}, 'local-config']);
    return config.db;
}

async function pedirConexion(db:ConfigDb):Promise<Conexion>{
    var usuario = process.env.PGUSER;
    var clave = process.env.PGPASSWORD;
    if(!usuario || !clave){
        if(!process.stdin.isTTY){
            throw new Error('Sin terminal interactiva hay que definir PGUSER y PGPASSWORD');
        }
        var host = db.host || 'localhost';
        var port = String(db.port || 5432);
        console.log(`Servidor ${host}:${port} (de local-config.yaml).`);
        console.log('Para crear la base hace falta un superusuario de PostgreSQL (el usuario y la contraseña no se guardan).');
        var preguntador = abrirPreguntador();
        try{
            usuario = usuario || (await preguntador.preguntar('Usuario de PostgreSQL [postgres]: ', false)).trim() || 'postgres';
            clave = clave || await preguntador.preguntar(`Contraseña de ${usuario}: `, true);
        }finally{
            preguntador.cerrar();
        }
    }
    return {host: db.host || 'localhost', port: String(db.port || 5432), usuario, clave};
}

function psql(conexion:Conexion, argumentos:string[]):ResultadoPsql{
    var resultado = ChildProcess.spawnSync('psql',
        ['-w', '-X', '-h', conexion.host, '-p', conexion.port, '-U', conexion.usuario, ...argumentos], {
        encoding: 'utf8',
        maxBuffer: 1024*1024*512,
        env: {...process.env, PGPASSWORD: conexion.clave, PGCLIENTENCODING: 'UTF8'},
    });
    if(resultado.error){
        throw new Error(`No se pudo ejecutar psql (¿está en el PATH?): ${resultado.error.message}`);
    }
    return {estado: resultado.status, salida: resultado.stdout.trim(), errores: resultado.stderr};
}

function sentencia(conexion:Conexion, sql:string):ResultadoPsql{
    var r = psql(conexion, ['-d', 'postgres', '-At', '-c', sql]);
    if(r.estado !== 0){
        throw new Error(`Falló "${sql}": ${r.errores.trim()}`);
    }
    return r;
}

function literal(texto:string):string{
    return "'" + texto.replace(/'/g, "''") + "'";
}

async function preparar():Promise<void>{
    var db = await leerConfigDb();
    if(db.user !== 'cvpowner' || !db.password){
        throw new Error('local-config.yaml tiene que tener db.user: cvpowner y su db.password: los tests se conectan con ese rol');
    }
    if(!Fs.existsSync(ARCHIVO_DUMP)){
        throw new Error(`No existe ${ARCHIVO_DUMP}. Se genera con npm run dump (el script test:db:preparar ya lo hace).`);
    }
    var conexion = await pedirConexion(db);
    var existe = sentencia(conexion, `select 1 from pg_database where datname = '${BASE}'`).salida === '1';
    if(existe){
        if(!process.argv.includes('--recrear')){
            throw new Error(`${BASE} ya existe. Para borrarla y armarla de nuevo: npm run test:db:preparar -- --recrear`);
        }
        console.log(`Borrando ${BASE}`);
        sentencia(conexion, `drop database "${BASE}" with (force)`);
    }
    // el dump trabaja como cvpowner y sus roles son compartidos por todas las bases del servidor
    // si el rol ya existe no se toca su contraseña
    sentencia(conexion, `do $$ begin if not exists (select 1 from pg_roles where rolname = 'cvpowner') then create role cvpowner login password ${literal(db.password)}; end if; end $$`);
    sentencia(conexion, `create database "${BASE}" owner cvpowner template template0 encoding 'UTF8'`);
    // en producción esto está configurado en el rol cvpowner; acá queda en la base de tests para no depender de eso
    sentencia(conexion, `alter database "${BASE}" set search_path to ipcba, cvp, comun, public`);
    console.log(`Cargando ${ARCHIVO_DUMP} en ${BASE}`);
    var carga = psql(conexion, ['-d', BASE, '-q', '-o', SALIDA_NULA, '-f', ARCHIVO_DUMP]);
    var errores = carga.errores.split(/\r?\n/).filter(linea=>/ERROR/.test(linea));
    if(errores.length){
        console.log(errores.slice(0, 10).join('\n'));
        throw new Error(`La carga dio ${errores.length} errores`);
    }
    console.log(`${BASE} lista. Los catálogos los agrega el test al correr: npm run test:db`);
}

preparar().catch(err=>{
    console.error(err instanceof Error ? err.message : err);
    process.exitCode = 1;
});
