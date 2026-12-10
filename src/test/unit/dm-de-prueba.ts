"use strict";

/** datos de ejemplo del DM para los tests */

import { Estructura, ProdAtr, RelAtr, RelPre, RelVis, TipoPrecio } from "../../unlogged/dm-tipos";

export function tipoPrecio(tipoprecio:string, espositivo:boolean, puedecopiar:boolean):TipoPrecio{
    return {tipoprecio, nombretipoprecio:tipoprecio, espositivo, puedecopiar, visibleparaencuestador:true};
}

export function prodAtr(atributo:number, cambios:Partial<ProdAtr> = {}):ProdAtr{
    return {
        atributo, rangodesde:null, rangohasta:null, orden:atributo, normalizable:false, prioridad:null, tiponormalizacion:null,
        opciones:'N', prodatrval:{}, valornormal:null, lista_prodatrval:[], mostrar_cant_um:false, validaropciones:false,
        alterable:true, visible:true, ...cambios
    };
}

export function estructura(atributos:ProdAtr[] = []):Estructura{
    var P = tipoPrecio('P', true, true);
    var tipos = {P, S:tipoPrecio('S', false, true), O:tipoPrecio('O', true, false)};
    var porAtributo:{[atributo:string]:ProdAtr} = {};
    atributos.forEach(a=>porAtributo[a.atributo]=a);
    return {
        atributos:{}, formularios:{}, informantes:{},
        productos:{P01:{producto:'P01', nombreproducto:'Azúcar común', especificacioncompleta:'', destacado:false, atributos:porAtributo, lista_atributos:atributos.map(a=>a.atributo)}},
        tipoPrecio:tipos, tiposPrecioDef:[P], tipoPrecioPredeterminado:P,
        razones:{
            1:{nombrerazon:'positiva', visibleparaencuestador:true, espositivoformulario:true, escierredefinitivoinf:false, escierredefinitivofor:false},
            2:{nombrerazon:'negativa', visibleparaencuestador:true, espositivoformulario:false, escierredefinitivoinf:false, escierredefinitivofor:false}
        },
        relmon:{ARS:{moneda:'ARS', valor_pesos:1}, USD:{moneda:'USD', valor_pesos:1000}}
    };
}

export function relAtr(atributo:number, valor:string|number|null, valoranterior:string|number|null = valor):RelAtr{
    // valoranterior puede venir nulo desde la base aunque el tipo no lo declare
    return {informante:1, formulario:10, producto:'P01', observacion:1, atributo, valor, valoranterior:valoranterior!, valoranteriorblanqueado:''};
}

export function relPre(cambios:Partial<RelPre> = {}):RelPre{
    return {
        informante:1, formulario:10, producto:'P01', observacion:1, precio:null, precioanterior:null, precioanteriorblanqueado:null,
        tipoprecio:null, tipoprecioanterior:null, tipoprecioanteriorblanqueado:null, atributos:[], cambio:null, comentariosrelpre:null,
        comentariosrelpre_1:null, esvisiblecomentarioendm_1:false, precionormalizado:null, precionormalizado_1:null, promobs_1:0,
        sinpreciohace4meses:false, ultimoperiodoconprecio:null, cantidadperiodossinprecio:null, ultimoprecioinformado:null,
        repregunta:false, adv:false, err:false, ...cambios
    };
}

export function relVis(razon:number|null, formulario:number = 10):RelVis{
    return {informante:1, formulario, razon, comentarios:null};
}
