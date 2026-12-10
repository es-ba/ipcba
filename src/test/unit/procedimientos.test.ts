"use strict";

import * as Assert from "assert";
import * as pg from "pg-promise-strict";
import { Procedimiento, Procedimientos, cargarProcedimientos, compararConReferencia } from "./app-de-prueba";

describe("procedimientos", function(){
    this.timeout(60000);
    var cargados:Procedimientos;
    var procedimientos:Procedimiento[];
    before(async function(){
        cargados = await cargarProcedimientos();
        procedimientos = cargados.lista;
    });
    it("COMPORTAMIENTO A REVISAR, dm2_backup_hacer informa éxito aunque falle el guardado", async function(){
        var cliente = {
            query:(sql:string)=>({
                fetchUniqueValue:async()=>{
                    if(/update reltar/.test(sql)) throw Object.assign(new Error('falla de la base'), {code:'XX000'});
                    return {value:1};
                }
            })
        } as unknown as pg.Client; // cliente simulado que sólo implementa lo que usa el procedimiento
        var resultado = await cargados.ejecutar('dm2_backup_hacer', cargados.contexto(cliente, 'encuestador'), {token_instalacion:'x', hoja_de_ruta:{}});
        Assert.strictEqual(resultado, 'backup completado');
    });
    it("todos tienen función que los resuelva", function(){
        Assert.deepStrictEqual(procedimientos.filter(p=>typeof p.coreFunction != 'function').map(p=>p.action), []);
    });
    it("no hay acciones repetidas", function(){
        var acciones = procedimientos.map(p=>p.action);
        Assert.deepStrictEqual(acciones.filter((accion, i)=>acciones.indexOf(accion)!=i), []);
    });
    it("la interfaz (acciones, parámetros y policy) no cambia sin querer", function(){
        var interfaz:{[accion:string]:string} = {};
        procedimientos.slice().sort((a, b)=>a.action<b.action?-1:1).forEach(p=>{
            interfaz[p.action] = `(${(p.parameters||[]).map(parametro=>parametro.name).join(', ')})${p.policy?' '+p.policy:''}`;
        });
        compararConReferencia('procedimientos', interfaz);
    });
});
