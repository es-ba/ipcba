"use strict";

import * as Assert from "assert";
import { ProdAtr, RelPre } from "../../unlogged/dm-tipos";
import { estructura, prodAtr, relAtr, relPre, relVis } from "./dm-de-prueba";
import {
    COLOR_ERRORES, puedeCopiarTipoPrecio, puedeCopiarAtributos, muestraFlechaCopiarAtributos, puedeCambiarPrecioYAtributos,
    puedeCambiarTP, tpNecesitaConfirmacion, calcularCambioAtributosEnPrecio, precioTieneAtributosCargados, normalizarPrecio,
    controlarAtributo, controlarPrecio, precioTieneError, precioTieneAdvertencia, precioEstaPendiente, razonNecesitaConfirmacion,
    criterio, getObservacionesFiltradas, filterNotNull, simplificateText, parseString
} from "../../unlogged/dm-funciones";

describe("DM: reglas de carga", function(){
    var e = estructura();
    it("copia el tipo de precio anterior sólo si está vacío y el anterior lo permite", function(){
        Assert.ok(puedeCopiarTipoPrecio(e, relPre({tipoprecioanterior:'P'})));
        Assert.ok(!puedeCopiarTipoPrecio(e, relPre({tipoprecioanterior:'O'})));
        Assert.ok(!puedeCopiarTipoPrecio(e, relPre({tipoprecio:'S', tipoprecioanterior:'P'})));
        Assert.ok(!puedeCopiarTipoPrecio(e, relPre()));
    });
    it("copia atributos si hay valores anteriores y el tipo de precio no es negativo", function(){
        var atributos = [relAtr(1, null, 'a')];
        Assert.ok(puedeCopiarAtributos(e, relPre({atributos})));
        Assert.ok(puedeCopiarAtributos(e, relPre({atributos, tipoprecio:'P'})));
        Assert.ok(!puedeCopiarAtributos(e, relPre({atributos, tipoprecio:'S'})));
        Assert.ok(!puedeCopiarAtributos(e, relPre({atributos:[relAtr(1, null, null)]})));
    });
    it("muestra la flecha de copiar atributos sólo si no hay marca de cambio", function(){
        var atributos = [relAtr(1, null, 'a')];
        Assert.ok(muestraFlechaCopiarAtributos(e, relPre({atributos})));
        Assert.ok(!muestraFlechaCopiarAtributos(e, relPre({atributos, cambio:'C'})));
    });
    it("no permite cambiar precio ni atributos con tipo de precio negativo", function(){
        Assert.ok(puedeCambiarPrecioYAtributos(e, relPre()));
        Assert.ok(puedeCambiarPrecioYAtributos(e, relPre({tipoprecio:'P'})));
        Assert.ok(!puedeCambiarPrecioYAtributos(e, relPre({tipoprecio:'S'})));
    });
    it("permite cargar tipo de precio sólo con razón positiva", function(){
        Assert.ok(puedeCambiarTP(e, relVis(1)));
        Assert.ok(!puedeCambiarTP(e, relVis(2)));
        Assert.ok(!puedeCambiarTP(e, relVis(null)));
    });
    it("pide confirmación al poner un tipo de precio negativo sobre un precio cargado", function(){
        Assert.ok(tpNecesitaConfirmacion(e, relPre({precio:10}), 'S'));
        Assert.ok(!tpNecesitaConfirmacion(e, relPre({precio:10}), 'P'));
        Assert.ok(!tpNecesitaConfirmacion(e, relPre(), 'S'));
    });
    it("pide confirmación para una razón negativa", function(){
        Assert.ok(razonNecesitaConfirmacion(e, relVis(null), 2));
        Assert.ok(!razonNecesitaConfirmacion(e, relVis(null), 1));
        Assert.ok(!razonNecesitaConfirmacion(e, relVis(null), 0));
    });
    it("marca C si algún atributo difiere del anterior", function(){
        Assert.strictEqual(calcularCambioAtributosEnPrecio(relPre({atributos:[relAtr(1, 'a', 'a')]})), '=');
        Assert.strictEqual(calcularCambioAtributosEnPrecio(relPre({atributos:[relAtr(1, 'a', 'a'), relAtr(2, 3, 4)]})), 'C');
    });
    it("detecta si hay atributos cargados", function(){
        Assert.ok(precioTieneAtributosCargados(relPre({atributos:[relAtr(1, 'a')]})));
        Assert.ok(!precioTieneAtributosCargados(relPre({atributos:[relAtr(1, null)]})));
    });
});

