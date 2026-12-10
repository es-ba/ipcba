"use strict";

import * as Assert from "assert";
import { getSqlPlanificacion } from "../../server/planificacion";

var base = {usuario:'perez', url_plan:'http://localhost/ipcba'};

describe("planificación", function(){
    it("filtra por el usuario conectado", function(){
        Assert.ok(getSqlPlanificacion(base).includes("per.username = 'perez'"));
    });
    it("sin periodo ni encuestador no agrega esos filtros", function(){
        var sql = getSqlPlanificacion(base);
        Assert.ok(!sql.includes("and periodo = "));
        Assert.ok(!sql.includes("and encuestador = "));
    });
    it("filtra por periodo y encuestador", function(){
        var sql = getSqlPlanificacion({...base, periodo:'a2026m01', encuestador:'12'});
        Assert.ok(sql.includes("and periodo = 'a2026m01'"));
        Assert.ok(sql.includes("and encuestador = '12'"));
    });
    it("escapa las comillas de todos los parámetros", function(){
        var sql = getSqlPlanificacion({usuario:"o'a", url_plan:"u'b", periodo:"p'c", encuestador:"e'd"});
        ["'o''a'", "'u''b'", "'p''c'", "'e''d'"].forEach(literal=>Assert.ok(sql.includes(literal), literal));
    });
});
