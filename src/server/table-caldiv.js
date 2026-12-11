"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='admin';
    return context.be.tableDefAdapt({
        name:'caldiv',
        editable:puedeEditar,
        fields:[
            {name:'periodo'                      , typeName:'text', dataLength:11    , nullable:false},
            {name:'calculo'                      , typeName:'integer' , nullable:false},
            {name:'producto'                     , typeName:'text', dataLength:8    , nullable:false},
            {name:'division'                     , typeName:'text', dataLength:1000    , nullable:false},
            {name:'prompriimpact'                , typeName:'double'                 },
            {name:'prompriimpant'                , typeName:'double'                 },
            {name:'cantpriimp'                   , typeName:'integer'                 },
            {name:'promprel'                     , typeName:'double'                 },
            {name:'promdiv'                      , typeName:'double'                 },
            {name:'impdiv'                       , typeName:'text', dataLength:10                    },
            {name:'cantincluidos'                , typeName:'integer'                 },
            {name:'cantrealesincluidos'          , typeName:'integer'                 },
            {name:'cantrealesexcluidos'          , typeName:'integer'                 },
            {name:'promvar'                      , typeName:'double'                 },
            {name:'cantaltas'                    , typeName:'integer'                 },
            {name:'promaltas'                    , typeName:'double'                 },
            {name:'cantbajas'                    , typeName:'integer'                 },
            {name:'prombajas'                    , typeName:'double'                 },
            {name:'cantimputados'                , typeName:'integer'                 },
            {name:'ponderadordiv'                , typeName:'double'                 },
            {name:'umbralpriimp'                 , typeName:'integer'                 },
            {name:'umbraldescarte'               , typeName:'integer'                 },
            {name:'umbralbajaauto'               , typeName:'integer'                 },
            {name:'cantidadconprecio'            , typeName:'integer'                 },
            {name:'profundidad'                  , typeName:'integer'                 },
            {name:'divisionpadre'                , typeName:'text', dataLength:500                    },
            {name:'tipo_promedio'                , typeName:'text', dataLength:20                    },
            {name:'raiz'                         , typeName:'boolean'                 },
            {name:'cantexcluidos'                , typeName:'integer'                 },
            {name:'promexcluidos'                , typeName:'double'                 },
            {name:'promimputados'                , typeName:'double'                 },
            {name:'promrealesincluidos'          , typeName:'double'                 },
            {name:'promrealesexcluidos'          , typeName:'double'                 },
            {name:'promedioredondeado'           , typeName:'double'                 },
            {name:'cantrealesdescartados'        , typeName:'integer'                 },
            {name:'cantpreciostotales'           , typeName:'integer'                 },
            {name:'cantpreciosingresados'        , typeName:'integer'                 },
            {name:'cantconprecioparacalestac'    , typeName:'integer'                 },
            {name:'promsinimpext'                , typeName:'double'                 },
            {name:'promrealessincambio'          , typeName:'double'                 },
            {name:'promrealessincambioant'       , typeName:'double'                 },
            {name:'promsinaltasbajas'            , typeName:'double'                 },
            {name:'promsinaltasbajasant'         , typeName:'double'                 },
            {name:'promimputadosinactivos'       , typeName:'double'                 },
            {name:'cantimputadosinactivos'       , typeName:'integer'                 },
        ],
        primaryKey:['periodo','calculo','producto','division'],
        foreignKeys:[
             //{references:'calculos_def', fields:[
             //    {source:'calculo'  , target:'calculo'     },
             //]},
            {references:'periodos', fields:[
                {source:'periodo'         , target:'periodo'     },
            ]},
            {references:'productos', fields:[
                {source:'producto'         , target:'producto', onUpdate: 'cascade'},
            ]},
            {references:'calculos', fields:[
                {source:'periodo'  , target:'periodo'     },
                {source:'calculo'  , target:'calculo'     },
            ]},            
        ]
    },context);
}