describe("DM: normalización de precios", function(){
    function normalizar(tiponormalizacion:string, valor:string|number|null, valornormal:number|null = null, precio:number = 120){
        var e = estructura([prodAtr(1, {normalizable:true, tiponormalizacion, valornormal})]);
        return normalizarPrecio(relPre({precio, atributos:[relAtr(1, valor)]}), e);
    }
    it("sin precio no hay precio normalizado", function(){
        Assert.strictEqual(normalizarPrecio(relPre(), estructura()), null);
        Assert.strictEqual(normalizarPrecio(relPre({precio:0}), estructura()), null);
    });
    it("sin atributos normalizables devuelve el precio", function(){
        var e = estructura([prodAtr(1)]);
        Assert.strictEqual(normalizarPrecio(relPre({precio:120, atributos:[relAtr(1, 5)]}), e), 120);
    });
    it("Normal: lleva el precio a la cantidad normal", function(){
        Assert.strictEqual(normalizar('Normal', 500, 1000), 240);
        Assert.strictEqual(normalizar('Normal', '500', 1000), 240);
    });
    it("Normal: sin cantidad, con cero o con texto no se puede normalizar", function(){
        Assert.strictEqual(normalizar('Normal', null, 1000), null);
        Assert.strictEqual(normalizar('Normal', 0, 1000), null);
        Assert.strictEqual(normalizar('Normal', 'x', 1000), null);
    });
    it("Bonificar: descuenta el porcentaje y sin valor no descuenta", function(){
        Assert.strictEqual(normalizar('Bonificar', 25), 90);
        Assert.strictEqual(normalizar('Bonificar', null), 120);
    });
    it("operadores + y *", function(){
        Assert.strictEqual(normalizar('+', 5), 125);
        Assert.strictEqual(normalizar('*', 2), 240);
    });
    it("divisores fijos", function(){
        Assert.strictEqual(normalizar('2/,*', 4), 240);
        Assert.strictEqual(normalizar('6/,*', 12), 240);
        Assert.strictEqual(normalizar('12/,*', 24), 240);
        Assert.strictEqual(normalizar('100/,*', 50), 60);
    });
    it("1# apila una unidad y # no hace nada", function(){
        Assert.strictEqual(normalizar('1#,+,*', 3), 480);
        Assert.strictEqual(normalizar('#,*', 3), 360);
    });
    it("encadena varios atributos", function(){
        var e = estructura([
            prodAtr(1, {normalizable:true, tiponormalizacion:'Normal', valornormal:1000}),
            prodAtr(2, {normalizable:true, tiponormalizacion:'Bonificar'})
        ]);
        Assert.strictEqual(normalizarPrecio(relPre({precio:120, atributos:[relAtr(1, 500), relAtr(2, 50)]}), e), 120);
    });
    it("rechaza un operador desconocido y un acumulador sin consumir", function(){
        Assert.throws(()=>normalizar('??', 1), /Operador no considerado/);
        Assert.throws(()=>normalizar('#', 1), /Queda informacion/);
    });
    it("Moneda: convierte a pesos", function(){
        Assert.strictEqual(normalizar('Moneda', 'USD', 1, 2), 2000);
    });
    it("Moneda: COMPORTAMIENTO A REVISAR, pisa el atributo y no se puede volver a normalizar", function(){
        var e = estructura([prodAtr(1, {normalizable:true, tiponormalizacion:'Moneda', valornormal:1})]);
        var precio = relPre({precio:2, atributos:[relAtr(1, 'USD')]});
        normalizarPrecio(precio, e);
        Assert.strictEqual(precio.atributos[0].valor, '1000');
        Assert.throws(()=>normalizarPrecio(precio, e), TypeError);
    });
});

