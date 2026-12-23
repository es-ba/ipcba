"use strict";
import { datetime } from "best-globals";
import {LOCAL_STORAGE_STATE_NAME, hayHojaDeRuta} from "../unlogged/dm-react";
import {html}  from 'js-to-html';
import {MARCO_INSTALACION, agregarArchivo, marcarArchivoConError, urlDelContextoDeDescarga, consultarSesion, mostrarAvisoSesionVencida, mostrarInstalacionDeVersionNueva, hayInstalacionDeVersionNuevaEnPantalla} from "../unlogged/instalacion-dm";
declare var require: any;
const ServiceWorkerAdmin = require("service-worker-admin");

var reloadWithoutHash = ()=>{
    history.replaceState(null, '', `${location.origin+location.pathname}/../dm`);
    location.reload()
}

window.addEventListener('load', async function(){
    var layout = document.getElementById('total-layout')!;
    if(!layout){
        //console.log('no encuentro el DIV.total-layout')
        await myOwn.ready;
        layout = document.getElementById('total-layout')!;
    }
    await myOwn.ready;
    layout.innerHTML=MARCO_INSTALACION;
    // el DM tiene su propio aspecto: las reglas globales del skin (fuente, botones, inputs, ancho) no le tienen que llegar
    layout.classList.add('sin-skin');
    var startApp:()=>Promise<void> = async ()=>{};
    if(location.pathname.endsWith('/rescate')){
        try{
            const fileName = `${datetime.now().toYmdHms()}`;
            for (let x in localStorage){
                await myOwn.ajax.dm2_rescatar({localStorageItem:localStorage[x], localStorageItemKey:x, fileName:fileName})
                layout.append(
                    html.p(`item "${x}" de localStogage guardado.`).create()
                )
            }
            layout.append(
                html.p(`todos los items fueron salvados.`).create()
            )
        }catch(err){
            layout.append(
                html.p(`se produjo un error al salvar los datos del dm.`).create()
            )
        }
        try{
            var registrations = await navigator.serviceWorker.getRegistrations();
            for(let registration of registrations) {
                await registration.unregister()
            }
            layout.append(
                html.p(`todos los sw fueron desinstalados.`).create()
            )
        }catch(err){
            layout.append(
                html.p(`se produjo un error al desinstalar los sw.`).create()
            )
        }
    }else{
        if(location.pathname.endsWith('/dm')){
            if(hayHojaDeRuta()){
                startApp = async ()=>{
                    var version = await swa.getSW('version');
                    myOwn.setLocalVar('ipc2.0-app-cache-version', version);
                    const {periodo, panel, tarea} = myOwn.getLocalVar(LOCAL_STORAGE_STATE_NAME)!;
                    //@ts-ignore existe
                    dmHojaDeRuta({addrParamsHdr:{periodo, panel, tarea}});
                }
            }else{
                startApp = async ()=>{
                    //@ts-ignore existe
                    dmPantallaInicial();
                }
            }
            var refrescarStatus=async function(showScreen: string, newVersionAvaiable: string, _installing?: any){
                var buscandoActualizacion = location.href.endsWith('#inst=1');
                document.getElementById('nueva-version-instalada')!.style.display=newVersionAvaiable=='yes'?'':'none';
                document.getElementById('volver-de-instalacion')!.style.display=newVersionAvaiable=='yes'?'none':'';
                if(showScreen=='app' && !buscandoActualizacion && !hayInstalacionDeVersionNuevaEnPantalla()){
                    document.getElementById('instalado')!.style.display='';
                    document.getElementById('instalando')!.style.display='none';
                }else{
                    document.getElementById('instalado')!.style.display='none';
                    document.getElementById('instalando')!.style.display='';
                }
            };
            var swa = new ServiceWorkerAdmin();
            swa.installOrActivate({
                onEachFile: async (url: string, _error: any)=>{
                    //console.log('file: ',url);
                    agregarArchivo(url);
                },
                onInfoMessage: (m: any)=>{
                    console.log('message: ', m);
                    // 'Instalando' es lo primero que avisa service-worker-admin al encontrar una versión nueva, antes de que llegue el primer archivo
                    if(m == 'Instalando') mostrarInstalacionDeVersionNueva();
                },
                onError: async (err: any, context: any)=>{
                    console.log('error: '+(context?` en (${context})`:''), err);
                    console.log(context, err, 'error-console')
                    console.log('error al descargar cache', err.message)
                    if(context!='initializing service-worker' && await consultarSesion() == 'vencida'){
                        // sin sesión algunos archivos dan 401 y la instalación no puede completarse: no es un error de descarga (nada en rojo), hay que iniciar sesión
                        mostrarAvisoSesionVencida(await awaitForCacheLayout);
                        return;
                    }
                    var urlConError = urlDelContextoDeDescarga(context);
                    if(urlConError){
                        marcarArchivoConError(urlConError, err.message);
                    }
                    if(context!='initializing service-worker'){
                        var layout = await awaitForCacheLayout;
                        var cacheStatusElement = document.getElementById('cache-status');
                        if(!cacheStatusElement){
                            cacheStatusElement = html.p({id:'cache-status'}).create();
                            layout.insertBefore(cacheStatusElement, layout.firstChild);
                        }
                        cacheStatusElement.classList.remove('warning')
                        cacheStatusElement.classList.remove('all-ok')
                        cacheStatusElement.classList.add('danger')
                        cacheStatusElement.textContent='error al descargar la aplicación. ' + err.message;
                    }
                },
                onReadyToStart:startApp,
                onStateChange:refrescarStatus
            });
            // service-worker-admin sólo se entera de la versión nueva si engancha 'updatefound' a tiempo; si la instalación ya empezó al registrar, no avisa.
            // cuando el service worker nuevo se activa (skipWaiting) cambia el controller: ahí se avisa que hay una versión nueva
            navigator.serviceWorker.addEventListener('controllerchange', ()=>{
                refrescarStatus('app', 'yes');
            });
        }
        document.getElementById('refrescar')!.addEventListener('click',()=>{
            reloadWithoutHash()
        });
        document.getElementById('volver-de-instalacion-como')!.addEventListener('click',()=>{
            reloadWithoutHash()
        });
    }
})

var awaitForCacheLayout = async function prepareLayoutForCache(){
    await new Promise(function(resolve: (value?: any) => void, _reject: any){
        window.addEventListener('load',resolve);
    });
    var layout=(document.getElementById('cache-layout')||document.createElement('div'));
    if(!layout.id){
        layout.id='cache-layout';
        layout.appendChild(html.div({id:'app-versions'}).create());
        layout.appendChild(html.div({id:'app-status'}).create());
        document.body.appendChild(layout.appendChild(html.div({id:'cache-log'}).create()));
        document.body.insertBefore(layout,document.body.firstChild)
    }
    return layout;
}();