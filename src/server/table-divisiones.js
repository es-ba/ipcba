"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='migracion' || context.user.rol ==='admin';
    return context.be.tableDefAdapt({
        name:'divisiones',
        editable:puedeEditar,
        allow:{
            insert:puedeEditar,
            delete:puedeEditar,
            update:puedeEditar,
        },
        fields:[
            {name:'division'                    , typeName:'text', dataLength:1      , nullable:false, allow:{update:puedeEditar}},
            {name:'nombre_division'             , typeName:'text', dataLength:60      , isName:true   , allow:{update:puedeEditar}},
            {name:'incluye_supermercados'       , typeName:'boolean', dbNullable:false                   , allow:{update:puedeEditar}},
            {name:'incluye_tradicionales'       , typeName:'boolean', dbNullable:false                   , allow:{update:puedeEditar}},
            {name:'tipoinformante'              , typeName:'text', dataLength:1                      , allow:{update:puedeEditar}},
            {name:'sindividir'                  , typeName:'boolean'                   , allow:{update:puedeEditar}},
            {name:'otradivision'                , typeName:'text', dataLength:1                      , allow:{update:puedeEditar}},
        ],
        primaryKey:['division'],
        constraints:[
            {constraintType:'unique', fields:['sindividir']},
            {constraintType:'unique', consName:'hay una division por cada combinacion de tipos de informante in', fields:['incluye_supermercados','incluye_tradicionales']},
            {constraintType:'unique', consName:'redundancia para garantizar la exclusion de divisiones no compa', fields:['division','incluye_supermercados','incluye_tradicionales']}
        ]
    },context);
}