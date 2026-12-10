"use strict";

import { ROLES, POLITICAS, ItemMenu, Permisos, cargarApp, definirTabla, tablasRegistradas, usuario, compararConReferencia } from "./app-de-prueba";
import * as Assert from "assert";

type RolesPorPermiso = {[permiso:string]:string[]};

function opciones(items:ItemMenu[], prefijo:string):string[]{
    return items.reduce((lista:string[], item:ItemMenu)=>lista.concat(
        item.menuContent ? opciones(item.menuContent, prefijo+item.name+'/') : [prefijo+item.name]
    ), []);
}

function tablasDelMenu(items:ItemMenu[]):string[]{
    return items.reduce((lista:string[], item:ItemMenu)=>lista.concat(
        item.menuContent ? tablasDelMenu(item.menuContent) : item.menuType=='table' ? [item.table||item.name] : []
    ), []);
}

describe("permisos", function(){
    this.timeout(120000);
    it("los permisos declarados en las tablas no cambian sin querer", function(){
        var permisos:{[tabla:string]:RolesPorPermiso} = {};
        tablasRegistradas().filter(registro=>!/node_modules/.test(registro.path)).forEach(registro=>{
            var deLaTabla:RolesPorPermiso = {};
            var anotar = (permiso:string, rol:string)=>(deLaTabla[permiso] = deLaTabla[permiso]||[]).push(rol);
            ROLES.forEach(rol=>{
                var definicion = definirTabla(registro, rol);
                if(definicion.editable) anotar('editable', rol);
                var claves:(keyof Permisos)[] = ['insert', 'update', 'delete', 'import'];
                claves.filter(clave=>definicion.allow?.[clave]).forEach(clave=>anotar(clave, rol));
                definicion.fields.filter(campo=>campo.allow?.update || campo.editable).forEach(campo=>anotar('campo '+campo.name, rol));
            });
            if(Object.keys(deLaTabla).length){
                var compacto:RolesPorPermiso = {};
                Object.keys(deLaTabla).forEach(permiso=>compacto[permiso]=deLaTabla[permiso]);
                permisos[registro.name] = compacto;
            }
        });
        compararConReferencia('permisos-de-tablas', permisos);
    });
    POLITICAS.forEach(politica=>{
        describe(`menú con policy "${politica}"`, function(){
            function menuDe(rol:string){
                var app = cargarApp();
                app.config.server.policy = politica;
                return app.getVisibleMenu(app.getMenu({user:usuario(rol), be:app}), {user:usuario(rol)}).menu;
            }
            it("las opciones visibles para cada rol no cambian sin querer", function(){
                var porRol:{[rol:string]:string[]} = {};
                ROLES.forEach(rol=>porRol[rol]=opciones(menuDe(rol), ''));
                compararConReferencia('menu-'+(politica||'general'), porRol);
            });
            it("toda grilla del menú corresponde a una tabla registrada", function(){
                var registradas = new Set(tablasRegistradas().map(registro=>registro.name));
                ROLES.forEach(rol=>{
                    Assert.deepStrictEqual(tablasDelMenu(menuDe(rol)).filter(tabla=>!registradas.has(tabla)), [], rol);
                });
            });
        });
    });
});
