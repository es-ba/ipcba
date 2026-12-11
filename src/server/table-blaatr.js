"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='admin';
    return context.be.tableDefAdapt({
        name:'blaatr',
        editable:puedeEditar,
        fields:[
            {name:'periodo'                     , typeName:'text', dataLength:11    , nullable:false},
            {name:'informante'                  , typeName:'integer' , nullable:false},
            {name:'visita'                      , typeName:'integer', defaultDbValue:"1" , nullable:false , default:1},
            {name:'producto'                    , typeName:'text', dataLength:8    , nullable:false},
            {name:'observacion'                 , typeName:'integer' , nullable:false},
            {name:'atributo'                    , typeName:'integer' , nullable:false},
            {name:'valor'                       , typeName:'text', dataLength:250      },
            {name:'validar_con_valvalatr'       , typeName:'boolean'   },
        ],
        primaryKey:['periodo','producto','observacion','informante', 'visita','atributo'],
        foreignKeys:[
            {references:'atributos', fields:[
                {source:'atributo'         , target:'atributo'     },
            ]},
            {references:'informantes', fields:[
                {source:'informante'         , target:'informante'     },
            ]},
            {references:'periodos', fields:[
                {source:'periodo'         , target:'periodo'     },
            ]},
            {references:'productos', fields:[
                {source:'producto'         , target:'producto'   },
            ], onUpdate:'cascade' },
            {references:'relpre', fields:[
                {source:'periodo'         , target:'periodo'     },
                {source:'producto'        , target:'producto'    },
                {source:'observacion'     , target:'observacion' },
                {source:'informante'      , target:'informante'  },
                {source:'visita'          , target:'visita'      },
            ]},
            {references:'valvalatr', fields:['producto','atributo', 'valor', {source:'validar_con_valvalatr', target:'validar'}]}
        ]
    }, context);
}