"use strict";

module.exports = function(context){
    var puedeEditar = context.user.usu_rol ==='admin';
    return context.be.tableDefAdapt({
        name:'parhog',
        //title:'Parhog',
        editable:puedeEditar,
        fields:[
            {name:'parametro'           , typeName:'text', dataLength:30 , nullable:false},
            {name:'nombreparametro'     , typeName:'text', dataLength:300 , nullable:false, isName:true},
        ],
        primaryKey:['parametro'],
    });
}