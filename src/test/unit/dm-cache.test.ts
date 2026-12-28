"use strict";

import * as Assert from "assert";
import * as fs from "fs";
import * as http from "http";
import * as path from "path";
import * as vm from "vm";
import express = require("express");
import { AppDePrueba, RAIZ, cargarApp } from "./app-de-prueba";

/* Caché y funcionamiento sin conexión del DM
 * El DM se instala con un service worker (service-worker-admin) que descarga todos los archivos de createResourcesForCacheJson
 * en un caché con el nombre ipcba:<APP_DM_VERSION>. Si un solo archivo falla, la instalación entera falla y la tablet queda con la versión anterior.
 * Estos tests levantan los servicios estáticos de la aplicación (sin base de datos ni login), ejecutan el service worker
 * que genera el servidor con una Cache API simulada y comprueban:
 *   - que cada archivo de la lista existe y se sirve,
 *   - que todo lo que pide la página /dm está en el caché,
 *   - que sin red todo sale del caché,
 *   - que una versión nueva reemplaza a la anterior y que una instalación fallida deja la anterior funcionando.
 * No reemplazan la prueba en un navegador real.
 */

type ListaDeCache = {version:string, appName:string, cache:(string|{src:string})[], defaultFallback:string, fallbacks:{path:string, fallback:string}[]};
// excepción de tipado: la aplicación está escrita en JavaScript, acá se declara la parte que usan estos tests
type ConfigConSkin = {server:{policy?:string}, devel?:{useFileDevelopment?:boolean}, "client-setup":{skin?:string}};
type AppConServicios = AppDePrueba & {
    config:ConfigConSkin
    app:unknown
    createResourcesForCacheJson(parametros:object):ListaDeCache
    clientIncludesCompleted(req:null):{type:string, href?:string, src?:string}[]
    scanSkinFiles():void
    addUnloggedServices(app:express.Express, baseUrl:string):void
    addSchrödingerServices(app:express.Express, baseUrl:string):void
    addLoggedServices(opciones:object):void
};

type Pedido = {url:string};
type EventoSw = {
    request?:Pedido
    respuesta?:Promise<Response>|Response
    pendientes:Promise<unknown>[]
    waitUntil(promesa:Promise<unknown>):void
    respondWith(respuesta:Promise<Response>|Response):void
};
type Oyente = (evento:EventoSw)=>Promise<void>|void;
type Guardado = {status:number, tipo:string|null, cuerpo:ArrayBuffer};

/** Cache API mínima: guarda lo que descarga con fetch, como lo hace cache.add */
class CacheSimulado{
    entradas:Map<string, Guardado> = new Map();
    constructor(private descargar:(url:string)=>Promise<Response>, private base:string){}
    absoluta(pedido:string|Pedido):string{
        return new URL(typeof pedido == "string" ? pedido : pedido.url, this.base).href;
    }
    async add(pedido:string|Pedido):Promise<void>{
        var url = this.absoluta(pedido);
        var respuesta = await this.descargar(url);
        if(!respuesta.ok) throw new TypeError(`cache.add: ${url} respondió ${respuesta.status}`);
        this.entradas.set(url, {status:respuesta.status, tipo:respuesta.headers.get("content-type"), cuerpo:await respuesta.arrayBuffer()});
    }
    async match(pedido:string|Pedido):Promise<Response|undefined>{
        var guardado = this.entradas.get(this.absoluta(pedido));
        return guardado ? new Response(guardado.cuerpo, {status:guardado.status, headers:guardado.tipo ? {"content-type":guardado.tipo} : {}}) : undefined;
    }
    async keys():Promise<Pedido[]>{
        return Array.from(this.entradas.keys()).map(url=>({url}));
    }
}

class AlmacenSimulado{
    caches:Map<string, CacheSimulado> = new Map();
    constructor(private descargar:(url:string)=>Promise<Response>, private base:string){}
    async open(nombre:string):Promise<CacheSimulado>{
        var cache = this.caches.get(nombre) || new CacheSimulado(this.descargar, this.base);
        this.caches.set(nombre, cache);
        return cache;
    }
    async keys():Promise<string[]>{
        return Array.from(this.caches.keys());
    }
    async delete(nombre:string):Promise<boolean>{
        return this.caches.delete(nombre);
    }
}

