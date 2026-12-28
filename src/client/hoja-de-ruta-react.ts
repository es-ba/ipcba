import {html}  from 'js-to-html';
import {HDR_OPENED_LOCALSTORAGE_NAME, LOCAL_STORAGE_STATE_NAME, ESTRUCTURA_LOCALSTORAGE_NAME,
       registrarRelevamientoAbiertoLocalStorage, borrarDatosRelevamientoLocalStorage,
       hayHdrRelevando, rescatarLocalStorage } from "../unlogged/dm-react";
import {dmHojaDeRuta} from "../unlogged/ejemplo-precios";
import { HojaDeRuta, Estructura } from '../unlogged/dm-tipos';
import * as likeAr from "like-ar";

declare var require: any;

var my=myOwn;

myOwn.wScreens.dm=async function(){
    history.replaceState(null, '', `./dm`);
    location.reload(); //así fuerza búsqueda de service worker
};

myOwn.clientSides.prepararDM={
    update: false as any,
    prepare: function(depot, fieldName){
        var td = depot.rowControls[fieldName];
        var boton = html.button({class:'boton-sincronizacion'},'preparar').create();
        td.appendChild(boton);
        boton.onclick= async function(){
            boton.disabled=true;
            var waitGif=html.img({src:'img/loading16.gif'}).create()
            td.appendChild(waitGif);
            try{
                var result = await my.ajax.dm2_preparar({
                    periodo: depot.row.periodo,
                    panel: depot.row.panel,
                    tarea: depot.row.tarea,
                    informante: null,
                    visita: null,
                    demo: false,
                })
                if(result.tieneprecioscargados){
                    alertPromise('La hoja de ruta que preparó tiene precios cargados')
                }
                var grid=depot.manager;
                grid.retrieveRowAndRefresh(depot)
            }catch(err: any){
                my.alertError(err);
            }finally{
                boton.disabled=false;
                waitGif.style.display = 'none';
            };
        }
    }
}

myOwn.clientSides.blanquearDM={
    update: false as any,
    prepare: function(depot, fieldName){
        var td = depot.rowControls[fieldName];
        var boton = html.button({class:'boton-sincronizacion'},'blanquear').create();
        td.appendChild(boton);
        var {periodo, panel, tarea, encuestador} = depot.row;
        boton.onclick= async function(){
            var mainDiv = html.div().create()
            mainDiv.appendChild(
                html.div({},[
                    html.div({class:'danger'}, [`Está por blanquear el período ${periodo}, panel ${panel}, tarea ${tarea}, encuestador ${encuestador}
                        no se podrá descargar el dispositivo.`
                    ])
                ]).create()
            );
            var inputForzar = html.input({class:'input-forzar'}).create();
            mainDiv.appendChild(html.div([
                html.div(['Se puede forzar el blanqueo ',inputForzar])
            ]).create());
            var forzar = await confirmPromise(mainDiv, {
                withCloseButton: false,
                reject:false,
                buttonsDef:[
                    {label:'forzar blanqueo', value:true},
                    {label:'cancelar blanqueo', value:false}
                ]
            } as any);
            if(forzar){
                if(inputForzar.value=='forzar'){
                    var waitGif: HTMLImageElement | undefined;
                    try{
                        boton.disabled=true;
                        waitGif=html.img({src:'img/loading16.gif'}).create()
                        td.appendChild(waitGif);
                        await my.ajax.dm2_carga_blanquear({
                            periodo: periodo,
                            panel: panel,
                            tarea: tarea,
                        });
                        var grid=depot.manager;
                        grid.retrieveRowAndRefresh(depot)
                    }catch(err: any){
                        my.alertError(err);
                    }finally{
                        boton.disabled=false;
                        if(waitGif){
                            waitGif.style.display = 'none';
                        }
                    };
                }else{
                    alertPromise('si necesita blanquear escriba forzar.')
                }
            }
        }
    }
}

//relevamiento directo

const FILTRO_RELEVAMIENTO = "filtro_relevamiento";
const SORT_COLUMNS_RELEVAMIENTO = "sort_columns_relevamiento";

myOwn.wScreens.relevamiento=function(_addrParams){
    //PROVISORIO
    if(!my.existsLocalVar(HDR_OPENED_LOCALSTORAGE_NAME) && localStorage[HDR_OPENED_LOCALSTORAGE_NAME]=='true'){
        rescatarLocalStorage()
    }
    //FIN PROVISORIO
    if(hayHdrRelevando()){
        var estructura:Estructura = my.getLocalVar(ESTRUCTURA_LOCALSTORAGE_NAME)!;
        var hdr:HojaDeRuta = my.getLocalVar(LOCAL_STORAGE_STATE_NAME)!;
        return dmHojaDeRuta({customData: {estructura, hdr}}) as any;
    }else{
        var mainLayout = document.getElementById('main_layout')!;
        var filterColumns = my.getSessionVar(FILTRO_RELEVAMIENTO) || [];
        var sortColumns = my.getSessionVar(SORT_COLUMNS_RELEVAMIENTO) || [];
        my.removeSessionVar(FILTRO_RELEVAMIENTO);
        my.removeSessionVar(SORT_COLUMNS_RELEVAMIENTO);
        return my.tableGrid('relevamiento',mainLayout,{tableDef:{filterColumns, sortColumns} as any}) as any;
    }
};

