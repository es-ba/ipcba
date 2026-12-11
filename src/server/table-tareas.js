"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='programador'||context.user.usu_rol ==='analista'||context.user.usu_rol ==='coordinador'||context.user.usu_rol ==='migracion';
    return context.be.tableDefAdapt({
        name:'tareas',
        title:'Tareas',
        editable:puedeEditar,
        allow:{
            insert:puedeEditar,
            delete:false,
            update:puedeEditar,
        },
        fields:[
            {name:'tarea'                  , typeName:'integer' , nullable:false, allow:{update:puedeEditar}},
            {name:'encuestador'            , typeName:'text', dataLength:10                    , allow:{update:puedeEditar}},
            {name:'activa'                 , typeName:'text', default:'S', defaultValue:'S', allow:{update:puedeEditar}},
            {name:'periodobaja'            , typeName:'text', dataLength:11                    , allow:{update:puedeEditar}},
            {name:'operativo'              , typeName:'text', dataLength:1                    , allow:{update:puedeEditar}},
            {name:'recepcionista'          , typeName:'text', dataLength:10                    , allow:{update:puedeEditar}},
        ],
        primaryKey:['tarea'],
        foreignKeys:[
            {references:'personal', fields:[
                {source:'encuestador'  , target:'persona'     },
            ]},
        ]
    },context);
}