/** La red del navegador: llega al servidor de prueba o falla como sin conexión */
class Red{
    conexion:boolean = true;
    pedidos:string[] = [];
    constructor(public base:string){}
    fetch = async (pedido:string|Pedido):Promise<Response>=>{
        var url = new URL(typeof pedido == "string" ? pedido : pedido.url, this.base).href;
        this.pedidos.push(url);
        if(!this.conexion) throw new TypeError("Failed to fetch");
        return fetch(url);
    };
}

/** Un service worker ejecutado en un contexto aislado con las globales que usa */
class ServiceWorkerSimulado{
    oyentes:{[evento:string]:Oyente[]} = {};
    constructor(codigo:string, public almacen:AlmacenSimulado, public red:Red){
        var oyentes = this.oyentes;
        var self = {
            addEventListener:(evento:string, oyente:Oyente)=>{ (oyentes[evento] = oyentes[evento] || []).push(oyente); },
            clients:{matchAll:async():Promise<unknown[]>=>[]},
            skipWaiting:async():Promise<void>=>{}
        };
        var contexto:vm.Context = vm.createContext({
            self, caches:almacen, fetch:red.fetch, URL, Blob, Response, Request,
            console:{log:()=>{}}
        });
        vm.runInContext(codigo, contexto, {filename:"sw-manifest.js"});
    }
    async disparar(tipo:string, request?:Pedido):Promise<EventoSw>{
        var evento:EventoSw = {
            request, pendientes:[],
            waitUntil(promesa:Promise<unknown>){ this.pendientes.push(promesa); },
            respondWith(respuesta:Promise<Response>|Response){ this.respuesta = respuesta; }
        };
        await Promise.all((this.oyentes[tipo] || []).map(oyente=>oyente(evento)));
        await Promise.all(evento.pendientes);
        return evento;
    }
    async instalar():Promise<void>{ await this.disparar("install"); }
    async activar():Promise<void>{ await this.disparar("activate"); }
    async pedir(url:string):Promise<Response>{
        var evento = await this.disparar("fetch", {url:new URL(url, this.red.base).href});
        return await evento.respuesta!;
    }
}

function silenciar<T>(funcion:()=>Promise<T>):Promise<T>{
    // la ruta del web manifest escribe en la consola toda la aplicación
    var original = console.log;
    console.log = ()=>{};
    return funcion().finally(()=>{ console.log = original; });
}

