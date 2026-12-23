"use strict";

import * as JSON4all from "json4all";

export type Parametros = {[nombre:string]:unknown};

/* NAVEGADOR SIMULADO
 * Los módulos del DM toman myOwn al cargarse, así que el objeto es siempre el mismo y sólo cambia su contenido.
 * Las globales se definen no enumerables para que mocha --check-leaks no las tome como pérdidas.
 */
export var variables:{[nombre:string]:string} = {};

export function limpiarVariables(){
    Object.keys(variables).forEach(nombre=>{ delete variables[nombre]; });
}

export var myFalso = {
    getLocalVar:(nombre:string)=>nombre in variables ? JSON4all.parse(variables[nombre]) : null,
    setLocalVar:(nombre:string, valor:unknown)=>{ variables[nombre] = JSON4all.stringify(valor); },
    removeLocalVar:(nombre:string)=>{ delete variables[nombre]; },
    ajax:{} as {[procedimiento:string]:(parametros:Parametros)=>Promise<unknown>},
    messages:{notLogged:'no está logueado'}
};

var globalesPrevias:[string, PropertyDescriptor|undefined][] = [];

export function definirGlobal(nombre:string, valor:unknown){
    globalesPrevias.push([nombre, Object.getOwnPropertyDescriptor(globalThis, nombre)]);
    Object.defineProperty(globalThis, nombre, {value:valor, configurable:true, writable:true, enumerable:false});
}

export function restaurarGlobales(){
    globalesPrevias.reverse().forEach(([nombre, previa])=>{
        if(previa){
            Object.defineProperty(globalThis, nombre, previa);
        }else{
            Reflect.deleteProperty(globalThis, nombre);
        }
    });
    globalesPrevias = [];
}
