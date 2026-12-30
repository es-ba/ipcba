"use strict";

import * as Assert from "assert";
import * as fs from "fs";
import * as path from "path";
import { Estructura, HojaDeRuta } from "../../unlogged/dm-tipos";
import { estructura, prodAtr } from "./dm-de-prueba";
import { limpiarVariables, myFalso, definirGlobal, restaurarGlobales, Parametros } from "./navegador-simulado";

type DmServicio = typeof import("../../unlogged/dm-servicio");
type DmNavegacion = typeof import("../../unlogged/dm-navegacion");
type DmReact = typeof import("../../unlogged/dm-react");

const RAIZ:string = path.resolve(__dirname, "../../../../");

var servicio:DmServicio;
var navegacion:DmNavegacion;
var dm:DmReact;
var atributoApp:string|null = null;
var eventos:string[] = [];
var ventana = {ultimoStore:0, navigator:{onLine:true}, dispatchEvent:(evento:Event)=>{ eventos.push(evento.type); return true; }};

const ESTRUCTURA:Estructura = estructura([prodAtr(1)]);
const HDR = {periodo:'a2026m12', panel:1, tarea:1} as unknown as HojaDeRuta;

function instalado(){
    myFalso.setLocalVar('ipc2.0-token_instalacion', 'tk');
    myFalso.setLocalVar('ipc2.0-ipad', 'ipad7');
    myFalso.setLocalVar('ipc2.0-encuestador', '12');
}

function conHoja(){
    myFalso.setLocalVar(dm.LOCAL_STORAGE_STATE_NAME, HDR);
    myFalso.setLocalVar(dm.LOCAL_STORAGE_ESTRUCTURA_NAME, ESTRUCTURA);
}

describe("DM: navegación entre pantallas", function(){
    this.timeout(20000);
    var destinos:string[];
    var recargas:number;
    before(function(){
        definirGlobal('myOwn', myFalso);
        definirGlobal('window', ventana);
        navegacion = require("../../unlogged/dm-navegacion");
    });
    after(function(){
        restaurarGlobales();
    });
    beforeEach(function(){
        destinos = [];
        eventos.length = 0;
        recargas = 0;
        definirGlobal('history', {replaceState:(_estado:unknown, _titulo:string, url:string)=>{ destinos.push(url); }});
        definirGlobal('location', {hash:'', pathname:'/ipc/dm', search:'?x=1', reload:()=>{ recargas++; }});
    });
    afterEach(function(){
        restaurarGlobales();
        definirGlobal('myOwn', myFalso);
        definirGlobal('window', ventana);
    });
    it("sin hash, o con un hash que no es de pantallas, se muestra la hoja de ruta", function(){
        Assert.strictEqual(navegacion.pantallaDesdeHash(''), 'hoja-de-ruta');
        Assert.strictEqual(navegacion.pantallaDesdeHash('#'), 'hoja-de-ruta');
        Assert.strictEqual(navegacion.pantallaDesdeHash('#w=path&path=/dm'), 'hoja-de-ruta');
        Assert.strictEqual(navegacion.pantallaDesdeHash('#pantalla=inventada'), 'hoja-de-ruta');
        Assert.strictEqual(navegacion.pantallaDesdeHash('#pantalla=toString'), 'hoja-de-ruta');
    });
    it("sin hoja de ruta cargada el inicio es sincronizar, y la hoja de ruta no se puede mostrar", function(){
        Assert.strictEqual(navegacion.pantallaAMostrar('', false), 'sincronizar');
        Assert.strictEqual(navegacion.pantallaAMostrar('#pantalla=hoja-de-ruta', false), 'sincronizar');
        Assert.strictEqual(navegacion.pantallaAMostrar('#pantalla=instalar', false), 'instalar');
        Assert.strictEqual(navegacion.pantallaAMostrar('#pantalla=vaciar', false), 'vaciar');
        Assert.strictEqual(navegacion.pantallaAMostrar('#pantalla=opciones', false), 'opciones');
    });
    it("con hoja de ruta cargada el inicio es la hoja de ruta", function(){
        Assert.strictEqual(navegacion.pantallaAMostrar('', true), 'hoja-de-ruta');
        Assert.strictEqual(navegacion.pantallaAMostrar('#pantalla=sincronizar', true), 'sincronizar');
    });
    it("el hash de cada pantalla vuelve a la misma pantalla", function(){
        Object.keys(navegacion.TITULOS_DE_PANTALLA).forEach(pantalla=>{
            Assert.strictEqual(navegacion.pantallaDesdeHash(navegacion.hashDePantalla(pantalla as keyof typeof navegacion.TITULOS_DE_PANTALLA)), pantalla);
        });
    });
    it("instalar, sincronizar y vaciar son pantallas de servicio; la hoja de ruta no", function(){
        Assert.deepStrictEqual(navegacion.PANTALLAS_DE_SERVICIO, ['instalar', 'sincronizar', 'vaciar']);
        Assert.strictEqual(navegacion.pantallaDeServicio('sincronizar'), true);
        Assert.strictEqual(navegacion.pantallaDeServicio('hoja-de-ruta'), false);
    });
    it("irAPantalla reemplaza la dirección (no suma historial) y avisa el cambio, sin recargar", function(){
        navegacion.irAPantalla('vaciar');
        Assert.deepStrictEqual(destinos, ['/ipc/dm?x=1#pantalla=vaciar']);
        Assert.deepStrictEqual(eventos, [navegacion.EVENTO_CAMBIO_DE_PANTALLA]);
        Assert.strictEqual(recargas, 0);
    });
    it("irAPantalla a la hoja de ruta deja la dirección sin hash", function(){
        navegacion.irAPantalla('hoja-de-ruta');
        Assert.deepStrictEqual(destinos, ['/ipc/dm?x=1']);
    });
    it("volver a la hoja de ruta recargando saca el hash", function(){
        navegacion.volverAHojaDeRutaRecargando();
        Assert.deepStrictEqual(destinos, ['/ipc/dm?x=1']);
        Assert.strictEqual(recargas, 1);
    });
});

