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
    ThemeProvider, createTheme, useScrollTrigger
} from "@mui/material";

/* Material-UI en el DM
 * El DM no usa el paquete de node: el navegador recibe el bundle UMD (lib/material-ui.*.js) y adapt.ts lo registra como "@mui/material".
 * Estos tests cubren lo que puede romperse al actualizar la librería: que el bundle cargue y exponga lo que usa el DM,
 * que el servidor lo encuentre donde lo busca, y que los componentes y el tema rendericen lo esperado.
 */

const RAIZ:string = path.resolve(__dirname, "../../../../");
const FUENTE_DM:string = path.join(RAIZ, "src/unlogged/ejemplo-precios.tsx");
const MODULO:string = "@mui/material";

type Exposicion = {[nombre:string]:unknown};

/** la carpeta de los bundles, como la arma backend-plus con module '@mui/material' y modPath '../umd' (ver clientIncludes en server-ipcba.js) */
function carpetaUmd():string{
    return path.resolve(path.dirname(require.resolve(MODULO)), "../umd");
}

/** carga el bundle como lo carga el navegador (script suelto, sin require) y devuelve lo que deja en window */
function cargarBundle(variante:"production.min"|"development"):Exposicion{
    var ventana:{MaterialUI?:Exposicion} = {};
    var contexto:vm.Context = vm.createContext({React, ReactDOM, window:ventana, console});
    var archivo:string = path.join(carpetaUmd(), `material-ui.${variante}.js`);
    vm.runInContext(fs.readFileSync(archivo, "utf8"), contexto, {filename:archivo});
    return contexto.MaterialUI as Exposicion;
}

/** nombres que el DM importa de una librería, leídos de su código fuente para que el test siga lo que se usa de verdad */
function importadosDeLaFuente(fuente:string, modulo:string):string[]{
    var bloque = new RegExp(`import\\s*\\{([^}]*)\\}\\s*from\\s*["']${modulo}["']`).exec(fuente);
    Assert.ok(bloque, `no se encontró el import de ${modulo}`);
    return bloque![1].replace(/\/\/.*$/gm, "").split(",").map(n=>n.trim()).filter(n=>n!="");
}

function renderizar(elemento:React.ReactElement):string{
    return ReactDOMServer.renderToStaticMarkup(elemento);
}

