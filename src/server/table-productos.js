"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='programador' || context.user.usu_rol ==='coordinador'|| context.user.usu_rol ==='analista';
    var puedeEditarMigracion = context.user.usu_rol ==='programador' || context.user.usu_rol ==='migracion';
    return context.be.tableDefAdapt({
        name:'productos',
        allow:{
            insert:puedeEditarMigracion,
            delete:puedeEditarMigracion,
            update:puedeEditar||puedeEditarMigracion,
        },        
        fields:[
            {name:'producto'                    , typeName:'text', dataLength:8 , nullable:false                                         },
            {name:'nombreproducto'              , typeName:'text', dataLength:250 , isName:true                      , allow:{update:puedeEditarMigracion} },
            {name:'formula'                     , typeName:'text', dataLength:20 , nullable:false, default:'General',defaultValue:'General', allow:{select:puedeEditarMigracion}},
            {name:'estacional'                  , typeName:'text', dataLength:1 , nullable:false, default:'N',defaultValue:'N'      , allow:{select:puedeEditarMigracion}},
            {name:'imputacon'                   , typeName:'text', dataLength:8                                    , allow:{update:puedeEditar||puedeEditarMigracion} },
            {name:'cantperaltaauto'             , typeName:'integer'                                 , allow:{update:puedeEditar||puedeEditarMigracion} },
            {name:'cantperbajaauto'             , typeName:'integer'                                 , allow:{update:puedeEditar||puedeEditarMigracion} },
            {name:'unidadmedidaporunidcons'     , typeName:'text', dataLength:20                                    , allow:{update:puedeEditarMigracion}},
            {name:'esexternohabitual'           , typeName:'text'                                    , allow:{update:puedeEditarMigracion}},
            {name:'tipocalculo'                 , typeName:'text', dataLength:1 , nullable:false, default:'D', defaultValue:'D'      , allow:{select:puedeEditarMigracion}},
            {name:'cantobs'                     , typeName:'integer'                                 , allow:{update:puedeEditarMigracion}},
            {name:'unidadmedidaabreviada'       , typeName:'text', dataLength:50                                    , allow:{update:puedeEditar||puedeEditarMigracion} },
            {name:'codigo_ccba'                 , typeName:'text', dataLength:8                                    , allow:{select:puedeEditarMigracion}},
            {name:'porc_adv_inf'                , typeName:'double'                                 , allow:{update:puedeEditar||puedeEditarMigracion} },
            {name:'porc_adv_sup'                , typeName:'double'                                 , allow:{update:puedeEditar||puedeEditarMigracion} },
            {name:'tipoexterno'                 , typeName:'text', dataLength:1                                    , allow:{update:puedeEditar||puedeEditarMigracion} },
            {name:'nombreparaformulario'        , typeName:'text', dataLength:250                                    , allow:{select:puedeEditar||puedeEditarMigracion}},
            {name:'serepregunta'                , typeName:'boolean', defaultDbValue:"false"                                 , allow:{update:puedeEditar||puedeEditarMigracion}},
            {name:'nombreparapublicar'          , typeName:'text'                                    , allow:{update:puedeEditarMigracion}},
            {name:'calculo_desvios'             , typeName:'text', dataLength:1, default:'N', defaultValue:'N'     , allow:{update:puedeEditarMigracion}},
            {name:'compatible'                  , typeName:'boolean'                                 , allow:{update:false}, inTable:false},
            {name:'excluir_control_precios_maxmin'  , typeName:'boolean', defaultDbValue:"false"                             , allow:{update:puedeEditar||puedeEditarMigracion}},
            {name:'controlar_precios_sin_normalizar', typeName:'boolean', defaultDbValue:"false"                             , allow:{update:puedeEditar||puedeEditarMigracion}},
            {name:'prioritario'                 , typeName:'integer'                                 , allow:{update:puedeEditar||puedeEditarMigracion}},
            {name:'cluster'                     , typeName:'integer' , isName:true                   , allow:{update:puedeEditarMigracion} },
            {name:'divisionhibrido'             , typeName:'text', dataLength:1                                    , allow:{update:puedeEditar||puedeEditarMigracion, select:context.be.config.server.esAppParaCambioDeBase}},
        ],
        primaryKey:['producto'],
        foreignKeys:[
            {references:'unidades', fields:[
                {source:'unidadmedidaporunidcons'    , target:'unidad'   },
            ]},
        ],
        detailTables:[
            {table:'especificaciones', abr:'ESP', label:'especificaciones', fields:['producto']},
            {table:'prodatr', abr:'ATR', label:'atributos', fields:['producto']},
            {table:'proddiv', abr:'DIV', label:'Divisiones', fields:['producto']},
            {table:'forprod', abr:'FOR', label:'Formularios', fields:['producto']},
            {table:'prodcontrolrangos', abr:'CTRL', label:'Contol Rangos', fields:['producto']},
        ],
        filterColumns:[
            {column:'cluster', operator:'!=',value:context.be.internalData.filterExcluirCluster}
        ],
        sql:{
            from:`(select p.*, 
                CASE WHEN unidadmedidaabreviada is not null then cvp.validar_unidadmedidaabreviada(producto) else null end as compatible
                   FROM productos p
                )`,
            isTable:true,
        }
    },context);
}