describe("DM: instalar, sincronizar y vaciar", function(){
    this.timeout(20000);
    before(function(){
        definirGlobal('myOwn', myFalso);
        definirGlobal('window', ventana);
        dm = require("../../unlogged/dm-react");
        servicio = require("../../unlogged/dm-servicio");
    });
    after(function(){
        restaurarGlobales();
    });
    beforeEach(function(){
        limpiarVariables();
        myFalso.ajax = {};
        atributoApp = '#26-12-22';
        definirGlobal('document', {body:{getAttribute:(nombre:string)=>nombre=='app-version' ? atributoApp : null}});
    });
    afterEach(function(){
        // sólo la global document; las demás las restaura after
        Reflect.deleteProperty(globalThis, 'document');
    });

    describe("compatibilidad con lo que ya guardan los dispositivos", function(){
        it("las claves del dispositivo no cambian: los dispositivos en campo ya las tienen guardadas", function(){
            Assert.deepStrictEqual(
                [
                    servicio.CLAVE_ID_INSTALACION, servicio.CLAVE_TOKEN_INSTALACION, servicio.CLAVE_FECHA_HORA_INSTALACION, servicio.CLAVE_ENCUESTADOR,
                    servicio.CLAVE_IPAD, servicio.CLAVE_DESCARGADO, servicio.CLAVE_VACIADO
                ],
                [
                    'ipc2.0-id_instalacion', 'ipc2.0-token_instalacion', 'ipc2.0-fecha_hora_instalacion', 'ipc2.0-encuestador',
                    'ipc2.0-ipad', 'ipc2.0-descargado', 'ipc2.0-vaciado'
                ]
            );
        });
        it("dm-react lee las mismas claves de token, descargado y vaciado", function(){
            var fuente:string = fs.readFileSync(path.join(RAIZ, "src/unlogged/dm-react.ts"), "utf8");
            [servicio.CLAVE_TOKEN_INSTALACION, servicio.CLAVE_DESCARGADO, servicio.CLAVE_VACIADO].forEach(clave=>{
                Assert.ok(fuente.includes(`'${clave}'`), clave);
            });
        });
    });

    describe("instalar", function(){
        it("sin advertencias: se puede instalar y avisa que está todo bien", function(){
            var preparacion = servicio.interpretarPreparacion({tiene_ipad_sin_descargar:[], tiene_otro_ipad:[], supera_tolerancia:false, supera_advertencia:false});
            Assert.strictEqual(preparacion.puedeInstalar, true);
            Assert.deepStrictEqual(preparacion.avisos.map(aviso=>aviso.tipo), ['all-ok']);
        });
        it("con la fecha y hora fuera de tolerancia no se puede instalar, y no dice que está todo bien", function(){
            var preparacion = servicio.interpretarPreparacion({tiene_ipad_sin_descargar:[], tiene_otro_ipad:[], supera_tolerancia:true, supera_advertencia:true});
            Assert.strictEqual(preparacion.puedeInstalar, false);
            Assert.deepStrictEqual(preparacion.avisos.map(aviso=>aviso.tipo), ['danger']);
        });
        it("las advertencias se muestran todas, en orden, se puede instalar y no dice que está todo bien", function(){
            var persona = {nombre_encuestador:'Ana', apellido_encuestador:'Paz', ipad:'ipad3'};
            var preparacion = servicio.interpretarPreparacion({tiene_ipad_sin_descargar:[{...persona, periodo:'a2026m11', panel:3, tarea:7}], tiene_otro_ipad:[persona], supera_tolerancia:false, supera_advertencia:true});
            Assert.strictEqual(preparacion.puedeInstalar, true);
            Assert.deepStrictEqual(preparacion.avisos.map(aviso=>aviso.tipo), ['warning', 'warning', 'warning'], 'la hoja sin descargar en otro lado es informativa: lo que se pierde en este dispositivo lo frena el forzar local');
            Assert.ok(preparacion.avisos[0].texto.includes('Ana Paz') && preparacion.avisos[0].texto.includes('ipad3'));
            Assert.ok(preparacion.avisos[0].texto.includes('(período a2026m11, panel 3, tarea 7)'), preparacion.avisos[0].texto);
        });
        it("prepara la instalación con la fecha del dispositivo", async function(){
            var recibido:Parametros|null = null;
            myFalso.ajax.instalacion_preparar = async parametros=>{
                recibido = parametros;
                return {tiene_ipad_sin_descargar:[], tiene_otro_ipad:[], supera_tolerancia:false, supera_advertencia:false};
            };
            var preparacion = await servicio.prepararInstalacion('12', 'ipad7');
            Assert.strictEqual(preparacion.puedeInstalar, true);
            Assert.strictEqual(recibido!.numero_encuestador, '12');
            Assert.strictEqual(recibido!.numero_ipad, 'ipad7');
            Assert.ok(Math.abs((recibido!.fecha_ipad as {getTime:()=>number}).getTime() - Date.now()) < 60000);
        });
        it("al instalar guarda el token y deja el dispositivo sin hoja de ruta, sin marca de descargado y sin marca de vaciado", async function(){
            myFalso.setLocalVar('ipc2.0-token_instalacion', 'anterior');
            myFalso.setLocalVar('ipc2.0-descargado', true);
            myFalso.setLocalVar('ipc2.0-vaciado', true);
            conHoja();
            var recibido:Parametros|null = null;
            myFalso.ajax.instalacion_crear = async parametros=>{
                recibido = parametros;
                return {id_instalacion:5, token_instalacion:'nuevo', fecha_hora:{toYmdHms:()=>'2026-12-23 10:00:00'}, encuestador:'12', ipad:'ipad7'};
            };
            await servicio.instalarDispositivo('12', 'ipad7');
            Assert.deepStrictEqual(recibido, {numero_encuestador:'12', numero_ipad:'ipad7', token_original:'anterior', version_sistema:'#26-12-22'});
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-id_instalacion'), 5);
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-token_instalacion'), 'nuevo');
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-fecha_hora_instalacion'), '2026-12-23 10:00:00');
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-encuestador'), '12');
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-ipad'), 'ipad7');
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-descargado'), null);
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-vaciado'), null);
            Assert.strictEqual(myFalso.getLocalVar(dm.LOCAL_STORAGE_STATE_NAME), null);
        });
        it("si el servidor rechaza la instalación no cambia nada de lo guardado", async function(){
            instalado();
            myFalso.ajax.instalacion_crear = async ()=>{ throw new Error('no autorizado'); };
            await Assert.rejects(servicio.instalarDispositivo('12', 'ipad7'), /no autorizado/);
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-token_instalacion'), 'tk');
        });
        it("el dispositivo está instalado sólo con token, ipad y encuestador", function(){
            Assert.strictEqual(servicio.dispositivoInstalado(), null);
            myFalso.setLocalVar('ipc2.0-token_instalacion', 'tk');
            myFalso.setLocalVar('ipc2.0-ipad', 'ipad7');
            Assert.strictEqual(servicio.dispositivoInstalado(), null);
            myFalso.setLocalVar('ipc2.0-encuestador', '12');
            Assert.deepStrictEqual(servicio.dispositivoInstalado(), {token:'tk', ipad:'ipad7', encuestador:'12'});
        });
    });

    describe("hoja de ruta cargada", function(){
        it("sin hoja de ruta no hay nada cargado", function(){
            instalado();
            Assert.strictEqual(servicio.hojaDeRutaCargada(), null);
        });
        it("con una hoja de ruta dice cuál es y si ya se descargó", function(){
            instalado();
            conHoja();
            Assert.deepStrictEqual(servicio.hojaDeRutaCargada(), {periodo:'a2026m12', panel:1, tarea:1, descargada:false});
            myFalso.setLocalVar('ipc2.0-descargado', true);
            Assert.strictEqual(servicio.hojaDeRutaCargada()!.descargada, true);
        });
        it("un dispositivo vaciado no tiene hoja de ruta cargada", function(){
            instalado();
            conHoja();
            servicio.vaciarDispositivo();
            Assert.strictEqual(servicio.hojaDeRutaCargada(), null);
        });
    });

    describe("advertencia de reinstalación", function(){
        var actual = {token:'tk', ipad:'ipad7', encuestador:'12'};
        it("dice de quién es el dispositivo y qué hoja de ruta tiene", function(){
            var texto = servicio.advertenciaDeReinstalacion(actual, {periodo:'a2026m12', panel:1, tarea:2, descargada:false});
            Assert.ok(texto.includes('encuestador 12, dispositivo ipad7'));
            Assert.ok(texto.includes('a2026m12 (panel 1, tarea 2) sin descargar'));
            Assert.ok(texto.includes('reemplaza la instalación actual'));
            Assert.ok(servicio.advertenciaDeReinstalacion(actual, {periodo:'a2026m12', panel:1, tarea:2, descargada:true}).includes('ya descargada'));
        });
        it("sin hoja de ruta lo dice", function(){
            Assert.ok(servicio.advertenciaDeReinstalacion(actual, null).includes('no tiene hoja de ruta cargada'));
        });
        it("es riesgosa (danger) sólo si hay una hoja de ruta sin descargar; si no, es una advertencia", function(){
            Assert.strictEqual(servicio.tipoDeAvisoDeReinstalacion({periodo:'a2026m12', panel:1, tarea:2, descargada:false}), 'danger');
            Assert.strictEqual(servicio.tipoDeAvisoDeReinstalacion({periodo:'a2026m12', panel:1, tarea:2, descargada:true}), 'warning');
            Assert.strictEqual(servicio.tipoDeAvisoDeReinstalacion(null), 'warning');
        });
        it("sólo hay que forzar la reinstalación si se perdería lo relevado (hoja de ruta sin descargar)", function(){
            Assert.strictEqual(servicio.reinstalacionRequiereForzar({periodo:'a2026m12', panel:1, tarea:2, descargada:false}), true);
            Assert.strictEqual(servicio.reinstalacionRequiereForzar({periodo:'a2026m12', panel:1, tarea:2, descargada:true}), false);
            Assert.strictEqual(servicio.reinstalacionRequiereForzar(null), false);
        });
    });

    describe("sincronizar", function(){
        it("sin instalar no se puede sincronizar", function(){
            Assert.strictEqual(servicio.situacionSincronizacion(), 'sin-instalar');
        });
        it("sin hoja de ruta se puede cargar", function(){
            instalado();
            Assert.strictEqual(servicio.situacionSincronizacion(), 'por-cargar');
        });
        it("con una hoja de ruta sin descargar sólo se puede descargar", function(){
            instalado();
            conHoja();
            Assert.strictEqual(servicio.situacionSincronizacion(), 'por-descargar');
        });
        it("con la hoja de ruta ya descargada se puede cargar otra", function(){
            instalado();
            conHoja();
            myFalso.setLocalVar('ipc2.0-descargado', true);
            Assert.strictEqual(servicio.situacionSincronizacion(), 'por-cargar');
        });
        it("consulta al servidor con el token de instalación", async function(){
            var recibido:Parametros|null = null;
            myFalso.ajax.hojaderuta_traer2 = async parametros=>{ recibido = parametros; return {periodo:'a2026m12', panel:1, tarea:1}; };
            Assert.strictEqual((await servicio.consultarCarga('tk')).periodo, 'a2026m12');
            Assert.deepStrictEqual(recibido, {token_instalacion:'tk'});
        });
        it("si la hoja de ruta está cargada en otro dispositivo sin descargar, hay que forzar", function(){
            var info = {periodo:'a2026m12', panel:1, tarea:1, cargado:true, descargado:false, id_instalacion:3, ipad:'ipad2', encuestador_instalacion:'9', nombre:'Ana', apellido:'Paz'};
            Assert.strictEqual(servicio.cargadaEnOtroDispositivo(info), true);
            Assert.strictEqual(servicio.cargadaEnOtroDispositivo({...info, descargado:true}), false);
            Assert.strictEqual(servicio.cargadaEnOtroDispositivo({...info, cargado:false}), false);
            Assert.strictEqual(servicio.cargadaEnOtroDispositivo({...info, id_instalacion:null}), false);
        });
        it("cargar deja la hoja de ruta y su estructura en el dispositivo, sin marca de descargada ni de vaciada", async function(){
            instalado();
            myFalso.setLocalVar('ipc2.0-descargado', true);
            myFalso.setLocalVar('ipc2.0-vaciado', true);
            var llamadas:string[] = [];
            myFalso.ajax.dm2_cargar = async parametros=>{
                llamadas.push('dm2_cargar');
                Assert.deepStrictEqual(parametros, {periodo:'a2026m12', panel:1, tarea:1, token_instalacion:'tk'});
                return 'ok';
            };
            myFalso.ajax.hdr_json_leer = async parametros=>{
                llamadas.push('hdr_json_leer');
                Assert.deepStrictEqual(parametros, {periodo:'a2026m12', panel:1, tarea:1});
                return HDR;
            };
            var info = {periodo:'a2026m12', panel:1, tarea:1, cargado:false, descargado:false, id_instalacion:null, ipad:null, encuestador_instalacion:null, nombre:null, apellido:null};
            await servicio.cargarHojaDeRuta('tk', info, async (periodo, panel, tarea)=>{
                llamadas.push(`estructura ${periodo} ${panel} ${tarea}`);
                return ESTRUCTURA;
            });
            Assert.deepStrictEqual(llamadas, ['dm2_cargar', 'hdr_json_leer', 'estructura a2026m12 1 1']);
            Assert.deepStrictEqual(myFalso.getLocalVar(dm.LOCAL_STORAGE_STATE_NAME), HDR);
            Assert.deepStrictEqual(myFalso.getLocalVar(dm.LOCAL_STORAGE_ESTRUCTURA_NAME), ESTRUCTURA);
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-descargado'), false);
            Assert.strictEqual(myFalso.getLocalVar('ipc2.0-vaciado'), false);
            Assert.strictEqual(dm.hayHojaDeRuta(), true);
        });
        it("si la carga falla no deja a medias lo guardado", async function(){
            instalado();
            myFalso.ajax.dm2_cargar = async ()=>{ throw new Error('sin permiso'); };
            var info = {periodo:'a2026m12', panel:1, tarea:1, cargado:false, descargado:false, id_instalacion:null, ipad:null, encuestador_instalacion:null, nombre:null, apellido:null};
            await Assert.rejects(servicio.cargarHojaDeRuta('tk', info, async ()=>ESTRUCTURA), /sin permiso/);
            Assert.strictEqual(myFalso.getLocalVar(dm.LOCAL_STORAGE_STATE_NAME), null);
        });
        it("descargar con éxito marca la hoja de ruta como descargada", async function(){
            instalado();
            conHoja();
            var recibido:Parametros|null = null;
            myFalso.ajax.dm2_descargar = async parametros=>{ recibido = parametros; return 'descarga completa'; };
            Assert.strictEqual(await servicio.descargarHojaDeRuta('tk'), 'descarga completa');
            Assert.deepStrictEqual(recibido, {token_instalacion:'tk', hoja_de_ruta:HDR, custom_data:false, current_token:null});
            Assert.strictEqual(dm.hdrEstaDescargada(), true);
        });
        it("si el servidor no confirma la descarga, la hoja de ruta sigue sin descargar", async function(){
            instalado();
            conHoja();
            myFalso.ajax.dm2_descargar = async ()=>'la hoja de ruta no coincide';
            Assert.strictEqual(await servicio.descargarHojaDeRuta('tk'), 'la hoja de ruta no coincide');
            Assert.strictEqual(dm.hdrEstaDescargada(), false);
        });
    });

    describe("vaciar", function(){
        it("sin instalar no hay nada que vaciar", function(){
            Assert.strictEqual(servicio.situacionVaciado(), 'sin-instalar');
        });
        it("instalado y sin vaciar se puede vaciar; después queda vaciado y no hay hoja de ruta", function(){
            instalado();
            conHoja();
            Assert.strictEqual(servicio.situacionVaciado(), 'por-vaciar');
            Assert.strictEqual(dm.hayHojaDeRuta(), true);
            servicio.vaciarDispositivo();
            Assert.strictEqual(servicio.situacionVaciado(), 'vaciado');
            Assert.strictEqual(dm.hayHojaDeRuta(), false);
        });
        it("vaciar un dispositivo sin descargar hay que forzarlo escribiendo la palabra", function(){
            instalado();
            conHoja();
            Assert.strictEqual(servicio.vaciadoRequiereForzar(), true);
            Assert.strictEqual(servicio.palabraDeForzarCorrecta('forzar'), true);
            Assert.strictEqual(servicio.palabraDeForzarCorrecta('Forzar'), true);
            Assert.strictEqual(servicio.palabraDeForzarCorrecta(' FORZAR '), true);
            Assert.strictEqual(servicio.palabraDeForzarCorrecta('forzarr'), false);
            Assert.strictEqual(servicio.palabraDeForzarCorrecta(''), false);
            myFalso.setLocalVar('ipc2.0-descargado', true);
            Assert.strictEqual(servicio.vaciadoRequiereForzar(), false);
        });
        it("sin hoja de ruta no se pierde nada: no hace falta forzar", function(){
            instalado();
            Assert.strictEqual(servicio.vaciadoRequiereForzar(), false);
        });
        it("describe qué hoja de ruta se vacía", function(){
            Assert.strictEqual(servicio.descripcionDeHojaDeRuta(null), 'no tiene hoja de ruta cargada');
            Assert.strictEqual(servicio.descripcionDeHojaDeRuta({periodo:'a2026m12', panel:1, tarea:2, descargada:false}), 'tiene la hoja de ruta a2026m12 (panel 1, tarea 2) sin descargar');
        });
    });

    describe("el arranque", function(){
        it("unlogged.ts arranca por dm-pantallas-servicio y los scripts nuevos están en clientIncludes antes de lo que los usa", function(){
            var unlogged:string = fs.readFileSync(path.join(RAIZ, "src/unlogged/unlogged.ts"), "utf8");
            Assert.ok(/import\s*\{\s*dmArrancar\s*\}\s*from\s*"\.\.\/unlogged\/dm-pantallas-servicio"/.test(unlogged));
            var servidor:string = fs.readFileSync(path.join(RAIZ, "src/server/server-ipcba.js"), "utf8");
            var orden:string[] = ['dm-navegacion.js', 'dm-servicio.js', 'dm-opciones.js', 'ejemplo-precios.js', 'dm-pantallas-servicio.js'];
            var posiciones:number[] = orden.map(script=>servidor.indexOf(`src: '${script}'`));
            posiciones.forEach((posicion, i)=>Assert.ok(posicion >= 0, orden[i]));
            Assert.deepStrictEqual([...posiciones].sort((a, b)=>a - b), posiciones);
        });
        it("el DM ya no lleva al menú legacy y el menú lateral tiene Logout hacia /logout", function(){
            var fuente:string = fs.readFileSync(path.join(RAIZ, "src/unlogged/ejemplo-precios.tsx"), "utf8");
            Assert.ok(!fuente.includes("/../menu#"));
            Assert.ok(fuente.includes("id=\"menu-dm-logout\""));
            Assert.ok(fuente.includes("location.assign(new URL('logout', location.href).href)"));
        });
        it("en el menú lateral instalar va en otra sección, después de lo que se usa todos los días", function(){
            var fuente:string = fs.readFileSync(path.join(RAIZ, "src/unlogged/ejemplo-precios.tsx"), "utf8");
            var posiciones:number[] = ["hoja-de-ruta", "sincronizar", "vaciar", "instalar"].map(pantalla=>fuente.indexOf(`{pantalla:'${pantalla}'`));
            posiciones.forEach((posicion, i)=>Assert.ok(posicion >= 0, String(i)));
            Assert.deepStrictEqual([...posiciones].sort((x, y)=>x - y), posiciones);
            var secciones:string = fuente.slice(fuente.indexOf("const SECCIONES_MENU_DM"), fuente.indexOf("{pantalla:'instalar'"));
            Assert.strictEqual(secciones.split("],").length - 1, 1, "instalar queda en una segunda sección");
        });
        it("la versión se muestra en la barra común a todas las pantallas del DM y no sólo en la hoja de ruta", function(){
            var fuente:string = fs.readFileSync(path.join(RAIZ, "src/unlogged/ejemplo-precios.tsx"), "utf8");
            var barra:string = fuente.slice(fuente.indexOf("export function BarraDm("), fuente.indexOf("function PantallaHojaDeRuta("));
            Assert.ok(barra.includes("getCacheVersion()") && barra.includes("id=\"version-dm\""));
        });
        it("la ruta /logout relativa a /dm del DM cae en el logout de la aplicación", function(){
            Assert.strictEqual(new URL("logout", "http://localhost:3038/ipcba/dm").pathname, "/ipcba/logout");
        });
        it("el menú del servidor ya no tiene las pantallas que se sacaron", function(){
            var servidor:string = fs.readFileSync(path.join(RAIZ, "src/server/server-ipcba.js"), "utf8");
            Assert.ok(!servidor.includes("menuType:'instalacion_actual'"));
            Assert.ok(!servidor.includes("menuType:'demo_dm'"));
        });
    });
});