describe("DM: Material-UI", function(){
    this.timeout(20000);
    var fuente:string;
    before(function(){
        fuente = fs.readFileSync(FUENTE_DM, "utf8");
    });

    describe("bundle que recibe el navegador", function(){
        it("están los archivos que publica el servidor", function(){
            ["material-ui.production.min.js", "material-ui.development.js"].forEach(archivo=>{
                Assert.ok(fs.existsSync(path.join(carpetaUmd(), archivo)), archivo);
            });
        });
        (["production.min", "development"] as const).forEach(variante=>{
            describe(variante, function(){
                var ui:Exposicion;
                before(function(){
                    ui = cargarBundle(variante);
                });
                it("expone window.MaterialUI", function(){
                    Assert.ok(ui);
                });
                it("tiene todo lo que ejemplo-precios importa de Material-UI", function(){
                    var faltantes = importadosDeLaFuente(fuente, MODULO).filter(n=>ui[n] == null);
                    Assert.deepStrictEqual(faltantes, []);
                });
                it("los componentes y el tema funcionan con el React del navegador", function(){
                    var tema = (ui.createTheme as typeof createTheme)({palette:{primary:{main:"#3f51b5"}}});
                    // el bundle usa useLayoutEffect, que en el servidor React avisa que no hace nada; en el navegador sí
                    var errorOriginal = console.error;
                    console.error = (...args:unknown[])=>{
                        if(!/useLayoutEffect does nothing on the server/.test(String(args[0]))) errorOriginal(...args);
                    };
                    var html:string;
                    try{
                        html = renderizar(React.createElement(ui.ThemeProvider as typeof ThemeProvider, {theme:tema},
                            React.createElement(ui.Paper as typeof Paper, {children:"hola"})
                        ));
                    }finally{
                        console.error = errorOriginal;
                    }
                    Assert.ok(/class="[^"]*MuiPaper-root[^"]*"[^>]*>hola<\/div>/.test(html), html);
                });
            });
        });
    });

    describe("lo que usa el DM, renderizado", function(){
        it("Paper, IconButton, Fab y Switch", function(){
            Assert.ok(/<div class="[^"]*MuiPaper-root[^"]*"[^>]*>hola<\/div>/.test(renderizar(React.createElement(Paper, null, "hola"))));
            var boton = renderizar(React.createElement(IconButton, {"aria-label":"borrar", children:"x"}));
            Assert.ok(/<button[^>]*class="[^"]*MuiIconButton-root[^"]*"[^>]*aria-label="borrar"/.test(boton) || /<button[^>]*aria-label="borrar"[^>]*class="[^"]*MuiIconButton-root[^"]*"/.test(boton), boton);
            Assert.ok(/MuiFab-root/.test(renderizar(React.createElement(Fab, {color:"secondary", size:"small", children:"+"}))));
            var interruptor = renderizar(React.createElement(Switch, {checked:true, onChange:()=>{}, color:"primary"}));
            Assert.ok(/MuiSwitch-root/.test(interruptor) && /checked/.test(interruptor), interruptor);
        });
        it("Table con encabezado y filas", function(){
            var html = renderizar(React.createElement(Table, null,
                React.createElement(TableHead, null, React.createElement(TableRow, null, React.createElement(TableCell, null, "producto"))),
                React.createElement(TableBody, null, React.createElement(TableRow, null, React.createElement(TableCell, null, "arroz")))
            ));
            Assert.ok(/<table class="[^"]*MuiTable-root[^"]*">/.test(html), html);
            Assert.ok(/<thead class="[^"]*MuiTableHead-root[^"]*">/.test(html) && /<tbody class="[^"]*MuiTableBody-root[^"]*">/.test(html), html);
            Assert.ok(/<th[^>]*MuiTableCell-head[^>]*>producto<\/th>/.test(html), html);
            Assert.ok(/<td[^>]*MuiTableCell-body[^>]*>arroz<\/td>/.test(html), html);
        });
        it("SvgIcon dibuja la ruta recibida y CircularProgress es una barra de progreso", function(){
            var icono = renderizar(React.createElement(SvgIcon, null, React.createElement("path", {d:"M0 0h24v24H0z"})));
            Assert.ok(/<svg[^>]*MuiSvgIcon-root[^>]*viewBox="0 0 24 24"[^>]*><path d="M0 0h24v24H0z"><\/path><\/svg>/.test(icono), icono);
            Assert.ok(/role="progressbar"/.test(renderizar(React.createElement(CircularProgress))));
        });
        it("ScrollTop: useScrollTrigger y Zoom esconden el botón, y el tema da el espaciado", function(){
            // mismo patrón que ScrollTop de ejemplo-precios.tsx
            var tema = createTheme();
            var ScrollTop = function(props:{children:React.ReactNode}){
                var trigger:boolean = useScrollTrigger({disableHysteresis:true, threshold:100});
                return React.createElement(Zoom, {in:trigger, children:React.createElement("div", {
                    role:"presentation", style:{position:"fixed", bottom:tema.spacing(2), right:tema.spacing(2)}
                }, props.children)});
            };
            var html = renderizar(React.createElement(ScrollTop, null, "arriba"));
            Assert.ok(/<div[^>]*role="presentation"[^>]*>arriba<\/div>/.test(html), html);
            Assert.ok(/position:fixed;bottom:16px;right:16px/.test(html), html);
            Assert.ok(/visibility:\s*hidden/.test(html), `sin scroll el botón debe estar escondido: ${html}`);
        });
        it("el tema del DM conserva los colores de Material-UI 4", function(){
            // misma paleta que THEME de ejemplo-precios.tsx: la 5 trae otra por defecto
            var tema = createTheme({palette:{primary:{main:"#3f51b5"}, secondary:{main:"#f50057"}}});
            var html = renderizar(React.createElement(ThemeProvider, {theme:tema},
                React.createElement(Fab, {color:"secondary", children:"+"}),
                React.createElement(Switch, {color:"primary", checked:true, onChange:()=>{}})
            ));
            Assert.ok(/#f50057/i.test(html), `el botón secundario debe usar #f50057: ${html}`);
            Assert.ok(/#3f51b5/i.test(html), `el interruptor primario debe usar #3f51b5: ${html}`);
            Assert.ok(!/#1976d2|#9c27b0/i.test(html), `quedaron colores de la paleta por defecto de la 5: ${html}`);
        });
    });
});
