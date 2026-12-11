"use strict"

import { TableDefinition } from "backend-plus";

export function grupos_b1112():TableDefinition{
    return {
        editable: false,
        name: 'grupos_b1112',
        fields: [
            {name:'agrupacion', typeName:'text', dataLength:9, nullable: false},
            {name:'grupo', typeName:'text', dataLength:9, nullable: false},
            {name:'nombregrupo', typeName:'text', dataLength:250},
            {name:'grupopadre', typeName:'text', dataLength:9},
            {name:'ponderador', typeName:'double'},
            {name:'nivel', typeName:'integer'},
            {name:'esproducto', typeName:'text', dataLength:1},
            {name:'modi_usu', typeName:'text', dataLength:30},
            {name:'modi_fec', typeName:'timestamp'},
            {name:'modi_ope', typeName:'text', dataLength:1},
            {name:'nombrecanasta', typeName:'text', dataLength:250},
            {name:'agrupacionorigen', typeName:'text', dataLength:9},
            {name:'detallarcanasta', typeName:'text', dataLength:1},
            {name:'explicaciongrupo', typeName:'text'},
            {name:'responsable', typeName:'text', dataLength:30},
            {name:'cluster', typeName:'integer'},
        ],
        primaryKey: ['agrupacion','grupo'],
    }
}
