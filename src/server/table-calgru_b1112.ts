"use strict"

import { TableDefinition } from "backend-plus";

export function calgru_b1112():TableDefinition{
    return {
        editable: false,
        name: 'calgru_b1112',
        fields: [
            {name:'periodo'              , typeName:'text'    , dataLength:11, nullable:false},
            {name:'calculo'              , typeName:'integer' , nullable:false},
            {name:'agrupacion'           , typeName:'text'    , dataLength:9, nullable:false},
            {name:'grupo'                , typeName:'text'    , dataLength:9, nullable:false},
            {name:'variacion'            , typeName:'double'                 },
            {name:'impgru'               , typeName:'text'    , dataLength:10},
            {name:'valorprel'            , typeName:'double'                 },
            {name:'valorgru'             , typeName:'double'                 },
            {name:'grupopadre'           , typeName:'text'    , dataLength:9 },
            {name:'nivel'                , typeName:'integer'                },
            {name:'esproducto'           , typeName:'text'                   },
            {name:'ponderador'           , typeName:'double'                 },
            {name:'indice'               , typeName:'double'                 },
            {name:'indiceprel'           , typeName:'double'                 },
            {name:'incidencia'           , typeName:'double'                 },
            {name:'indiceredondeado'     , typeName:'double'                 },
            {name:'incidenciaredondeada' , typeName:'double'                 },
            {name:'ponderadorimplicito'  , typeName:'double'                 },
        ],
        primaryKey: ['periodo','calculo','agrupacion','grupo'],
    }
}