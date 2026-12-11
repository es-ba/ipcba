"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='programador'||context.user.usu_rol ==='migracion';
    return context.be.tableDefAdapt({
        name:'tipopre',
        title:'Tipopre',
        editable:puedeEditar,
        allow:{
            insert:puedeEditar,
            delete:false,
            update:puedeEditar,
        },
        fields:[
            {name:'tipoprecio'              , typeName:'text', dataLength:10 , nullable:false                                      , allow:{update:puedeEditar}},
            {name:'nombretipoprecio'        , typeName:'text', dataLength:100 , nullable:false                                      , allow:{update:puedeEditar}},
            {name:'espositivo'              , typeName:'text' , nullable:false, default:'N', defaultvalue:'N'       , allow:{update:puedeEditar}},
            {name:'visibleparaencuestador'  , typeName:'text' , nullable:false, default:'S', defaultvalue:'S'       , allow:{update:puedeEditar}},
            {name:'registrablanqueo'        , typeName:'boolean' , nullable:false, default:false, defaultValue:false, allow:{update:puedeEditar}},
            {name:'activo'                  , typeName:'text', dataLength:1, defaultDbValue:"'S'::character varying" , nullable:false, default:'S', defaultvalue:'S'       , allow:{update:puedeEditar}},
            {name:'puedecopiar'             , typeName:'text', dataLength:1 , default:'N', defaultValue:'N'                       , allow:{update:puedeEditar}},
            {name:'orden'                   , typeName:'integer'                                                    , allow:{update:puedeEditar}},
            {name:'puedecambiaratributos'   , typeName:'boolean' , default:false, defaultValue:false                , allow:{update:puedeEditar}},
            {name:'inconsistente'           , typeName:'boolean' , default:false, defaultValue:false                , allow:{update:puedeEditar}},
        ],
        lookupFields:['nombretipoprecio'],
        primaryKey:['tipoprecio']
    });
}