describe("DM: caché y funcionamiento sin conexión", function(){
    this.timeout(60000);
    var be:AppConServicios;
    var appAnterior:unknown;
    var servidor:http.Server;
    var base:string;
    var lista:ListaDeCache;
    var urls:string[];
    var codigoSw:string;
    var html:string;
    var skin:string|undefined;
    var configOriginal:ConfigConSkin;

    before(async function(){
        be = cargarApp() as unknown as AppConServicios;
        var servicios = express();
        servicios.use(function(req, _res, next){
            // lo que en el servidor completo ponen los middlewares de backend-plus y el login
            Object.assign(req, {useragent:{browser:"chrome", version:"120.0", source:"prueba"}, user:req.headers["x-sin-usuario"] ? undefined : {usu_usu:"prueba", rol:"encuestador"}, session:{}});
            next();
        });
        configOriginal = be.config;
        skin = be.config["client-setup"].skin;
        be.scanSkinFiles();
        be.addUnloggedServices(servicios, "");
        appAnterior = be.app;
        be.app = servicios;
        be.addSchrödingerServices(servicios, "");
        be.addLoggedServices({});
        servidor = servicios.listen(0, "127.0.0.1");
        await new Promise<void>(resolver=>servidor.once("listening", resolver));
        base = `http://127.0.0.1:${(servidor.address() as {port:number}).port}/`;
    });
    after(function(){
        be.config = configOriginal;
        be.app = appAnterior;
        servidor.close();
    });

    [false, true].forEach(desarrollo=>describe(desarrollo ? "con devel.useFileDevelopment (archivos de desarrollo)" : "en producción", function(){
        before(async function(){
            be.config = {...configOriginal, devel:{...configOriginal.devel, useFileDevelopment:desarrollo}};
            lista = be.createResourcesForCacheJson({});
            urls = lista.cache.filter((recurso):recurso is string=>typeof recurso == "string");
            codigoSw = await (await fetch(base + "sw-manifest.js")).text();
            html = await silenciar(async()=>await (await fetch(base + "dm")).text());
        });
        after(function(){
            be.config = configOriginal;
        });

        async function instalado(codigo:string = codigoSw):Promise<ServiceWorkerSimulado>{
            var red = new Red(base);
            var sw = new ServiceWorkerSimulado(codigo, new AlmacenSimulado(red.fetch, base), red);
            await silenciar(()=>sw.instalar());
            return sw;
        }

        it("sin usuario /dm redirige al login y vuelve a /dm después de ingresar", async function(){
            var respuesta = await fetch(base + "dm", {redirect:"manual", headers:{"x-sin-usuario":"1"}});
            Assert.strictEqual(respuesta.status, 302);
            Assert.strictEqual(respuesta.headers.get("location"), "/login#w=path&path=/dm");
        });

        it("sin usuario /planificacion redirige al login", async function(){
            var respuesta = await fetch(base + "planificacion", {redirect:"manual", headers:{"x-sin-usuario":"1"}});
            Assert.strictEqual(respuesta.status, 302);
            Assert.strictEqual(respuesta.headers.get("location"), "/login");
        });

        describe("lista de recursos", function(){
            it("el service worker del servidor lleva la versión y los recursos de la lista", function(){
                Assert.ok(codigoSw.includes(JSON.stringify(lista.version)));
                urls.forEach(url=>Assert.ok(codigoSw.includes(JSON.stringify(url)), url));
            });
            it("cada recurso de la lista se sirve", async function(){
                var fallidos:[string, number][] = [];
                await silenciar(async()=>{
                    for(var url of urls){
                        var respuesta = await fetch(base + url);
                        if(respuesta.status != 200) fallidos.push([url, respuesta.status]);
                    }
                });
                Assert.deepStrictEqual(fallidos, []);
            });
            it("la página pide los estilos del skin y los del skin se sirven", async function(){
            Assert.ok(skin, "la configuración de prueba debería tener skin");
            var delSkin = Array.from(html.matchAll(/href=['"]?(\S+?)['" >]/g)).map(m=>m[1]).filter(href=>href.startsWith(skin + "/"));
            Assert.ok(delSkin.length > 3, `estilos del skin ${skin} en la página: ${delSkin.length}`);
            Assert.deepStrictEqual(delSkin.filter(href=>!urls.includes(href)), []);
        });
        it("no hay recursos repetidos", function(){
                Assert.deepStrictEqual(urls.filter((url, i)=>urls.indexOf(url) != i), []);
            });
            it("Material-UI se sirve con la versión instalada", async function(){
                var servido = Buffer.from(await (await fetch(base + "lib/material-ui.production.min.js")).arrayBuffer());
                var archivo = path.resolve(path.dirname(require.resolve("@mui/material")), "../umd/material-ui.production.min.js");
                Assert.ok(servido.equals(fs.readFileSync(archivo)));
            });
            it("client-setup no se guarda en el caché: el cliente lo guarda por usuario y lo usa si no hay red", function(){
                Assert.ok(!urls.includes("client-setup"));
                Assert.ok(!urls.some(url=>/^material-styles|material-styles\./.test(url)), "material-styles ya no existe");
            });
            it("todos los estilos de clientIncludes están en la lista, para que sin conexión el DM tenga sus estilos", function(){
                var estilos = be.clientIncludesCompleted(null).filter(inclusion=>inclusion.type == "css").map(inclusion=>inclusion.href!);
                Assert.ok(estilos.length > 5);
                Assert.deepStrictEqual(estilos.filter(href=>!urls.includes(href)), []);
            });
            it("todo lo que pide la página /dm está en la lista", function(){
                var pedidos = Array.from(html.matchAll(/(?:src|href)=['"]?([^'" >]+)/g)).map(m=>m[1].replace(/^\.\//, ""));
                Assert.ok(pedidos.length > 40, "la página /dm debería pedir los scripts y estilos del DM");
                var faltantes = pedidos.filter((pedido, i)=>!urls.includes(pedido) && pedidos.indexOf(pedido) == i).sort();
                Assert.deepStrictEqual(faltantes, []);
            });
            it("el JS propio del DM se pide con la versión en la url, así un service worker viejo no le da JS viejo a un HTML nuevo", function(){
                var propios = ["adapt", "dm-tipos", "dm-funciones", "dm-react", "ejemplo-precios", "unlogged"].map(nombre=>`${nombre}.js?v=${lista.version.replace(/^#/, "")}`);
                propios.forEach(propio=>{
                    Assert.ok(urls.includes(propio), `${propio} debería estar en la lista de caché`);
                    Assert.ok(html.includes(propio), `${propio} debería pedirlo la página /dm`);
                });
                Assert.deepStrictEqual(urls.filter(url=>/^(adapt|dm-tipos|dm-funciones|dm-react|ejemplo-precios|unlogged)\.js$/.test(url)), []);
            });
            it("todos los scripts de la página /dm se piden con la versión en la url, también los de backend-plus", function(){
                var scripts = Array.from(html.matchAll(/<script[^>]*\ssrc=['"]?([^'" >]+)/g)).map(m=>m[1]);
                Assert.ok(scripts.length > 20, "la página /dm debería pedir los scripts del DM");
                // client/menu.js lo agrega mainPage por su cuenta y el servidor lo contesta vacío
                Assert.deepStrictEqual(scripts.filter(script=>script != "client/menu.js" && !script.endsWith(`?v=${lista.version.replace(/^#/, "")}`)), []);
            });
            it("las librerías también llevan la versión en la url: Material-UI 5 tiene el mismo nombre de archivo que la 4 y el caché viejo daría la 4", function(){
                var version = lista.version.replace(/^#/, "");
                var mui = desarrollo ? "lib/material-ui.development.js" : "lib/material-ui.production.min.js";
                Assert.ok(urls.includes(`${mui}?v=${version}`), mui);
                Assert.ok(html.includes(`${mui}?v=${version}`), mui);
                Assert.ok(!urls.includes(mui), "no debería estar sin versión: " + mui);
            });
            it("los íconos del manifiesto están en la lista y se sirven", async function(){
                var manifiesto = JSON.parse(await (await fetch(base + "carga-dm/web-manifest.webmanifest")).text()) as {icons:{src:string}[]};
                Assert.ok(manifiesto.icons.length > 0);
                for(var icono of manifiesto.icons){
                    var url = icono.src.replace(/^\.\.\//, "");
                    Assert.ok(urls.includes(url), `${url} debería estar en la lista de caché`);
                    Assert.strictEqual((await fetch(base + url)).status, 200, url);
                }
            });
            it("lo que carga el DM por su cuenta está en la lista", function(){
                var fuente = fs.readFileSync(path.join(RAIZ, "src/unlogged/ejemplo-precios.tsx"), "utf8");
                var bootstrap = /BOOTSTRAP_5_0_1_SRC\s*=\s*['"]([^'"]+)['"]/.exec(fuente);
                Assert.ok(bootstrap, "no se encontró BOOTSTRAP_5_0_1_SRC");
                Assert.ok(urls.includes(bootstrap![1]), bootstrap![1]);
            });
        });

        describe("instalación y uso sin conexión", function(){
            it("la instalación guarda todos los recursos en el caché de la versión", async function(){
                var sw = await instalado();
                var nombres = await sw.almacen.keys();
                Assert.deepStrictEqual(nombres, [`${lista.appName}:${lista.version}`]);
                var guardados = (await sw.almacen.open(nombres[0])).entradas;
                Assert.deepStrictEqual(urls.filter(url=>!guardados.has(new URL(url, base).href)), []);
            });
            it("sin conexión todos los recursos salen del caché, sin pedir nada a la red", async function(){
                var sw = await instalado();
                sw.red.conexion = false;
                sw.red.pedidos = [];
                for(var url of urls){
                    var respuesta = await silenciar(()=>sw.pedir(url));
                    Assert.strictEqual(respuesta.status, 200, url);
                }
                Assert.deepStrictEqual(sw.red.pedidos, []);
            });
            it("sin conexión los procedimientos del DM contestan con el fallback JSON y no con la página offline", async function(){
                Assert.ok(lista.fallbacks.length >= 6);
                Assert.ok(urls.indexOf("fallback-ajax") >= 0);
                var sw = await instalado();
                sw.red.conexion = false;
                for(var f of lista.fallbacks){
                    var respuesta = await silenciar(()=>sw.pedir(f.path));
                    var json = await respuesta.json() as {ok:boolean, error:{sinConexion:boolean}};
                    Assert.strictEqual(json.ok, false, f.path);
                    Assert.strictEqual(json.error.sinConexion, true, f.path);
                }
            });
            it("sin conexión Material-UI sale del caché igual que en el servidor", async function(){
                var nombreMui = desarrollo ? "material-ui.development.js" : "material-ui.production.min.js";
                var sw = await instalado();
                sw.red.conexion = false;
                var guardado = Buffer.from(await (await silenciar(()=>sw.pedir(`lib/${nombreMui}?v=${lista.version.replace(/^#/, "")}`))).arrayBuffer());
                var archivo = path.resolve(path.dirname(require.resolve("@mui/material")), "../umd/" + nombreMui);
                Assert.ok(guardado.equals(fs.readFileSync(archivo)));
            });
            it("client-setup va a la red aunque haya caché, para no fijar el del usuario que instaló", async function(){
                var sw = await instalado();
                sw.red.pedidos = [];
                await silenciar(()=>sw.pedir("client-setup"));
                Assert.deepStrictEqual(sw.red.pedidos, [base + "client-setup"]);
            });
            it("sin conexión lo que falta en el caché se contesta con la página offline, aunque se haya pedido otra cosa", async function(){
                var sw = await instalado();
                sw.red.conexion = false;
                var pagina = await (await silenciar(()=>sw.pedir("offline"))).text();
                var respuesta = await silenciar(()=>sw.pedir("css/no-esta-en-el-cache.css"));
                Assert.strictEqual(await respuesta.text(), pagina);
            });
        });

        describe("actualización de versión", function(){
            var VERSION_NUEVA = "#prueba-nueva";
            function conVersionNueva(codigo:string):string{
                return codigo.replace(JSON.stringify(lista.version), JSON.stringify(VERSION_NUEVA));
            }
            it("la versión nueva se guarda aparte y al activarse borra la anterior", async function(){
                var anterior = await instalado();
                await silenciar(()=>anterior.activar());
                var nuevo = new ServiceWorkerSimulado(conVersionNueva(codigoSw), anterior.almacen, anterior.red);
                await silenciar(()=>nuevo.instalar());
                Assert.deepStrictEqual((await anterior.almacen.keys()).sort(), [`${lista.appName}:${lista.version}`, `${lista.appName}:${VERSION_NUEVA}`].sort());
                await silenciar(()=>nuevo.activar());
                Assert.deepStrictEqual(await anterior.almacen.keys(), [`${lista.appName}:${VERSION_NUEVA}`]);
                anterior.red.conexion = false;
                for(var url of urls){
                    Assert.strictEqual((await silenciar(()=>nuevo.pedir(url))).status, 200, url);
                }
            });
            it("con la misma versión no hay caché nuevo: por eso hay que cambiar APP_DM_VERSION cuando cambia un archivo", async function(){
                var anterior = await instalado();
                var igual = new ServiceWorkerSimulado(codigoSw, anterior.almacen, anterior.red);
                await silenciar(()=>igual.instalar());
                Assert.strictEqual((await anterior.almacen.keys()).length, 1);
            });
            it("si falla un archivo la instalación falla y la versión anterior sigue funcionando sin conexión", async function(){
                var anterior = await instalado();
                await silenciar(()=>anterior.activar());
                var conFalla = conVersionNueva(codigoSw).replace('"offline"', '"offline","lib/no-existe.js"');
                Assert.notStrictEqual(conFalla, conVersionNueva(codigoSw));
                var nuevo = new ServiceWorkerSimulado(conFalla, anterior.almacen, anterior.red);
                await Assert.rejects(()=>silenciar(()=>nuevo.instalar()));
                anterior.red.conexion = false;
                for(var url of urls){
                    Assert.strictEqual((await silenciar(()=>anterior.pedir(url))).status, 200, url);
                }
            });
            it("si se instala sin conexión la instalación falla y queda la versión anterior", async function(){
                var anterior = await instalado();
                var nuevo = new ServiceWorkerSimulado(conVersionNueva(codigoSw), anterior.almacen, anterior.red);
                anterior.red.conexion = false;
                await Assert.rejects(()=>silenciar(()=>nuevo.instalar()));
                Assert.ok((await anterior.almacen.keys()).includes(`${lista.appName}:${lista.version}`));
                for(var url of urls){
                    Assert.strictEqual((await silenciar(()=>anterior.pedir(url))).status, 200, url);
                }
            });
        });
    }));
});