myOwn.clientSides.abrir={
    update: function(depot, fieldName){
        var row = depot.row;
        depot.rowControls[fieldName].button.textContent = row.usuario ? 'tomar' : 'abrir';
        depot.rowControls[fieldName].button.style.fontWeight = row.usuario ? 'normal' : 'bold';
        var tcolor = row.usuario ? 'white' : 'black';
        // var color = row.usuario ? '-internal-light-dark-color(rgb(255, 229, 229), rgb(74, 74, 74))' : '-internal-light-dark-color(rgb(239, 239, 239), rgb(74, 74, 74))';
        var color = row.usuario ? 'red' :(
            row.cantpreciosinconsistentes>0 ? '#efaf7b' /* naranja */: (
            row.cantformulariosfaltantes==0 && row.cantpreciosfaltantes==0 ? '#8D8' /*verde*/: (
            row.cantformularioscompletos>0 || row.cantprecioscompletos>0 ? '#EE8' /*amarillo*/: (
            '#DDD' /*gris */
        ))));
        depot.rowControls[fieldName].button.style.backgroundColor=color;
        depot.rowControls[fieldName].button.style.color=tcolor;
    },
    prepare: function(depot, fieldName){
        var {periodo, panel, tarea, informante, visita} = depot.row;
        var openButton = html.button({},'abrir').create();
        depot.rowControls[fieldName].appendChild(openButton);
        depot.rowControls[fieldName].style.textAlign='center';
        var restablecerBotonAbrirFun = function restablecerBotonAbrirFun(){
            depot.rowControls[fieldName].innerHTML = '';
            depot.rowControls[fieldName].appendChild(openButton);
            openButton.disabled=false;
        }
        openButton.onclick=async function(){
            openButton.disabled=true;
            try{
                var relevarFun = async function(){
                    try{
                        var result = await my.ajax.dm2_preparar({
                            periodo: periodo,
                            panel: panel,
                            tarea: tarea,
                            informante: informante,
                            visita: visita,
                            demo: false,
                        });
                        try{
                            if(depot.manager.view.filter){
                                //value, column,  operator
                                var myFilters = depot.manager.view.filter.map(filter=>{
                                    return likeAr(filter.row).map((value, colname)=>{
                                        return {value:value, column:colname, operator: (filter as any).rowSymbols[colname]}
                                    }).array()
                                })
                                my.setSessionVar(FILTRO_RELEVAMIENTO, myFilters);
                            }else{
                                my.removeSessionVar(FILTRO_RELEVAMIENTO);
                            }
                            if((depot.manager.view as any).sortColumns){
                                my.setSessionVar(SORT_COLUMNS_RELEVAMIENTO, (depot.manager.view as any).sortColumns.map((sortColumn: any)=>{return {column:sortColumn.column, order: sortColumn.order}}));
                            }else{
                                my.removeSessionVar(SORT_COLUMNS_RELEVAMIENTO)
                            }
                        }catch(err){
                            //si hay error por algun motivo, no guardo nada
                            my.removeSessionVar(FILTRO_RELEVAMIENTO);
                            my.removeSessionVar(SORT_COLUMNS_RELEVAMIENTO);
                        }
                        registrarRelevamientoAbiertoLocalStorage(periodo, panel, tarea, informante, result.hdr, result.estructura, result.token)
                        dmHojaDeRuta({customData: {estructura:result.estructura, hdr:result.hdr}});
                    }catch(err: any){
                        alertPromise(err.message);
                        borrarDatosRelevamientoLocalStorage();
                        throw new Error(err.message);
                    }finally{
                        restablecerBotonAbrirFun()
                    }
                }
                depot.rowControls[fieldName].appendChild(html.img({src:'img/loading16.gif'}).create());
                var abierto = await my.ajax.dm2_relevamiento_chequear_informante_abierto({
                    periodo: periodo,
                    panel: panel,
                    tarea: tarea,
                    informante: informante,
                    visita: visita,
                });
                if(abierto.informanteAbierto){
                    var mainDiv = html.div().create()
                    mainDiv.appendChild(
                        html.div({},[
                            html.div({class:'danger'}, [`El panel ${panel}, tarea ${tarea}, informante ${informante} se encuentra cargado
                                en otro dispositivo. Si continua no se podrá descargar el mismo.`
                            ].concat(
                                abierto.dispositivosAbiertos.map((openedForm:any)=>
                                    html.div(`usuario: ${openedForm.username}, SO: ${openedForm.useragent.os}, navegador: ${openedForm.useragent.browser+ ' ' + openedForm.useragent.version}`).create()
                                )
                            ))
                        ]).create()
                    );
                    var inputForzar = html.input({class:'input-forzar'}).create();
                    mainDiv.appendChild(html.div([
                        html.div(['Se puede forzar la carga ',inputForzar])
                    ]).create());
                    var forzar = await confirmPromise(mainDiv, {
                        withCloseButton: false,
                        reject:false,
                        buttonsDef:[
                            {label:'forzar carga', value:true},
                            {label:'cancelar carga', value:false}
                        ]
                    } as any);
                    if(forzar){
                        if(inputForzar.value=='forzar'){
                            relevarFun();
                        }else{
                            restablecerBotonAbrirFun()
                            alertPromise('si necesita cargar el D.M. escriba forzar.')
                        }
                    }else{
                        restablecerBotonAbrirFun()
                    };
                }else{
                    relevarFun();
                }
            }catch(err: any){
                borrarDatosRelevamientoLocalStorage()
                alertPromise(err.message);
                restablecerBotonAbrirFun();
                throw err;
            }

        }
        depot.rowControls[fieldName].button=openButton;
        depot.rowControls[fieldName].button.style.webkitAppearance='button';
        depot.rowControls[fieldName].button.style.border='0.5px solid black';
        depot.rowControls[fieldName].button.style.borderRadius='3px';
   }
}
//fin relevamiento directo