describe("DM: errores cuando el servidor no contesta", function(){
    this.timeout(20000);
    var enLinea:boolean = true;
    before(function(){
        definirGlobal('myOwn', myFalso);
        definirGlobal('window', {...ventana, navigator:{get onLine(){ return enLinea; }}});
        dm = require("../../unlogged/dm-react");
        servicio = require("../../unlogged/dm-servicio");
    });
    after(function(){
        restaurarGlobales();
    });
    beforeEach(function(){
        limpiarVariables();
        myFalso.ajax = {};
        enLinea = true;
    });

    it("reconoce los errores de conexión del cliente de backend-plus", function(){
        Assert.ok(servicio.esErrorDeConexion(new Error('404 Cannot POST /dm/dm2_cargar (ProgressEvent)')));
        Assert.ok(servicio.esErrorDeConexion(new Error('Boxed error [object ProgressEvent]')));
        Assert.ok(servicio.esErrorDeConexion(new TypeError('Failed to fetch')));
        [0, 502, 503, 504].forEach(status=>Assert.ok(servicio.esErrorDeConexion({status, message:'x'}), String(status)));
        Assert.ok(!servicio.esErrorDeConexion(new Error('no autorizado')));
        Assert.ok(!servicio.esErrorDeConexion({status:403, message:'prohibido'}));
        Assert.ok(!servicio.esErrorDeConexion(null));
    });
    it("reconoce la respuesta del fallback del service worker y nada más", function(){
        Assert.ok(servicio.esRespuestaDeFallback({ok:false, error:{sinConexion:true, message:'x'}}));
        Assert.ok(!servicio.esRespuestaDeFallback({ok:false, error:{message:'x'}}));
        Assert.ok(!servicio.esRespuestaDeFallback({ok:true}));
        Assert.ok(!servicio.esRespuestaDeFallback(undefined));
        Assert.ok(!servicio.esRespuestaDeFallback('<html>offline</html>'));
    });
    it("llamarAlServidor devuelve lo que contesta el servidor", async function(){
        myFalso.ajax.dm2_cargar = async parametros=>({recibido:parametros});
        Assert.deepStrictEqual(await servicio.llamarAlServidor('dm2_cargar', {a:1}), {recibido:{a:1}});
    });
    it("un error de conexión sale con el mensaje claro", async function(){
        myFalso.ajax.dm2_cargar = async ()=>{ throw new Error('404 Cannot POST /dm/dm2_cargar (ProgressEvent)'); };
        await Assert.rejects(servicio.llamarAlServidor('dm2_cargar', {}), {message:servicio.MENSAJE_SIN_CONEXION});
    });
    it("la respuesta del fallback sale con el mensaje claro", async function(){
        myFalso.ajax.dm2_cargar = async ()=>({ok:false, error:{sinConexion:true, message:'otro texto'}});
        await Assert.rejects(servicio.llamarAlServidor('dm2_cargar', {}), {message:servicio.MENSAJE_SIN_CONEXION});
    });
    it("sin conexión del navegador cualquier falla sale con el mensaje claro", async function(){
        enLinea = false;
        myFalso.ajax.dm2_cargar = async ()=>{ throw new Error('algo raro'); };
        await Assert.rejects(servicio.llamarAlServidor('dm2_cargar', {}), {message:servicio.MENSAJE_SIN_CONEXION});
    });
    it("esErrorSinConexion distingue el error de falta de conexión de los demás", async function(){
        myFalso.ajax.hojaderuta_traer2 = async ()=>{ throw new Error('404 Cannot POST (ProgressEvent)'); };
        var error:unknown = await servicio.consultarCarga('tk').then(()=>null, (err:unknown)=>err);
        Assert.ok(servicio.esErrorSinConexion(error));
        Assert.ok(!servicio.esErrorSinConexion(new Error('sincronizacion deshabilitada')));
        Assert.ok(!servicio.esErrorSinConexion(null));
    });
    it("con conexión un error del servidor pasa sin cambios", async function(){
        myFalso.ajax.dm2_cargar = async ()=>{ throw new Error('no autorizado'); };
        await Assert.rejects(servicio.llamarAlServidor('dm2_cargar', {}), {message:'no autorizado'});
    });
    it("todo procedimiento que llama dm-servicio tiene su fallback en el service worker", function(){
        var fuente:string = fs.readFileSync(path.join(RAIZ, "src/unlogged/dm-servicio.ts"), "utf8");
        var usados:string[] = Array.from(fuente.matchAll(/llamarAlServidor<[^>]+>\('(\w+)'/g)).map(m=>m[1]);
        Assert.ok(usados.length >= 6, 'procedimientos encontrados: ' + usados.join(','));
        var servidor:string = fs.readFileSync(path.join(RAIZ, "src/server/server-ipcba.js"), "utf8");
        var declarados:string[] = Array.from(/PROCEDIMIENTOS_DE_SERVICIO_DM = \[([^\]]*)\]/.exec(servidor)![1].matchAll(/'(\w+)'/g)).map(m=>m[1]);
        Assert.deepStrictEqual(usados.filter(p=>declarados.indexOf(p) < 0), []);
    });
});

