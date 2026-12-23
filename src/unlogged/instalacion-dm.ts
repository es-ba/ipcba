"use strict";
import {html} from 'js-to-html';

/* Pantalla de instalación del DM: progreso de la descarga de archivos, aviso de versión nueva y aviso de sesión vencida.
 * Se toma como referencia lo que hace dmencu. unlogged.ts la usa junto con service-worker-admin.
 */

/** los ids que usa unlogged.ts: nueva-version-instalada, refrescar, instalado, main_layout, instalando, volver-de-instalacion(-por-que|-como), archivos y mini-console.
 *  refrescarStatus muestra y oculta con style.display, por eso los bloques no usan display:flex en su propio style */
export const MARCO_INSTALACION:string = `
    <span id="mini-console"></span>

    <div id="nueva-version-instalada" style="
        position: fixed;
        top: 35%;
        left: 50%;
        transform: translate(-50%, -50%);
        z-index: 99999;
        display: none;
        background-color: #2e7d32;
        color: white;
        padding: 25px 48px;
        border-radius: 8px;
        box-shadow: 0px 11px 15px -7px rgba(0,0,0,0.2), 0px 24px 38px 3px rgba(0,0,0,0.14);
        font-family: 'Roboto', 'Helvetica', 'Arial', sans-serif;
        text-align: center;
        min-width: 300px;
        max-width: 90%;
    ">
        <div style="font-size: 22px; font-weight: 500; letter-spacing: 0.25px; margin-bottom: 24px;">¡instalación correcta!</div>
        <button id="refrescar" style="
            background-color: #ffffff;
            color: #2e7d32;
            border: none;
            padding: 10px 24px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 700;
            font-size: 14px;
            text-transform: uppercase;
            box-shadow: 0px 3px 5px -1px rgba(0,0,0,0.2);
            letter-spacing: 0.4px;
        ">Continuar</button>
    </div>

    <div id="instalado" style="display:none">
        <div id="main_layout"></div>
    </div>

    <div id="instalando" style="
        display: none;
        margin: 40px;
        background-color: #ffffff;
        color: #1e293b;
        padding: 32px;
        border-radius: 8px;
        box-shadow: 0px 8px 24px rgba(0,0,0,0.12);
        font-family: 'Roboto', 'Helvetica', 'Arial', sans-serif;
        border: 1px solid #e2e8f0;
    ">
        <div id="volver-de-instalacion" style="
            margin-bottom: 20px;
            border-bottom: 1px solid #e2e8f0;
            padding-bottom: 16px;
            overflow: hidden;
        ">
            <span style="
                display: inline-block;
                vertical-align: middle;
                width: 20px;
                height: 20px;
                margin-right: 14px;
                border: 2px solid #e2e8f0;
                border-radius: 50%;
                border-top-color: #1976d2;
                animation: sw-spin 0.8s linear infinite;
            "></span>
            <style>@keyframes sw-spin { to { transform: rotate(360deg); } }</style>
            <span id="volver-de-instalacion-por-que" style="vertical-align: middle; color: #1976d2; font-weight: 700; font-size: 13px; letter-spacing: 0.8px;">DESCARGANDO RECURSOS DE LA APLICACIÓN</span>
            <button id="volver-de-instalacion-como" style="
                float: right;
                background-color: transparent;
                color: #64748b;
                border: 1px solid #cbd5e1;
                padding: 6px 16px;
                border-radius: 4px;
                cursor: pointer;
                font-weight: 700;
                font-size: 12px;
                text-transform: uppercase;
            ">Volver</button>
        </div>

        <h2 style="color: #1e293b; font-size: 18px; font-weight: 400; margin: 0 0 16px 0;">Historial de instalación</h2>

        <div id="archivos" style="
            max-height: calc(100vh - 260px);
            overflow-y: auto;
            font-size: 13px;
            font-family: monospace;
            line-height: 1.6;
            color: #475569;
            background-color: #f8fafc;
            padding: 16px;
            border-radius: 4px;
            border: 1px solid #e2e8f0;
        "></div>
    </div>
`;

const ESTILO_ARCHIVO:string = 'white-space: nowrap; overflow: hidden; text-overflow: ellipsis; border-bottom: 1px solid rgba(0,0,0,0.05); padding: 2px 0;';
const ESTILO_ARCHIVO_CON_ERROR:string = ESTILO_ARCHIVO + ' color: #d32f2f; font-weight: 700; background-color: #ffebee; padding-left: 8px; border-radius: 2px;';

/** el panel de instalación está oculto mientras la aplicación sigue en pantalla (por ejemplo al bajarse una versión nueva) */
function panelInstalacionVisible():boolean{
    var instalando = document.getElementById('instalando');
    return !!instalando && instalando.style.display != 'none';
}

/** verdadero mientras la pantalla de instalación está mostrada por una versión nueva con la aplicación ya instalada */
var instalandoVersionNueva:boolean = false;
var mostrandoInstalacion:Promise<void>|null = null;

/** refrescarStatus muestra la aplicación cuando ya hay un service worker activo: durante una versión nueva tiene que dejar la pantalla de instalación */
export function hayInstalacionDeVersionNuevaEnPantalla():boolean{
    return instalandoVersionNueva;
}

