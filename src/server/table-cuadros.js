"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='programador' || context.user.usu_rol ==='coordinador' || context.user.usu_rol ==='analista';
    return context.be.tableDefAdapt({
        name:'cuadros',
        title:'textos de los cuadros',
        editable:puedeEditar,
        allow:{
            insert:false,
            delete:false,
            update:puedeEditar,
        },
        fields:[
            {name:'cuadro'            , typeName:'text', dataLength:10    , nullable:false, allow:{update:false}},
            {name:'descripcion'       , typeName:'text', dataLength:200    , isName:true, allow:{update:puedeEditar}},
            {name:'funcion'           , typeName:'text', dataLength:30    , allow:{update:false}      },
            {name:'parametro1'        , typeName:'text', dataLength:100    , allow:{update:false}      },
            {name:'periodo'           , typeName:'text', dataLength:20    , allow:{update:false}      },
            {name:'nivel'             , typeName:'integer' , allow:{update:false}      },
            {name:'grupo'             , typeName:'text', dataLength:9    , allow:{update:false}      },
            {name:'agrupacion'        , typeName:'text', dataLength:9    , allow:{update:false}      },
            {name:'encabezado'        , typeName:'text', dataLength:500    , allow:{update:puedeEditar}},
            {name:'pie'               , typeName:'text', dataLength:300    , allow:{update:puedeEditar}},
            {name:'ponercodigos'      , typeName:'boolean' , allow:{update:false}      },
            {name:'agrupacion2'       , typeName:'text', dataLength:9    , allow:{update:false}      },
            {name:'hogares'           , typeName:'integer' , allow:{update:false}      },
            {name:'pie1'              , typeName:'text'    , allow:{update:puedeEditar}},
            {name:'cantdecimales'     , typeName:'integer' , allow:{update:false}      },
            {name:'desde'             , typeName:'text', dataLength:11    , allow:{update:false}      },
            {name:'orden'             , typeName:'text', dataLength:11    , allow:{update:false}      },
            {name:'encabezado2'       , typeName:'text', dataLength:500    , allow:{update:false}      },
        ],
        primaryKey:['cuadro'],

    },context);
}