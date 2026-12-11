"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='admin';
    return context.be.tableDefAdapt({
        name:'hogares',
        editable:puedeEditar,
        fields:[
            {name:'hogar'                   , typeName:'text', dataLength:9    , nullable:false},
            {name:'nombrehogar'             , typeName:'text', dataLength:300    , nullable:false, isName:true   },
        ],
        primaryKey:['hogar']
    },context);
}