/** al bajarse una versión nueva con la aplicación en pantalla, se muestra la misma pantalla que en la primera instalación (sin la hoja de ruta).
 *  Sin sesión la instalación falla enseguida con 401: ahí no se muestra, se avisa que hay que iniciar sesión */
export function mostrarInstalacionDeVersionNueva():Promise<void>{
    if(!mostrandoInstalacion){
        mostrandoInstalacion = (async ()=>{
            // sin service worker que controle la página es la primera instalación: ya la muestra refrescarStatus y al terminar tiene que mostrar la aplicación
            if(!navigator.serviceWorker.controller || panelInstalacionVisible()) return;
            if(await consultarSesion() != 'vigente') return;
            var instalado = document.getElementById('instalado');
            var instalando = document.getElementById('instalando');
            if(!instalado || !instalando) return;
            instalandoVersionNueva = true;
            instalado.style.display = 'none';
            instalando.style.display = '';
            window.scrollTo(0, 0);
        })();
    }
    return mostrandoInstalacion;
}

/** vuelve a la aplicación si la instalación de la versión nueva no puede seguir */
function volverALaAplicacion():void{
    mostrandoInstalacion = null;
    var instalando = document.getElementById('instalando');
    if(instalando) instalando.style.display = 'none';
    if(instalandoVersionNueva){
        instalandoVersionNueva = false;
        var instalado = document.getElementById('instalado');
        if(instalado) instalado.style.display = '';
    }
}

/** agrega un archivo descargado a la lista y deja visible el último */
export function agregarArchivo(url:string):void{
    var contenedor = document.getElementById('archivos');
    if(!contenedor) return;
    contenedor.append(html.div({id:url, style:ESTILO_ARCHIVO}, `> ${url}`).create());
    contenedor.scrollTop = contenedor.scrollHeight;
    mostrarInstalacionDeVersionNueva();
}

/** marca en rojo el archivo que no se pudo descargar */
export function marcarArchivoConError(url:string, mensaje:string):void{
    var elemento = document.getElementById(url);
    if(!elemento) return;
    elemento.setAttribute('style', ESTILO_ARCHIVO_CON_ERROR);
    elemento.textContent = `❌ Error: No se pudo descargar ${url} (${mensaje})`;
    var contenedor = document.getElementById('archivos');
    if(contenedor) contenedor.scrollTop = contenedor.scrollHeight;
}

/** el contexto con que service-worker-admin informa un error de descarga es 'caching <url>' */
export function urlDelContextoDeDescarga(contexto:string|undefined):string|null{
    return contexto && contexto.startsWith('caching ') ? contexto.substring('caching '.length).trim() : null;
}

export type EstadoSesion = 'vigente'|'vencida'|'sin-respuesta';

/** keep-alive.json contesta 200 con la sesión vigente; con la sesión vencida el servidor no lo contesta con 200.
 *  Si no hay respuesta (sin red) no se sabe: no se dice que la sesión venció */
export async function consultarSesion():Promise<EstadoSesion>{
    try{
        var respuesta = await fetch('keep-alive.json');
        return respuesta.status == 200 ? 'vigente' : 'vencida';
    }catch(_err:unknown){
        return 'sin-respuesta';
    }
}

export const ID_AVISO_SESION_VENCIDA:string = 'notification-update-banner';

/** cartel arriba a la derecha: hay una versión nueva pero para bajarla hay que volver a iniciar sesión */
export function mostrarAvisoSesionVencida(layout:HTMLElement):void{
    volverALaAplicacion();
    var aviso = document.getElementById(ID_AVISO_SESION_VENCIDA);
    if(!aviso){
        aviso = html.div({
            id: ID_AVISO_SESION_VENCIDA,
            style: 'position: fixed; top: 20px; right: 20px; background-color: #2c3e50; color: #ffffff; padding: 16px; border-radius: 8px; box-shadow: 0px 4px 12px rgba(0,0,0,0.3); max-width: 320px; z-index: 99999; font-family: sans-serif; border-left: 5px solid #3498db;'
        }).create();
        layout.appendChild(aviso);
    }
    aviso.innerHTML = '';
    var cerrar = html.span({style:'position: absolute; top: 8px; right: 12px; cursor: pointer; color: #bdc3c7; font-weight: bold; font-size: 14px;'}, '×').create();
    cerrar.onclick = ()=>{ aviso!.remove(); };
    var texto = html.div({style:'font-size: 14px; line-height: 1.4; padding-right: 12px; margin-bottom: 12px;'},
        'Hay una nueva versión disponible, pero requiere iniciar sesión nuevamente.'
    ).create();
    var iniciarSesion = html.button({
        style: 'background-color: #3498db; color: white; border: none; padding: 8px 12px; border-radius: 4px; cursor: pointer; font-weight: bold; font-size: 13px;'
    }, 'Iniciar Sesión').create();
    iniciarSesion.onclick = ()=>{
        window.location.href = `${location.origin + location.pathname}/../login`;
    };
    aviso.appendChild(cerrar);
    aviso.appendChild(texto);
    aviso.appendChild(iniciarSesion);
}
