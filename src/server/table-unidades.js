"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='programador'||context.user.usu_rol ==='migracion';
    return context.be.tableDefAdapt({
        name:'unidades',
        title:'Unidades',
        editable:puedeEditar,
        allow:{
            insert:puedeEditar,
            delete:puedeEditar,
            update:puedeEditar,
        },
        fields:[
            {name:'unidad'                 , typeName:'text', dataLength:25 , nullable:false, allow:{update:puedeEditar}},
            {name:'magnitud'               , typeName:'text', dataLength:12 , nullable:false, allow:{update:puedeEditar}},
            {name:'factor'                 , typeName:'double'              , allow:{update:puedeEditar}},
            {name:'morfologia'             , typeName:'text', dataLength:20                 , allow:{update:puedeEditar}},
            {name:'abreviaturaestandar'    , typeName:'text', dataLength:20                 , allow:{update:puedeEditar}},
        ],
        primaryKey:['unidad'],
        foreignKeys:[
            {references:'magnitudes', fields:[
                {source:'magnitud'  , target:'magnitud'     },
            ]},
        ]
    },context);
}