"use strict";

import * as Assert from "assert";
import * as path from "path";
import {definirGlobal, restaurarGlobales} from "./navegador-simulado";

type ModuloOpciones = typeof import("../../unlogged/dm-opciones");

const RAIZ:string = path.resolve(__dirname, "../../../../");

/* Opciones del dispositivo (src/unlogged/dm-opciones.ts): no son de la hoja de ruta, se guardan aparte */
describe("DM: opciones del dispositivo", function(){
    var modulo:ModuloOpciones;
    var guardado:{[clave:string]:string};
    var eventos:string[];
    beforeEach(function(){
        modulo = require(path.join(RAIZ, "dist/unlogged/dm-opciones.js")) as ModuloOpciones;
        guardado = {};
        eventos = [];
        definirGlobal('localStorage', {
            getItem:(clave:string):string|null=>clave in guardado ? guardado[clave] : null,
            setItem:(clave:string, valor:string):void=>{ guardado[clave] = valor; },
        });
        definirGlobal('window', {dispatchEvent:(evento:{type:string}):boolean=>{ eventos.push(evento.type); return true; }});
        definirGlobal('Event', class {constructor(public type:string){}});
    });
    afterEach(function(){
        restaurarGlobales();
    });
    it("sin nada guardado valen las opciones por defecto", function(){
        Assert.deepStrictEqual(modulo.leerOpcionesDm(), {letraGrandeFormulario:false, mostrarColumnasFaltantesYAdvertencias:false});
    });
    it("lo que se guarda se lee, y se avisa a quien muestra las opciones", function(){
        modulo.guardarOpcionesDm({letraGrandeFormulario:true, mostrarColumnasFaltantesYAdvertencias:false});
        Assert.deepStrictEqual(modulo.leerOpcionesDm(), {letraGrandeFormulario:true, mostrarColumnasFaltantesYAdvertencias:false});
        Assert.deepStrictEqual(eventos, [modulo.EVENTO_OPCIONES_DM]);
    });
    it("lo guardado ilegible o incompleto se completa con el valor por defecto", function(){
        guardado[modulo.CLAVE_OPCIONES_DM] = '{no es json';
        Assert.deepStrictEqual(modulo.leerOpcionesDm(), modulo.opcionesDmPorDefecto());
        guardado[modulo.CLAVE_OPCIONES_DM] = JSON.stringify({letraGrandeFormulario:'si', mostrarColumnasFaltantesYAdvertencias:true});
        Assert.deepStrictEqual(modulo.leerOpcionesDm(), {letraGrandeFormulario:false, mostrarColumnasFaltantesYAdvertencias:true});
        guardado[modulo.CLAVE_OPCIONES_DM] = 'null';
        Assert.deepStrictEqual(modulo.leerOpcionesDm(), modulo.opcionesDmPorDefecto());
    });
});
