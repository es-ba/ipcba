"use strict";

import * as Assert from "assert";
import * as JSON4all from "json4all";
import { HojaDeRuta, RelInf, RelPre, getDefaultOptions } from "../../unlogged/dm-tipos";
import { estructura, prodAtr, relAtr, relPre, relVis } from "./dm-de-prueba";

type DmReact = typeof import("../../unlogged/dm-react");
type Parametros = {[nombre:string]:unknown};

/* NAVEGADOR SIMULADO
 * dm-react toma myOwn al cargarse, así que el objeto es siempre el mismo y sólo cambia su contenido.
 * Las globales se definen no enumerables para que mocha --check-leaks no las tome como pérdidas.
 */
var variables:{[nombre:string]:string} = {};
var myFalso = {
    getLocalVar:(nombre:string)=>nombre in variables ? JSON4all.parse(variables[nombre]) : null,
    setLocalVar:(nombre:string, valor:unknown)=>{ variables[nombre] = JSON4all.stringify(valor); },
    removeLocalVar:(nombre:string)=>{ delete variables[nombre]; },
    ajax:{} as {[procedimiento:string]:(parametros:Parametros)=>Promise<unknown>},
    messages:{notLogged:'no está logueado'}
};

var globalesPrevias:[string, PropertyDescriptor|undefined][] = [];

function definirGlobal(nombre:string, valor:unknown){
    globalesPrevias.push([nombre, Object.getOwnPropertyDescriptor(globalThis, nombre)]);
    Object.defineProperty(globalThis, nombre, {value:valor, configurable:true, writable:true, enumerable:false});
}

function restaurarGlobales(){
    globalesPrevias.reverse().forEach(([nombre, previa])=>{
        if(previa){
            Object.defineProperty(globalThis, nombre, previa);
        }else{
            Reflect.deleteProperty(globalThis, nombre);
        }
    });
    globalesPrevias = [];
}

var dm:DmReact;
var ventana = {ultimoStore:0};

/** atributo 1 normalizable (gramos, normal 1000) y atributo 2 de texto */
var ejemploEstructura = estructura([prodAtr(1, {normalizable:true, tiponormalizacion:'Normal', valornormal:1000}), prodAtr(2)]);

function atributos(){
    return [relAtr(1, null, 500), relAtr(2, null, 'rojo')];
}

function relInf(observaciones:RelPre[]):RelInf{
    return {
        informante:1, nombreinformante:'Uno', direccion:'', formularios:[relVis(1), relVis(1, 11)], observaciones,
        cantidad_periodos_sin_informacion:0, maxperiodoinformado:'a2020m01', observacionesinformante:'', observaciones_campo:null, visita:1
    };
}

function hojaDeRuta(observaciones:RelPre[] = [relPre({atributos:atributos()}), relPre({observacion:2, atributos:atributos(), tipoprecioanterior:'P'})]):HojaDeRuta{
    return {
        encuestador:'1', nombreencuestador:'', apellidoencuestador:'', periodo:'a2020m01', panel:1, tarea:1, dispositivo:'', fecha_carga:new Date(),
        modalidad:null, informantes:[relInf(observaciones), {...relInf([relPre({informante:2, atributos:atributos()})]), informante:2}],
        // las hojas de ruta recién preparadas llegan sin opciones
        opciones:undefined!
    };
}

async function crearStore(observaciones?:RelPre[]){
    var {store} = await dm.dmTraerDatosHdr({customData:{estructura:ejemploEstructura, hdr:hojaDeRuta(observaciones)}});
    return store;
}

const PRIMERA = {forPk:{informante:1, formulario:10, producto:'P01', observacion:1}, iRelPre:0};
const SEGUNDA = {forPk:{informante:1, formulario:10, producto:'P01', observacion:2}, iRelPre:1};

function observacion(state:HojaDeRuta, i:number = 0):RelPre{
    return state.informantes[0].observaciones[i];
}

function valores(relPre:RelPre){
    return relPre.atributos.map(a=>a.valor);
}

