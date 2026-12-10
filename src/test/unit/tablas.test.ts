"use strict";

import * as Assert from "assert";
import { ROLES, DefinicionTabla, Referencia, Detalle, cargarApp, definirTabla, tablasRegistradas, compararConReferencia } from "./app-de-prueba";

/** tablas propias de la aplicación (las de backend-plus quedan fuera) */
function tablasPropias(){
    return tablasRegistradas().filter(registro=>!/node_modules/.test(registro.path));
}

function inconsistencias(definiciones:{[nombre:string]:DefinicionTabla}, todas:Set<string>):string[]{
    var problemas:string[] = [];
    Object.keys(definiciones).forEach(nombre=>{
        var definicion = definiciones[nombre];
        var campos = definicion.fields.map(campo=>campo.name);
        var tieneCampo = (tabla:string, campo:string)=>!definiciones[tabla] || definiciones[tabla].fields.some(c=>c.name==campo);
        if(definicion.name!=nombre) problemas.push(`${nombre}: se define con el nombre ${definicion.name}`);
        campos.filter((campo, i)=>campos.indexOf(campo)!=i).forEach(campo=>problemas.push(`${nombre}: campo repetido ${campo}`));
        (definicion.primaryKey||[]).filter(campo=>!campos.includes(campo)).forEach(campo=>problemas.push(`${nombre}: pk sin campo ${campo}`));
        var revisar = (tipo:string, destino:string|undefined, relacion:Referencia|Detalle)=>{
            if(!destino || !todas.has(destino)){
                problemas.push(`${nombre}: ${tipo} a tabla inexistente ${destino}`);
                return;
            }
            relacion.fields.forEach(par=>{
                var origen = typeof par == 'string' ? par : par.source;
                var llegada = typeof par == 'string' ? par : par.target;
                if(!campos.includes(origen)) problemas.push(`${nombre}: ${tipo} a ${destino} usa el campo inexistente ${origen}`);
                if(!tieneCampo(destino, llegada)) problemas.push(`${nombre}: ${tipo} apunta al campo inexistente ${destino}.${llegada}`);
            });
        };
        (definicion.foreignKeys||[]).concat(definicion.softForeignKeys||[]).forEach(fk=>revisar('fk', fk.references, fk));
        // los detalles con wScreen abren una pantalla, no una tabla
        (definicion.detailTables||[]).filter(detalle=>!detalle.wScreen).forEach(detalle=>revisar('detalle', detalle.table, detalle));
        (definicion.sortColumns||[]).filter(orden=>!campos.includes(orden.column)).forEach(orden=>problemas.push(`${nombre}: orden por campo inexistente ${orden.column}`));
    });
    return problemas.sort();
}

describe("tablas", function(){
    this.timeout(60000);
    before(function(){
        cargarApp();
    });
    ROLES.forEach(rol=>{
        it(`todas las definiciones se arman para el rol ${rol}`, function(){
            var errores:string[] = [];
            tablasPropias().forEach(registro=>{
                try{
                    var definicion = definirTabla(registro, rol);
                    if(!definicion.fields.length) errores.push(`${registro.name}: sin campos`);
                }catch(err){
                    errores.push(`${registro.name}: ${err instanceof Error ? err.message : err}`);
                }
            });
            Assert.deepStrictEqual(errores, []);
        });
    });
    it("no aparecen inconsistencias nuevas entre claves, referencias, detalles y orden", function(){
        var definiciones:{[nombre:string]:DefinicionTabla} = {};
        tablasPropias().forEach(registro=>definiciones[registro.name]=definirTabla(registro, 'programador'));
        var todas = new Set(tablasRegistradas().map(registro=>registro.name));
        compararConReferencia('inconsistencias-de-tablas', inconsistencias(definiciones, todas));
    });
    it("no aparecen tablas registradas dos veces", function(){
        var nombres = cargarApp().getTables().map(registro=>registro.name);
        compararConReferencia('tablas-registradas-dos-veces', nombres.filter((nombre, i)=>nombres.indexOf(nombre)!=i).sort());
    });
});
