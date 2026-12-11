"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='programador' || context.user.usu_rol ==='coordinador' || context.user.usu_rol ==='analista' || context.user.usu_rol ==='jefe_campo';
    var puedeEditarMigracion = context.user.usu_rol ==='programador' || context.user.usu_rol ==='migracion';
    return context.be.tableDefAdapt({
        name:'prodatr',
        //title:'Prodatr',
        editable:puedeEditar||puedeEditarMigracion,
        allow:{
            insert:puedeEditarMigracion,
            delete:puedeEditarMigracion,
            update:puedeEditar||puedeEditarMigracion,
        },
        policy:'web',
        fields:[
            {name:'producto'                  , typeName:'text', dataLength:8    , nullable:false               , allow:{update:puedeEditarMigracion}},
            {name:'atributo'                  , typeName:'integer' , nullable:false               , allow:{update:puedeEditarMigracion}},
            {name:'valornormal'               , typeName:'double'                                , allow:{update:puedeEditarMigracion}},
            {name:'orden'                     , typeName:'integer' , nullable:false               , allow:{update:puedeEditar||puedeEditarMigracion}},
            {name:'normalizable'              , typeName:'text', dataLength:1    , default:'N', defaultValue:'N', allow:{update:puedeEditarMigracion}},
            {name:'tiponormalizacion'         , typeName:'text', dataLength:12                                   , allow:{update:puedeEditarMigracion}},
            {name:'alterable'                 , typeName:'text', dataLength:1    , default:'N', defaultValue:'N', allow:{update:puedeEditarMigracion}},
            {name:'prioridad'                 , typeName:'integer'                                , allow:{update:puedeEditarMigracion}},
            {name:'operacion'                 , typeName:'text', dataLength:250                                   , allow:{update:puedeEditarMigracion}},
            {name:'rangodesde'                , typeName:'double'                                , allow:{update:puedeEditar||puedeEditarMigracion}},
            {name:'rangohasta'                , typeName:'double'                                , allow:{update:puedeEditar||puedeEditarMigracion}},
            {name:'orden_calculo_especial'    , typeName:'integer'                                , allow:{update:puedeEditarMigracion}},
            {name:'tipo_promedio'             , typeName:'text', dataLength:20                                   , allow:{update:puedeEditarMigracion}},
            {name:'esprincipal'               , typeName:'text', dataLength:1    , default:'N', defaultValue:'N', allow:{update:puedeEditarMigracion}},
            {name:'tipodato'                  , typeName:'text'                                   , allow:{update:false}, inTable:false},
            {name:'abratributo'               , typeName:'text'                                   , allow:{update:false}, inTable:false},
            {name:'escantidad'                , typeName:'text'                                   , allow:{update:false}, inTable:false},
            {name:'unidaddemedida'            , typeName:'text'                                   , allow:{update:false}, inTable:false},
            {name:'es_vigencia'               , typeName:'boolean'                                , allow:{update:false}, inTable:false},
            {name:'valorinicial'              , typeName:'text'                                   , allow:{update:false}, inTable:false},
            {name:'visiblenombreatributo'     , typeName:'text'                                   , allow:{update:false}},
            {name:'otraunidaddemedida'        , typeName:'text', dataLength:25                                   , allow:{update:false}},
            {name:'opciones'                  , typeName:'text', dataLength:1, defaultDbValue:"'N'::character varying", dbNullable:false                                   , allow:{update:false}},
            {name:'validaropciones'           , typeName:'boolean', default:false, defaultValue:false, allow:{update:puedeEditar||puedeEditarMigracion}},
            {name:'visible'                   , typeName:'text'    , default:'S', defaultValue:'S', allow:{update:puedeEditarMigracion}},
        ],
        primaryKey:['producto','atributo'],
        foreignKeys:[
            {references:'atributos', fields:['atributo']},
            {references:'productos', fields:['producto']},
        ],
        sql:{
            from:`(select p.producto, p.atributo, p.valornormal, p.orden, p.normalizable, p.tiponormalizacion, 
                   p.alterable, p.prioridad, p.operacion, p.rangodesde, p.rangohasta, p.orden_calculo_especial, p.tipo_promedio, p.esprincipal,
                   a.tipodato, a.abratributo, a.escantidad, a.unidaddemedida, a.es_vigencia, a.valorinicial, p.opciones, p.validaropciones, 
                   p.visiblenombreatributo, p.otraunidaddemedida, p.visible 
                   from prodatr p left join atributos a on p.atributo = a.atributo
                )`,
            isTable:true,
        }       
    },context);
}