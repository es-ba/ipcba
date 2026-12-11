"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='admin';
    return context.be.tableDefAdapt({
        name:'calprod',
        editable:puedeEditar,
        fields:[
            {name:'periodo'                      , typeName:'text', dataLength:11    , nullable:false},
            {name:'calculo'                      , typeName:'integer' , nullable:false},
            {name:'producto'                     , typeName:'text', dataLength:8    , nullable:false},
            {name:'promprod'                     , typeName:'double'                  },
            {name:'impprod'                      , typeName:'text', dataLength:10                    },
            {name:'valorprod'                    , typeName:'double'                  },
            {name:'cantincluidos'                , typeName:'integer'                 },
            {name:'promprel'                     , typeName:'double'                  },
            {name:'valorprel'                    , typeName:'double'                  },
            {name:'cantaltas'                    , typeName:'integer'                 },
            {name:'promaltas'                    , typeName:'double'                  },
            {name:'cantbajas'                    , typeName:'integer'                 },
            {name:'prombajas'                    , typeName:'double'                  },
            {name:'cantperaltaauto'              , typeName:'integer'                 },
            {name:'cantperbajaauto'              , typeName:'integer'                 },
            {name:'esexternohabitual'            , typeName:'text'                    },
            {name:'imputacon'                    , typeName:'text', dataLength:9, dbNullable:false                    },
            {name:'cantporunidcons'              , typeName:'double'                  },
            {name:'unidadmedidaporunidcons'      , typeName:'text', dataLength:20                    },
            {name:'pesovolumenporunidad'         , typeName:'double'                  },
            //{name:'cantidad'                     , typeName:'decimal'                  },
            {name:'unidaddemedida'               , typeName:'text', dataLength:20                    },
            {name:'indice'                       , typeName:'double'                  },
            {name:'indiceprel'                   , typeName:'double'                  },
        ],
        primaryKey:['periodo','calculo','producto'],
        foreignKeys:[
            {references:'calculos_def', fields:[
                {source:'calculo'  , target:'calculo'     },
            ]},
            {references:'periodos', fields:[
                {source:'periodo'         , target:'periodo'     },
            ]},
            {references:'productos', fields:[
                {source:'producto'         , target:'producto'     },
            ], onUpdate:'cascade'},
            {references:'calculos', fields:[
                {source:'periodo'  , target:'periodo'     },
                {source:'calculo'  , target:'calculo'     },
            ]},            
        ]
    },context);
}