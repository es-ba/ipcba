"use strict";

import * as Assert from "assert";
import * as fs from "fs";
import * as path from "path";
import * as vm from "vm";
import * as React from "react";
import * as ReactDOM from "react-dom";
import * as ReactDOMServer from "react-dom/server";
import {
    CircularProgress, Fab, IconButton, Paper, SvgIcon, Switch, Table, TableBody, TableCell, TableHead, TableRow, Zoom,
    useScrollTrigger
} from "@material-ui/core";
import { createStyles, makeStyles, Theme, ServerStyleSheets } from "@material-ui/core/styles";

/* Material-UI en el DM
 * El DM no usa el paquete de node: el navegador recibe los bundles UMD (lib/material-ui.*.js y lib/material-styles.*.js)
 * y adapt.ts los registra como "@material-ui/core" y "@material-ui/core/styles".
 * Estos tests cubren lo que puede romperse al actualizar la librería: que los bundles carguen y expongan lo que usa el DM,
 * y que los componentes y los estilos (makeStyles) rendericen lo esperado. Ante una migración de versión, ajustar los imports de arriba.
 */

const RAIZ:string = path.resolve(__dirname, "../../../../");
const FUENTE_DM:string = path.join(RAIZ, "src/unlogged/ejemplo-precios.tsx");

type Exposicion = {[nombre:string]:unknown};
type NavegadorSimulado = {window:{MaterialUI?:Exposicion, MaterialStyles?:Exposicion}, MaterialUI?:Exposicion};

function leerModulo(archivo:string):string{
    return fs.readFileSync(path.join(RAIZ, "node_modules", archivo), "utf8");
}

/** carga los bundles como los carga el navegador (script suelto, sin require) y devuelve lo que dejan en window */
function cargarBundles(variante:"production.min"|"development"):NavegadorSimulado{
    var navegador:NavegadorSimulado = {window:{}};
    var contexto:vm.Context = vm.createContext({React, ReactDOM, window:navegador.window, console});
    vm.runInContext(leerModulo(`@material-ui/core/umd/material-ui.${variante}.js`), contexto, {filename:`material-ui.${variante}.js`});
    navegador.window.MaterialUI = navegador.MaterialUI = contexto.MaterialUI as Exposicion;
    vm.runInContext(leerModulo(`material-styles/dist/material-styles.${variante}.js`), contexto, {filename:`material-styles.${variante}.js`});
    return navegador;
}

/** nombres que el DM importa de una librería, leídos de su código fuente para que el test siga lo que se usa de verdad */
function importadosDeLaFuente(fuente:string, modulo:string):string[]{
    var bloque = new RegExp(`import\\s*\\{([^}]*)\\}\\s*from\\s*["']${modulo}["']`).exec(fuente);
    Assert.ok(bloque, `no se encontró el import de ${modulo}`);
    return bloque![1].replace(/\/\/.*$/gm, "").split(",").map(n=>n.trim()).filter(n=>n!="" && n!="Theme");
}

