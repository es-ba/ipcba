"use strict";

import * as Assert from "assert";
import * as fs from "fs";
import * as path from "path";

/* Pantalla de instalación del DM (src/unlogged/instalacion-dm.ts)
 * Se prueba lo que no necesita un navegador: que el marco tenga los elementos que busca el código y las funciones que deciden qué mostrar.
 * Lo que dibuja en el documento (agregarArchivo, marcarArchivoConError, mostrarAvisoSesionVencida) se prueba a mano en el navegador.
 */

type EstadoSesion = "vigente"|"vencida"|"sin-respuesta";
type ModuloInstalacion = {
    MARCO_INSTALACION:string,
    urlDelContextoDeDescarga:(contexto:string|undefined)=>string|null,
    consultarSesion:()=>Promise<EstadoSesion>,
};

const RAIZ:string = path.resolve(__dirname, "../../../../");
const FUENTES:string[] = ["src/unlogged/unlogged.ts", "src/unlogged/instalacion-dm.ts"];

describe("DM: pantalla de instalación", function(){
    var modulo:ModuloInstalacion;
    before(function(){
        modulo = require(path.join(RAIZ, "dist/unlogged/instalacion-dm.js")) as ModuloInstalacion;
    });

    it("el marco tiene todos los elementos que buscan unlogged.ts e instalacion-dm.ts", function(){
        var buscados = new Set<string>();
        FUENTES.forEach(fuente=>{
            var codigo = fs.readFileSync(path.join(RAIZ, fuente), "utf8");
            Array.from(codigo.matchAll(/getElementById\(\s*['"]([^'"]+)['"]\s*\)/g)).forEach(m=>buscados.add(m[1]));
        });
        // los crean otras partes del código, no el marco
        ["cache-layout", "cache-status", "total-layout", "notification-update-banner"].forEach(id=>buscados.delete(id));
        Assert.ok(buscados.size >= 7, "no se encontraron los getElementById: " + Array.from(buscados).join(", "));
        var definidos = new Set(Array.from(modulo.MARCO_INSTALACION.matchAll(/\sid="([^"]+)"/g)).map(m=>m[1]));
        Assert.deepStrictEqual(Array.from(buscados).filter(id=>!definidos.has(id)).sort(), []);
    });

    it("los ids del marco no se repiten", function(){
        var ids = Array.from(modulo.MARCO_INSTALACION.matchAll(/\sid="([^"]+)"/g)).map(m=>m[1]);
        Assert.deepStrictEqual(ids.filter((id, i)=>ids.indexOf(id) != i), []);
    });

    it("el panel de instalación y el aviso de versión nueva arrancan ocultos: refrescarStatus decide cuándo mostrarlos", function(){
        ["instalando", "nueva-version-instalada", "instalado"].forEach(id=>{
            var elemento = new RegExp(`<div id="${id}"[^>]*>`).exec(modulo.MARCO_INSTALACION.replace(/\s+/g, " "));
            Assert.ok(elemento, id);
            Assert.ok(/display:\s*none/.test(elemento![0]), `${id} debería empezar con display:none`);
        });
    });

    it("el DM se marca como sin-skin y el skin instalado respeta esa marca en sus reglas globales", function(){
        var unlogged = fs.readFileSync(path.join(RAIZ, "src/unlogged/unlogged.ts"), "utf8");
        Assert.ok(/classList\.add\(\s*['"]sin-skin['"]\s*\)/.test(unlogged), "unlogged.ts debería agregar la clase sin-skin al layout");
        var estilos = fs.readFileSync(path.join(RAIZ, "node_modules/backend-skins/dist/modern/css/my-menu.styl"), "utf8");
        Assert.ok(estilos.includes(".sin-skin *"), "backend-skins instalado no tiene la exclusión .sin-skin: hay que subir la versión");
        Assert.ok(estilos.includes("#total-layout:not(.sin-skin)"), "backend-skins instalado no deja sin min-width al layout sin-skin");
    });

    describe("urlDelContextoDeDescarga", function(){
        it("saca la url del contexto de un error de descarga", function(){
            Assert.strictEqual(modulo.urlDelContextoDeDescarga("caching lib/react.production.min.js?v=26-12-22"), "lib/react.production.min.js?v=26-12-22");
        });
        it("devuelve null con otros contextos", function(){
            Assert.strictEqual(modulo.urlDelContextoDeDescarga("initializing service-worker"), null);
            Assert.strictEqual(modulo.urlDelContextoDeDescarga("installing"), null);
            Assert.strictEqual(modulo.urlDelContextoDeDescarga(undefined), null);
        });
    });

    describe("consultarSesion", function(){
        var fetchOriginal:typeof fetch;
        var global_:{fetch:typeof fetch} = global as unknown as {fetch:typeof fetch};
        beforeEach(function(){ fetchOriginal = global_.fetch; });
        afterEach(function(){ global_.fetch = fetchOriginal; });
        function contestar(status:number):void{
            global_.fetch = (async ()=>({status}) as Response) as typeof fetch;
        }
        it("con la sesión vigente keep-alive.json contesta 200", async function(){
            contestar(200);
            Assert.strictEqual(await modulo.consultarSesion(), "vigente");
        });
        it("si el servidor no contesta 200 la sesión venció", async function(){
            contestar(401);
            Assert.strictEqual(await modulo.consultarSesion(), "vencida");
            contestar(404);
            Assert.strictEqual(await modulo.consultarSesion(), "vencida");
        });
        it("sin red no se puede decir que la sesión venció", async function(){
            global_.fetch = (async ()=>{ throw new Error("net::ERR_INTERNET_DISCONNECTED"); }) as typeof fetch;
            Assert.strictEqual(await modulo.consultarSesion(), "sin-respuesta");
        });
    });
});