describe("DM: advertencia antes del logout", function(){
    before(function(){
        definirGlobal('myOwn', myFalso);
        definirGlobal('window', ventana);
        dm = require("../../unlogged/dm-react");
        servicio = require("../../unlogged/dm-servicio");
    });
    after(function(){
        restaurarGlobales();
    });
    beforeEach(function(){
        limpiarVariables();
    });

    it("sin hoja de ruta cargada no advierte", function(){
        Assert.strictEqual(servicio.advertenciaDeLogout(servicio.hojaDeRutaCargada()), null);
    });
    it("con la hoja de ruta ya descargada no advierte", function(){
        conHoja();
        myFalso.setLocalVar('ipc2.0-descargado', true);
        Assert.strictEqual(servicio.advertenciaDeLogout(servicio.hojaDeRutaCargada()), null);
    });
    it("con la hoja de ruta sin descargar advierte cuál es y que hay que iniciar sesión para descargarla", function(){
        conHoja();
        var advertencia:string|null = servicio.advertenciaDeLogout(servicio.hojaDeRutaCargada());
        Assert.ok(advertencia);
        Assert.ok(advertencia!.includes('a2026m12'));
        Assert.ok(advertencia!.includes('panel 1, tarea 1'));
        Assert.ok(advertencia!.includes('sin descargar'));
    });
});
