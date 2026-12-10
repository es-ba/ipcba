"use strict";

import * as backendPlus from "backend-plus";
import * as pg from "pg-promise-strict";
import * as Path from "path";
import * as fs from "fs";
import * as Assert from "assert";

/** Raíz del repo, vista desde dist/test/test/unit */
export const RAIZ = Path.resolve(__dirname, '../../../..');

export const ROLES = [
    'admin', 'analista', 'ccc_analista', 'coordinador', 'encuestador', 'ingresador', 'jefe_campo', 'jefe_recepcion',
    'migracion', 'programador', 'recep_gabinete', 'recepcionista', 'supervisor', 'sin_rol'
];

export const POLITICAS = ['', 'web', 'canastas'];

export type Permisos = {select?:boolean, insert?:boolean, update?:boolean, delete?:boolean, import?:boolean};
export type Campo = {name:string, editable?:boolean, allow?:Permisos};
export type Referencia = {references:string, fields:(string|{source:string, target:string})[]};
export type Detalle = {table?:string, wScreen?:string, fields:(string|{source:string, target:string})[]};
export type DefinicionTabla = {
    name:string
    fields:Campo[]
    primaryKey?:string[]
    editable?:boolean
    allow?:Permisos
    foreignKeys?:Referencia[]
    softForeignKeys?:Referencia[]
    detailTables?:Detalle[]
    sortColumns?:{column:string}[]
};
export type RegistroTabla = {name:string, path:string};
export type ItemMenu = {name:string, menuType?:string, table?:string, menuContent?:ItemMenu[]};
export type Procedimiento = {action:string, parameters?:{name:string}[], coreFunction?:Function, policy?:string};

type ConfigApp = {server:{policy?:string}};
type Usuario = {usu_rol:string, rol:string, usu_usu:string, usuario:string};
type GeneradorTabla = (contexto:object)=>DefinicionTabla;

export interface AppDePrueba {
    config:ConfigApp
    staticConfig:ConfigApp
    db:typeof pg
    tableStructures:{[nombre:string]:GeneradorTabla}
    configStaticConfig():void
    getTables():RegistroTabla[]
    getMenu(contexto:{user:Usuario, be:AppDePrueba}):{menu:ItemMenu[]}
    getVisibleMenu(menu:{menu:ItemMenu[]}, contexto:{user:Usuario}):{menu:ItemMenu[]}
    getProcedures():Promise<Procedimiento[]>
    procedure:{[accion:string]:Procedimiento}
}

var appCargada:AppDePrueba|undefined;

/**
 * Carga la aplicación compilada sin levantar el servidor ni conectar a la base:
 * server-ipcba.js llama a start() al requerirse, así que se intercepta para quedarse con la instancia.
 */
export function cargarApp():AppDePrueba{
    if(!appCargada){
        var instancia:backendPlus.AppBackend|undefined;
        var startOriginal = backendPlus.AppBackend.prototype.start;
        backendPlus.AppBackend.prototype.start = function(this:backendPlus.AppBackend){
            instancia = this;
            return Promise.resolve();
        };
        try{
            require(Path.join(RAIZ, 'dist/server/server-ipcba.js'));
        }finally{
            backendPlus.AppBackend.prototype.start = startOriginal;
        }
        // excepción de tipado: la aplicación está escrita en JavaScript, acá se declara la parte que usan los tests
        appCargada = instancia as unknown as AppDePrueba;
        appCargada.configStaticConfig();
    }
    appCargada.db = pg;
    appCargada.config = {...appCargada.staticConfig, server:{...appCargada.staticConfig.server, policy:''}};
    return appCargada;
}

export type Contexto = {client:pg.Client, be:AppDePrueba, user:Usuario};
export type Procedimientos = {
    lista:Procedimiento[]
    contexto(client:pg.Client, rol:string, nombreUsuario?:string):Contexto
    ejecutar<T>(accion:string, contexto:Contexto, parametros:object):Promise<T>
};

/** Procedimientos listos para ejecutar con un cliente de base de datos, sin pasar por el servidor web */
export async function cargarProcedimientos():Promise<Procedimientos>{
    var app = cargarApp();
    // al completar los procedimientos se valida la tabla de bitácora, que normalmente se registra al levantar el servidor
    tablasRegistradas().forEach(registro=>app.tableStructures[registro.name] = generadorDeTabla(registro));
    var lista = await app.getProcedures();
    // unos procedimientos llaman a otros a través de be.procedure
    app.procedure = {};
    lista.forEach(procedimiento=>app.procedure[procedimiento.action] = procedimiento);
    return {
        lista,
        contexto:(client, rol, nombreUsuario)=>({
            client, be:app, user:{...usuario(rol), ...(nombreUsuario?{usu_usu:nombreUsuario, usuario:nombreUsuario}:{})}
        }),
        ejecutar:<T>(accion:string, contexto:Contexto, parametros:object):Promise<T>=>app.procedure[accion].coreFunction!(contexto, parametros)
    };
}

export function usuario(rol:string):Usuario{
    return {usu_rol:rol, rol, usu_usu:'usuario_de_prueba', usuario:'usuario_de_prueba'};
}

export function generadorDeTabla(registro:RegistroTabla):GeneradorTabla{
    var modulo:GeneradorTabla|{[nombre:string]:GeneradorTabla} = require(Path.join(registro.path, `table-${registro.name}.js`));
    return typeof modulo === 'function' ? modulo : modulo[registro.name];
}

export function definirTabla(registro:RegistroTabla, rol:string):DefinicionTabla{
    var be = {
        tableDefAdapt:(definicion:DefinicionTabla)=>definicion,
        isAdmin:()=>rol=='programador',
        internalData:{
            filterUltimoPeriodo:'a2020m01',
            filterActualPeriodo:'a2020m01',
            filterUltimoCalculo:0,
            filterAgrupacion:'Z',
            filterExcluirCluster:3
        },
        db:pg,
        config:{server:{policy:'', bitacoraTableName:'bp_bitacora'}}
    };
    return generadorDeTabla(registro)({user:usuario(rol), be});
}

/** Tablas registradas por la aplicación (si un nombre se repite vale el último registro) */
export function tablasRegistradas():RegistroTabla[]{
    var porNombre:{[nombre:string]:RegistroTabla} = {};
    cargarApp().getTables().forEach((registro:RegistroTabla)=>porNombre[registro.name]=registro);
    return Object.keys(porNombre).sort().map(nombre=>porNombre[nombre]);
}

/**
 * Compara contra un archivo versionado en src/test/referencias.
 * Si el cambio es intencional se regenera con la variable de entorno ACTUALIZAR_REFERENCIAS=1
 */
export function compararConReferencia<T>(nombre:string, actual:T){
    var archivo = Path.join(RAIZ, 'src/test/referencias', nombre+'.json');
    if(process.env.ACTUALIZAR_REFERENCIAS){
        fs.writeFileSync(archivo, JSON.stringify(actual, null, 1)+'\n');
    }
    var esperado:T = JSON.parse(fs.readFileSync(archivo, 'utf8'));
    Assert.deepStrictEqual(JSON.parse(JSON.stringify(actual)), esperado);
}