describe("DM: store y hoja de ruta", function(){
    this.timeout(20000);
    before(function(){
        definirGlobal('myOwn', myFalso);
        definirGlobal('window', ventana);
        dm = require("../../unlogged/dm-react");
    });
    after(function(){
        restaurarGlobales();
    });
    beforeEach(function(){
        variables = {};
        myFalso.ajax = {};
    });

    describe("carga", function(){
        it("completa opciones, advertencias, errores y cambios", async function(){
            var store = await crearStore([relPre({tipoprecio:'P', atributos:[relAtr(1, 400, 500)]})]);
            var state = store.getState();
            Assert.deepStrictEqual(state.opciones, getDefaultOptions(true));
            Assert.strictEqual(observacion(state).err, true);
            Assert.strictEqual(observacion(state).adv, true);
            Assert.strictEqual(observacion(state).cambio, 'C');
        });
        it("si hay un estado guardado en el dispositivo, usa ese", async function(){
            var guardada = hojaDeRuta([relPre({precio:7, tipoprecio:'P'})]);
            myFalso.setLocalVar(dm.LOCAL_STORAGE_STATE_NAME, guardada);
            var store = await crearStore();
            Assert.strictEqual(observacion(store.getState()).precio, 7);
        });
        it("con período, panel y tarea lee lo descargado en el dispositivo", async function(){
            var addrParamsHdr = {periodo:'a2020m01', panel:1, tarea:1};
            await Assert.rejects(dm.dmTraerDatosHdr({addrParamsHdr}), /no se cargó correctamente/);
            myFalso.setLocalVar(dm.LOCAL_STORAGE_STATE_NAME, hojaDeRuta());
            myFalso.setLocalVar(dm.LOCAL_STORAGE_ESTRUCTURA_NAME, ejemploEstructura);
            var {store} = await dm.dmTraerDatosHdr({addrParamsHdr});
            Assert.deepStrictEqual(store.getState().opciones, getDefaultOptions(false));
        });
        it("sin parámetros pide la demo al servidor", async function(){
            myFalso.ajax.dm2_preparar = async parametros=>{
                Assert.strictEqual(parametros.demo, true);
                return {estructura:ejemploEstructura, hdr:hojaDeRuta()};
            };
            var {store} = await dm.dmTraerDatosHdr({});
            Assert.strictEqual(store.getState().informantes.length, 2);
            myFalso.ajax.dm2_preparar = async ()=>({estructura:ejemploEstructura, hdr:null});
            await Assert.rejects(dm.dmTraerDatosHdr({}), /no hay datos/);
        });
    });

    describe("precios", function(){
        it("al cargar un precio pone el tipo predeterminado, normaliza y marca pendiente de enviar", async function(){
            var store = await crearStore([relPre({atributos:[relAtr(1, 500)]})]);
            Assert.ok(!dm.isDirtyHDR());
            store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, precio:100}));
            var nuevo = observacion(store.getState());
            Assert.strictEqual(nuevo.precio, 100);
            Assert.strictEqual(nuevo.tipoprecio, 'P');
            Assert.strictEqual(nuevo.precionormalizado, 200);
            Assert.strictEqual(nuevo.err, false);
            Assert.ok(dm.isDirtyHDR());
        });
        it("con tipo de precio negativo no toma el precio", async function(){
            var store = await crearStore([relPre({tipoprecio:'S'})]);
            store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, precio:100}));
            Assert.strictEqual(observacion(store.getState()).precio, null);
            Assert.strictEqual(observacion(store.getState()).tipoprecio, 'S');
        });
        it("repetir el mismo valor no marca pendiente de enviar", async function(){
            var store = await crearStore([relPre({precio:10, tipoprecio:'P', atributos:atributos()})]);
            store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, precio:10}));
            store.dispatch(dm.dispatchers.SET_TP({...PRIMERA, tipoprecio:'P'}));
            store.dispatch(dm.dispatchers.SET_COMENTARIO_PRECIO({...PRIMERA, comentario:null}));
            Assert.ok(!dm.isDirtyHDR());
        });
        it("sólo cambia la observación indicada", async function(){
            var store = await crearStore();
            var antes = store.getState();
            store.dispatch(dm.dispatchers.SET_PRECIO({...SEGUNDA, precio:50}));
            var despues = store.getState();
            Assert.strictEqual(observacion(despues, 0), observacion(antes, 0));
            Assert.strictEqual(despues.informantes[1], antes.informantes[1]);
            Assert.strictEqual(observacion(despues, 1).precio, 50);
        });
        it("sin posición busca la observación por producto y número", async function(){
            var store = await crearStore();
            store.dispatch(dm.dispatchers.SET_TP({forPk:SEGUNDA.forPk, iRelPre:undefined!, tipoprecio:'S'}));
            Assert.strictEqual(observacion(store.getState(), 0).tipoprecio, null);
            Assert.strictEqual(observacion(store.getState(), 1).tipoprecio, 'S');
        });
        it("rechaza una posición que no corresponde a la observación", async function(){
            var store = await crearStore();
            Assert.throws(()=>store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, iRelPre:1, precio:1})), /iRelPre en una posición no esperada/);
        });
        it("copia el tipo de precio anterior sólo cuando se puede", async function(){
            var store = await crearStore();
            store.dispatch(dm.dispatchers.COPIAR_TP(PRIMERA));
            Assert.strictEqual(observacion(store.getState(), 0).tipoprecio, null);
            store.dispatch(dm.dispatchers.COPIAR_TP(SEGUNDA));
            Assert.strictEqual(observacion(store.getState(), 1).tipoprecio, 'P');
            Assert.strictEqual(observacion(store.getState(), 1).err, true);
        });
        it("guarda el comentario del precio", async function(){
            var store = await crearStore();
            store.dispatch(dm.dispatchers.SET_COMENTARIO_PRECIO({...PRIMERA, comentario:'subió'}));
            Assert.strictEqual(observacion(store.getState()).comentariosrelpre, 'subió');
            Assert.ok(dm.isDirtyHDR());
        });
    });

    describe("atributos", function(){
        it("al cambiar un atributo recalcula la marca de cambio y el precio normalizado", async function(){
            var store = await crearStore([relPre({precio:100, tipoprecio:'P', atributos:atributos()})]);
            store.dispatch(dm.dispatchers.SET_ATRIBUTO({forPk:{...PRIMERA.forPk, atributo:1}, iRelPre:0, valor:250}));
            var nuevo = observacion(store.getState());
            Assert.deepStrictEqual(valores(nuevo), [250, null]);
            Assert.strictEqual(nuevo.cambio, 'C');
            Assert.strictEqual(nuevo.precionormalizado, 400);
            Assert.ok(dm.isDirtyHDR());
        });
        it("con tipo de precio negativo no cambia atributos", async function(){
            var store = await crearStore([relPre({tipoprecio:'S', atributos:atributos()})]);
            store.dispatch(dm.dispatchers.SET_ATRIBUTO({forPk:{...PRIMERA.forPk, atributo:1}, iRelPre:0, valor:250}));
            store.dispatch(dm.dispatchers.COPIAR_ATRIBUTOS(PRIMERA));
            Assert.deepStrictEqual(valores(observacion(store.getState())), [null, null]);
        });
        it("copia todos los anteriores", async function(){
            var store = await crearStore([relPre({precio:100, atributos:[relAtr(1, 250, 500), relAtr(2, null, 'rojo')]})]);
            store.dispatch(dm.dispatchers.COPIAR_ATRIBUTOS(PRIMERA));
            var nuevo = observacion(store.getState());
            Assert.deepStrictEqual(valores(nuevo), [500, 'rojo']);
            Assert.strictEqual(nuevo.cambio, '=');
            Assert.strictEqual(nuevo.precionormalizado, 200);
        });
        it("completa sólo los vacíos", async function(){
            var store = await crearStore([relPre({atributos:[relAtr(1, 250, 500), relAtr(2, null, 'rojo')]})]);
            store.dispatch(dm.dispatchers.COPIAR_ATRIBUTOS_VACIOS(PRIMERA));
            Assert.deepStrictEqual(valores(observacion(store.getState())), [250, 'rojo']);
            Assert.strictEqual(observacion(store.getState()).cambio, 'C');
        });
        it("blanquea", async function(){
            var store = await crearStore([relPre({precio:100, atributos:[relAtr(1, 250, 500)]})]);
            store.dispatch(dm.dispatchers.BLANQUEAR_ATRIBUTOS(PRIMERA));
            Assert.deepStrictEqual(valores(observacion(store.getState())), [null]);
            Assert.strictEqual(observacion(store.getState()).precionormalizado, null);
        });
    });

    describe("visita e informante", function(){
        it("guarda razón, comentario de la razón y observaciones de campo", async function(){
            var store = await crearStore();
            store.dispatch(dm.dispatchers.SET_RAZON({forPk:{informante:1, formulario:11}, razon:2}));
            store.dispatch(dm.dispatchers.SET_COMENTARIO_RAZON({forPk:{informante:1, formulario:11}, comentarios:'cerrado'}));
            store.dispatch(dm.dispatchers.SET_OBSERVACION_INFORMANTE({forPk:{informante:1}, observaciones_campo:'volver'}));
            var informante = store.getState().informantes[0];
            Assert.deepStrictEqual(informante.formularios, [relVis(1), {...relVis(2, 11), comentarios:'cerrado'}]);
            Assert.strictEqual(informante.observaciones_campo, 'volver');
            Assert.ok(dm.isDirtyHDR());
        });
        it("repetir los mismos datos no marca pendiente de enviar", async function(){
            var store = await crearStore();
            store.dispatch(dm.dispatchers.SET_RAZON({forPk:{informante:1, formulario:10}, razon:1}));
            store.dispatch(dm.dispatchers.SET_COMENTARIO_RAZON({forPk:{informante:1, formulario:10}, comentarios:null}));
            store.dispatch(dm.dispatchers.SET_OBSERVACION_INFORMANTE({forPk:{informante:1}, observaciones_campo:null}));
            Assert.ok(!dm.isDirtyHDR());
        });
    });

    describe("opciones de pantalla", function(){
        it("mueve el foco", async function(){
            var store = await crearStore();
            var idActual = ()=>store.getState().opciones.idActual;
            store.dispatch(dm.dispatchers.SET_FOCUS({nextId:'a'}));
            Assert.strictEqual(idActual(), 'a');
            store.dispatch(dm.dispatchers.SET_ZOOMIN({nextId:'b'}));
            store.dispatch(dm.dispatchers.UNSET_FOCUS({unfocusing:'a'}));
            Assert.strictEqual(idActual(), 'b');
            store.dispatch(dm.dispatchers.UNSET_FOCUS({unfocusing:'b'}));
            Assert.strictEqual<unknown>(idActual(), false);
            store.dispatch(dm.dispatchers.SET_FOCUS({nextId:false}));
            Assert.strictEqual(idActual(), null);
        });
        it("abre, filtra y cierra un formulario", async function(){
            var store = await crearStore([relPre(), relPre({observacion:2, tipoprecio:'S'}), relPre({formulario:11})]);
            var opciones = ()=>store.getState().opciones;
            store.dispatch(dm.dispatchers.SET_FORMULARIO_ACTUAL({informante:1, formulario:10}));
            Assert.deepStrictEqual(opciones().relVisPk, {informante:1, formulario:10});
            Assert.deepStrictEqual(opciones().observacionesFiltradasIdx, [{iRelPre:0}, {iRelPre:1}]);
            Assert.deepStrictEqual(opciones().observacionesFiltradasEnOtrosIdx, [{iRelPre:2}]);
            store.dispatch(dm.dispatchers.SET_QUE_VER({informante:1, formulario:10, queVer:'pendientes', searchString:'', allForms:true, compactar:false}));
            Assert.deepStrictEqual(opciones().observacionesFiltradasIdx, [{iRelPre:0}, {iRelPre:2}]);
            Assert.strictEqual(opciones().verRazon, false);
            store.dispatch(dm.dispatchers.UNSET_FORMULARIO_ACTUAL({}));
            Assert.strictEqual(opciones().relVisPk, null);
            Assert.deepStrictEqual(opciones().observacionesFiltradasIdx, []);
        });
        it("recuerda la posición de cada formulario, cambia opciones sueltas y las restablece", async function(){
            var store = await crearStore();
            store.dispatch(dm.dispatchers.SET_FORM_POSITION({formulario:10, position:5}));
            store.dispatch(dm.dispatchers.SET_FORM_POSITION({formulario:11, position:6}));
            store.dispatch(dm.dispatchers.SET_FORM_POSITION({formulario:10, position:7}));
            Assert.deepStrictEqual(store.getState().opciones.posFormularios, [{formulario:10, position:7}, {formulario:11, position:6}]);
            store.dispatch(dm.dispatchers.SET_OPCION({variable:'letraGrandeFormulario', valor:true}));
            Assert.strictEqual(store.getState().opciones.letraGrandeFormulario, true);
            store.dispatch(dm.dispatchers.RESET_OPCIONES({}));
            Assert.deepStrictEqual(store.getState().opciones, getDefaultOptions(true));
        });
    });

    describe("guardado en el dispositivo", function(){
        function precioGuardado():number|null{
            return observacion(myFalso.getLocalVar(dm.LOCAL_STORAGE_STATE_NAME) as HojaDeRuta).precio;
        }
        it("guarda al primer cambio", async function(){
            var store = await crearStore();
            store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, precio:10}));
            Assert.strictEqual(precioGuardado(), 10);
        });
        it("COMPORTAMIENTO A REVISAR, un cambio a menos de 10 segundos del anterior no se guarda", async function(){
            var store = await crearStore();
            store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, precio:10}));
            store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, precio:20}));
            Assert.strictEqual(observacion(store.getState()).precio, 20);
            Assert.strictEqual(precioGuardado(), 10);
        });
        it("guarda lo atrasado con una acción posterior a los 10 segundos o al cambiar de formulario", async function(){
            var store = await crearStore();
            store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, precio:10}));
            store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, precio:20}));
            ventana.ultimoStore -= 10001;
            store.dispatch(dm.dispatchers.SET_FOCUS({nextId:'a'}));
            Assert.strictEqual(precioGuardado(), 20);
            store.dispatch(dm.dispatchers.SET_PRECIO({...PRIMERA, precio:30}));
            store.dispatch(dm.dispatchers.UNSET_FORMULARIO_ACTUAL({}));
            Assert.strictEqual(precioGuardado(), 30);
        });
    });

    describe("variables del dispositivo", function(){
        it("informa si hay hoja de ruta descargada", function(){
            Assert.ok(!dm.hayHojaDeRuta());
            myFalso.setLocalVar(dm.LOCAL_STORAGE_STATE_NAME, {});
            myFalso.setLocalVar(dm.LOCAL_STORAGE_ESTRUCTURA_NAME, {});
            Assert.ok(dm.hayHojaDeRuta());
            myFalso.setLocalVar('ipc2.0-vaciado', true);
            Assert.ok(!dm.hayHojaDeRuta());
        });
        it("informa versión y descarga", function(){
            Assert.strictEqual(dm.getCacheVersion(), null);
            Assert.ok(!dm.hdrEstaDescargada());
            myFalso.setLocalVar('ipc2.0-app-cache-version', 'v1');
            myFalso.setLocalVar('ipc2.0-descargado', true);
            Assert.strictEqual(dm.getCacheVersion(), 'v1');
            Assert.ok(dm.hdrEstaDescargada());
        });
        it("registra y borra el relevamiento abierto", async function(){
            Assert.ok(!dm.hayHdrRelevando());
            dm.registrarRelevamientoAbiertoLocalStorage('a2020m01', 1, 2, 3, hojaDeRuta(), ejemploEstructura, 'tk');
            Assert.ok(dm.hayHdrRelevando());
            Assert.strictEqual(dm.getTokenRelevamiento(), 'tk');
            myFalso.ajax.dm2_relevamiento_unlock = async parametros=>{ Assert.strictEqual(parametros.token, 'tk'); return 'ok'; };
            Assert.strictEqual(await dm.borrarDatosRelevamientoLocalStorage(), 'ok');
            Assert.deepStrictEqual(variables, {});
        });
        it("si no puede liberar el relevamiento no borra nada", async function(){
            dm.registrarRelevamientoAbiertoLocalStorage('a2020m01', 1, 2, 3, hojaDeRuta(), ejemploEstructura, 'tk');
            myFalso.ajax.dm2_relevamiento_unlock = async ()=>{ throw new Error('sin red'); };
            Assert.strictEqual(await dm.borrarDatosRelevamientoLocalStorage(), 'sin red');
            Assert.ok(dm.hayHdrRelevando());
        });
        it("rescata lo que quedó sin el prefijo de la aplicación", function(){
            var viejas:{[nombre:string]:string} = {
                relevamiento_periodo_abierto:'a2020m01',
                relevamiento_panel_abierto:'1',
                relevamiento_tarea_abierto:'2',
                relevamiento_informante_abierto:'3',
                [dm.LOCAL_STORAGE_STATE_NAME]:JSON4all.stringify(hojaDeRuta()),
                [dm.ESTRUCTURA_LOCALSTORAGE_NAME]:JSON4all.stringify(ejemploEstructura),
                [dm.TOKEN_LOCALSTORAGE_NAME]:'tk'
            };
            definirGlobal('localStorage', {...viejas, removeItem(this:{[nombre:string]:unknown}, nombre:string){ delete this[nombre]; }});
            dm.rescatarLocalStorage();
            Assert.ok(dm.hayHdrRelevando());
            Assert.strictEqual(myFalso.getLocalVar('relevamiento_panel_abierto'), 1);
            Assert.deepStrictEqual(Object.keys(localStorage), ['removeItem']);
        });
    });

    describe("envíos al servidor", function(){
        it("sin token no envía el backup", async function(){
            Assert.match(await dm.hacerBackup(hojaDeRuta()), /no hay token/);
        });
        it("hace el backup según el token que tenga", async function(){
            myFalso.ajax.dm2_backup_hacer = async ()=>'backup instalación';
            myFalso.ajax.grilla_relevamiento_backup_hacer = async ()=>'backup grilla';
            myFalso.setLocalVar(dm.TOKEN_LOCALSTORAGE_NAME, 'tk');
            Assert.strictEqual(await dm.hacerBackup(hojaDeRuta()), 'backup grilla');
            myFalso.setLocalVar('ipc2.0-token_instalacion', 'ti');
            Assert.strictEqual(await dm.hacerBackup(hojaDeRuta()), 'backup instalación');
        });
        it("devuelve el mensaje de error del backup", async function(){
            myFalso.setLocalVar(dm.TOKEN_LOCALSTORAGE_NAME, 'tk');
            myFalso.ajax.grilla_relevamiento_backup_hacer = async ()=>{ throw new Error('falló grilla'); };
            Assert.strictEqual(await dm.hacerBackup(hojaDeRuta()), 'falló grilla');
            myFalso.ajax.grilla_relevamiento_backup_hacer = async ()=>{ throw 'texto'; };
            Assert.strictEqual(await dm.hacerBackup(hojaDeRuta()), 'texto');
            myFalso.setLocalVar('ipc2.0-token_instalacion', 'ti');
            myFalso.ajax.dm2_backup_hacer = async ()=>{ throw new Error('falló instalación'); };
            Assert.strictEqual(await dm.hacerBackup(hojaDeRuta()), 'falló instalación');
            myFalso.ajax.dm2_backup_hacer = async ()=>{ throw 'otro texto'; };
            Assert.strictEqual(await dm.hacerBackup(hojaDeRuta()), 'otro texto');
        });
        it("devuelve la hoja de ruta con el token actual", async function(){
            myFalso.setLocalVar(dm.TOKEN_LOCALSTORAGE_NAME, 'tk');
            myFalso.ajax.dm2_descargar = async parametros=>{ Assert.strictEqual(parametros.current_token, 'tk'); return 'listo'; };
            Assert.deepStrictEqual(await dm.devolverHojaDeRuta(hojaDeRuta()), {code:200, message:'listo'});
        });
        it("si se venció la sesión manda al login", async function(){
            var destino = '';
            var recargas = 0;
            definirGlobal('history', {replaceState:(_estado:unknown, _titulo:string, url:string)=>{ destino = url; }});
            definirGlobal('location', {origin:'http://x', pathname:'/ipc', reload:()=>{ recargas++; }});
            var setTimeoutReal = globalThis.setTimeout;
            globalThis.setTimeout = ((funcion:()=>void)=>{ funcion(); }) as unknown as typeof setTimeout; // sólo para no esperar
            try{
                myFalso.ajax.dm2_descargar = async ()=>{ throw Object.assign(new Error(myFalso.messages.notLogged), {code:'403'}); };
                Assert.deepStrictEqual(await dm.devolverHojaDeRuta(hojaDeRuta()), {code:'403', message:myFalso.messages.notLogged});
            }finally{
                globalThis.setTimeout = setTimeoutReal;
            }
            Assert.strictEqual(destino, 'http://x/ipc/../login#i=relevamiento');
            Assert.strictEqual(recargas, 1);
        });
    });
});
