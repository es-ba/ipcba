"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='admin';
    return context.be.tableDefAdapt({
        name:'calgru',
        editable:puedeEditar,
        fields:[
            {name:'periodo'              , typeName:'text', dataLength:11    , nullable:false},
            {name:'calculo'              , typeName:'integer' , nullable:false},
            {name:'agrupacion'           , typeName:'text', dataLength:9    , nullable:false},
            {name:'grupo'                , typeName:'text', dataLength:9    , nullable:false},
            {name:'variacion'            , typeName:'double'                  },
            {name:'impgru'               , typeName:'text', dataLength:10                    },
            {name:'valorprel'            , typeName:'double'                  },
            {name:'valorgru'             , typeName:'double'                  },
            {name:'grupopadre'           , typeName:'text', dataLength:9                    },
            {name:'nivel'                , typeName:'integer'                 },
            {name:'esproducto'           , typeName:'text'                    },
            {name:'ponderador'           , typeName:'double'                  },
            {name:'indice'               , typeName:'double'                  },
            {name:'indiceprel'           , typeName:'double'                  },
            {name:'incidencia'           , typeName:'double'                  },
            {name:'indiceredondeado'     , typeName:'double'                  },
            {name:'incidenciaredondeada' , typeName:'double'                  },
            {name:'ponderadorimplicito'  , typeName:'double'                  },            
            
        ],
        primaryKey:['periodo','calculo','agrupacion','grupo'],
        foreignKeys:[
            //{references:'calculos_def', fields:[
            //    {source:'calculo'  , target:'calculo'     },
            //]},
            {references:'periodos', fields:[
                {source:'periodo'         , target:'periodo'     },
            ]},
            {references:'calculos', fields:[
                {source:'periodo'  , target:'periodo'     },
                {source:'calculo'  , target:'calculo'     },
            ]},            
        ]
    },context);
}