describe("DM: control de atributos y precios", function(){
    function atributo(cambios:Partial<ProdAtr>, valor:string|number|null, tipoprecio:string|null = 'P'){
        return controlarAtributo(relAtr(1, valor), relPre({tipoprecio}), estructura([prodAtr(1, cambios)]));
    }
    it("sin restricciones no advierte", function(){
        Assert.deepStrictEqual(atributo({}, 'x'), {tieneAdv:false, color:undefined});
    });
    it("advierte fuera de rango", function(){
        Assert.strictEqual(atributo({rangodesde:10, rangohasta:20}, 5).tieneAdv, true);
        Assert.strictEqual(atributo({rangodesde:10, rangohasta:20}, 25).tieneAdv, true);
        Assert.strictEqual(atributo({rangodesde:10, rangohasta:20}, 15).tieneAdv, false);
        Assert.strictEqual(atributo({rangodesde:10, rangohasta:20}, null).tieneAdv, false);
    });
    it("acepta el valor normal fuera de rango si no muestra cantidad", function(){
        Assert.strictEqual(atributo({rangodesde:10, rangohasta:20, valornormal:5}, 5).tieneAdv, false);
    });
    it("valida contra la lista de opciones", function(){
        var opciones = {validaropciones:true, lista_prodatrval:['rojo']};
        Assert.strictEqual(atributo(opciones, 'rojo').tieneAdv, false);
        Assert.strictEqual(atributo(opciones, 'verde').tieneAdv, true);
        Assert.strictEqual(atributo(opciones, null).tieneAdv, true);
    });
    it("advierte un normalizable sin valor", function(){
        Assert.strictEqual(atributo({normalizable:true, valornormal:1}, null).tieneAdv, true);
    });
    it("con tipo de precio negativo no controla atributos", function(){
        Assert.strictEqual(atributo({rangodesde:10}, 5, 'S').tieneAdv, false);
    });
    var e = estructura();
    it("es error un tipo de precio positivo sin precio, salvo en la observación actual", function(){
        Assert.deepStrictEqual(controlarPrecio(relPre({tipoprecio:'P'}), e), {tieneAdv:true, color:COLOR_ERRORES, tieneErr:true});
        Assert.strictEqual(controlarPrecio(relPre({tipoprecio:'P'}), e, true).tieneErr, false);
    });
    it("advierte un precio normalizado a menos de la mitad o más del doble", function(){
        function conPrecio(precionormalizado:number, cambios:Partial<RelPre>){
            return controlarPrecio(relPre({tipoprecio:'P', precio:1, precionormalizado, ...cambios}), e).tieneAdv;
        }
        [{precionormalizado_1:100}, {promobs_1:100}].forEach(referencia=>{
            Assert.strictEqual(conPrecio(49, referencia), true);
            Assert.strictEqual(conPrecio(201, referencia), true);
            Assert.strictEqual(conPrecio(50, referencia), false);
            Assert.strictEqual(conPrecio(200, referencia), false);
            Assert.strictEqual(conPrecio(201, {...referencia, comentariosrelpre:'subió'}), false);
        });
    });
    it("el precio hereda las advertencias de sus atributos", function(){
        var conAtributo = estructura([prodAtr(1, {rangodesde:10})]);
        Assert.strictEqual(controlarPrecio(relPre({tipoprecio:'P', precio:1, atributos:[relAtr(1, 5)]}), conAtributo).tieneAdv, true);
    });
    it("errores, advertencias y pendientes sólo cuentan con razón positiva", function(){
        Assert.ok(precioTieneError(relPre({err:true}), relVis(1), e));
        Assert.ok(!precioTieneError(relPre({err:true}), relVis(2), e));
        Assert.ok(precioTieneAdvertencia(relPre({adv:true}), relVis(1), e));
        Assert.ok(!precioTieneAdvertencia(relPre({adv:true}), relVis(2), e));
        Assert.ok(precioEstaPendiente(relPre(), relVis(1), e));
        Assert.ok(precioEstaPendiente(relPre({tipoprecio:'P'}), relVis(1), e));
        Assert.ok(!precioEstaPendiente(relPre({tipoprecio:'S'}), relVis(1), e));
        Assert.ok(!precioEstaPendiente(relPre({tipoprecio:'P', precio:3}), relVis(1), e));
        Assert.ok(!precioEstaPendiente(relPre(), relVis(2), e));
    });
});

describe("DM: búsqueda y filtros", function(){
    var e = estructura();
    it("busca por nombre sin distinguir acentos ni mayúsculas", function(){
        Assert.ok(criterio(relPre(), relVis(1), e, 'AZUCAR COMUN', 'todos'));
        Assert.ok(!criterio(relPre(), relVis(1), e, 'harina', 'todos'));
    });
    it("filtra pendientes y advertencias", function(){
        Assert.ok(criterio(relPre(), relVis(1), e, '', 'pendientes'));
        Assert.ok(!criterio(relPre(), relVis(1), e, '', 'advertencias'));
        Assert.ok(criterio(relPre({adv:true}), relVis(1), e, '', 'advertencias'));
    });
    it("separa las observaciones del formulario actual de las de otros formularios", function(){
        var observaciones = [relPre(), relPre({formulario:11}), relPre({formulario:12})];
        var formularios = {10:relVis(1), 11:relVis(1, 11), 12:relVis(2, 12)};
        Assert.deepStrictEqual(getObservacionesFiltradas(formularios, observaciones, formularios[10], e, false, '', 'todos'),
            {observacionesFiltradasIdx:[{iRelPre:0}], observacionesFiltradasEnOtrosIdx:[{iRelPre:1}]});
        Assert.deepStrictEqual(getObservacionesFiltradas(formularios, observaciones, formularios[10], e, true, '', 'todos'),
            {observacionesFiltradasIdx:[{iRelPre:0}, {iRelPre:1}], observacionesFiltradasEnOtrosIdx:[]});
    });
    it("simplifica texto", function(){
        Assert.strictEqual(simplificateText('Ñandú  café'), 'Ñandu cafe');
        Assert.strictEqual(parseString('Café', 'uppercase', true), 'CAFE');
        Assert.strictEqual(parseString('Café', 'lowercase', false), 'café');
        Assert.strictEqual(parseString('Café', undefined, false), 'Café');
    });
    it("filtra nulos", function(){
        Assert.deepStrictEqual([1, null, 0].filter(filterNotNull), [1, 0]);
    });
});
