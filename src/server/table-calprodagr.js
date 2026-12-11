"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='admin';
    return context.be.tableDefAdapt({
        name:'calprodagr',
        editable:puedeEditar,
        fields:[
            {name:'periodo'                      , typeName:'text', dataLength:11    , nullable:false},
            {name:'calculo'                      , typeName:'integer' , nullable:false},
            {name:'producto'                     , typeName:'text', dataLength:8    , nullable:false},
            {name:'agrupacion'                   , typeName:'text', dataLength:9    , nullable:false},
            {name:'cantporunidcons'              , typeName:'double'                  },
            {name:'valorprod'                    , typeName:'double'                  },
            {name:'unidadmedidaporunidcons'      , typeName:'text', dataLength:20                    },
            //{name:'cantidad'                     , typeName:'decimal'                  },
            {name:'unidaddemedida'               , typeName:'text', dataLength:20                    },
            {name:'pesovolumenporunidad'         , typeName:'double'                  },
        ],
        primaryKey:['periodo','calculo','producto','agrupacion'],
        foreignKeys:[
            {references:'agrupaciones', fields:[
                {source:'agrupacion'  , target:'agrupacion'     },
            ]},
            {references:'calculos_def', fields:[
                {source:'calculo'  , target:'calculo'     },
            ]},
            {references:'periodos', fields:[
                {source:'periodo'         , target:'periodo'     },
            ]},
            {references:'productos', fields:[
                {source:'producto'         , target:'producto'     },
            ]},
            {references:'calculos', fields:[
                {source:'periodo'  , target:'periodo'     },
                {source:'calculo'  , target:'calculo'     },
            ]},            
        ]
    },context);
}