describe("DM: Material-UI", function(){
    this.timeout(20000);
    var fuente:string;
    before(function(){
        fuente = fs.readFileSync(FUENTE_DM, "utf8");
    });

    describe("bundles que recibe el navegador", function(){
        (["production.min", "development"] as const).forEach(variante=>{
            describe(variante, function(){
                var navegador:NavegadorSimulado;
                before(function(){
                    navegador = cargarBundles(variante);
                });
                it("exponen window.MaterialUI y window.MaterialStyles", function(){
                    Assert.ok(navegador.window.MaterialUI);
                    Assert.ok(navegador.window.MaterialStyles);
                });
                it("MaterialUI tiene todo lo que ejemplo-precios importa de @material-ui/core", function(){
                    var faltantes = importadosDeLaFuente(fuente, "@material-ui/core").filter(n=>navegador.window.MaterialUI![n] == null);
                    Assert.deepStrictEqual(faltantes, []);
                });
                it("MaterialStyles tiene lo que ejemplo-precios importa de @material-ui/core/styles", function(){
                    var faltantes = importadosDeLaFuente(fuente, "@material-ui/core/styles").filter(n=>navegador.window.MaterialStyles![n] == null);
                    Assert.deepStrictEqual(faltantes, []);
                });
                it("makeStyles y los componentes se pueden usar con el React del navegador", function(){
                    var ui = navegador.window.MaterialUI!;
                    var estilos = navegador.window.MaterialStyles!;
                    var useEstilos = (estilos.makeStyles as (def:{[clase:string]:{[prop:string]:string|number}})=>()=>{[clase:string]:string})({root:{width:"100%"}});
                    var Prueba = function(){
                        var clases = useEstilos();
                        return React.createElement(ui.Paper as React.ComponentType<{className:string}>, {className:clases.root}, "hola");
                    };
                    var html = ReactDOMServer.renderToStaticMarkup(React.createElement(Prueba));
                    Assert.ok(/class="[^"]*MuiPaper-root[^"]*(makeStyles-root-|jss)\d+/.test(html), html);
                });
            });
        });
    });

    describe("lo que usa el DM, renderizado", function(){
        function renderizar(elemento:React.ReactElement):string{
            return ReactDOMServer.renderToStaticMarkup(elemento);
        }
        it("Paper, IconButton, Fab y Switch", function(){
            Assert.ok(/<div class="MuiPaper-root[^"]*"[^>]*>hola<\/div>/.test(renderizar(React.createElement(Paper, null, "hola"))));
            var boton = renderizar(React.createElement(IconButton, {"aria-label":"borrar"}, "x"));
            Assert.ok(/<button[^>]*class="MuiButtonBase-root MuiIconButton-root"[^>]*aria-label="borrar"/.test(boton) || /<button[^>]*aria-label="borrar"[^>]*class="MuiButtonBase-root MuiIconButton-root"/.test(boton), boton);
            Assert.ok(/MuiFab-root/.test(renderizar(React.createElement(Fab, {color:"primary", size:"small", children:"+"}))));
            var interruptor = renderizar(React.createElement(Switch, {checked:true, onChange:()=>{}}));
            Assert.ok(/MuiSwitch-root/.test(interruptor) && /checked/.test(interruptor), interruptor);
        });
        it("Table con encabezado y filas", function(){
            var html = renderizar(React.createElement(Table, null,
                React.createElement(TableHead, null, React.createElement(TableRow, null, React.createElement(TableCell, null, "producto"))),
                React.createElement(TableBody, null, React.createElement(TableRow, null, React.createElement(TableCell, null, "arroz")))
            ));
            Assert.ok(/<table class="MuiTable-root">/.test(html), html);
            Assert.ok(/<thead class="MuiTableHead-root">/.test(html) && /<tbody class="MuiTableBody-root">/.test(html), html);
            Assert.ok(/<th[^>]*MuiTableCell-head[^>]*>producto<\/th>/.test(html), html);
            Assert.ok(/<td[^>]*MuiTableCell-body[^>]*>arroz<\/td>/.test(html), html);
        });
        it("SvgIcon dibuja la ruta recibida y CircularProgress es una barra de progreso", function(){
            var icono = renderizar(React.createElement(SvgIcon, null, React.createElement("path", {d:"M0 0h24v24H0z"})));
            Assert.ok(/<svg[^>]*MuiSvgIcon-root[^>]*viewBox="0 0 24 24"[^>]*><path d="M0 0h24v24H0z"><\/path><\/svg>/.test(icono), icono);
            Assert.ok(/role="progressbar"/.test(renderizar(React.createElement(CircularProgress))));
        });
        it("ScrollTop: useScrollTrigger y Zoom esconden el botón y makeStyles genera los estilos fijos", function(){
            // mismo patrón que ScrollTop de ejemplo-precios.tsx
            var useEstilos = makeStyles((theme:Theme)=>createStyles({
                root:{position:"fixed", bottom:theme.spacing(2), right:theme.spacing(2)}
            }));
            var ScrollTop = function(props:{children:React.ReactNode}){
                var clases = useEstilos();
                var trigger:boolean = useScrollTrigger({disableHysteresis:true, threshold:100});
                return React.createElement(Zoom, {in:trigger, children:React.createElement("div", {role:"presentation", className:clases.root}, props.children)});
            };
            var hojas = new ServerStyleSheets();
            var html = renderizar(hojas.collect(React.createElement(ScrollTop, null, "arriba")));
            var css = hojas.toString();
            Assert.ok(/<div role="presentation" class="makeStyles-root-\d+"[^>]*>arriba<\/div>/.test(html), html);
            Assert.ok(/visibility:\s*hidden|visibility: hidden/.test(html), `sin scroll el botón debe estar escondido: ${html}`);
            Assert.ok(/position:\s*fixed/.test(css) && /bottom:\s*16px/.test(css) && /right:\s*16px/.test(css), css);
        });
        it("makeStyles con estilos fijos (tabla y botones de la hoja de ruta)", function(){
            var useEstilos = makeStyles({
                root:{width:"100%", overflowX:"auto"},
                table:{minWidth:650}
            });
            var Prueba = function(){
                var clases = useEstilos();
                return React.createElement("div", {className:clases.root}, React.createElement("span", {className:clases.table}));
            };
            var hojas = new ServerStyleSheets();
            renderizar(hojas.collect(React.createElement(Prueba)));
            var css = hojas.toString();
            Assert.ok(/width:\s*100%/.test(css) && /overflow-x:\s*auto/.test(css) && /min-width:\s*650px/.test(css), css);
        });
    });
});
