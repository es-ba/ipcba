"use strict"

import { TableDefinition } from "backend-plus";

export function calgru_b1112():TableDefinition{
    return {
        editable: false,
        name: 'calgru_b1112',
        fields: [
            {name:'periodo'              , typeName:'text'    , nullable:false},
            {name:'calculo'              , typeName:'integer' , nullable:false},
            {name:'agrupacion'           , typeName:'text'    , nullable:false},
            {name:'grupo'                , typeName:'text'    , nullable:false},
            {name:'variacion'            , typeName:'decimal'                 },
            {name:'impgru'               , typeName:'text'                    },
            {name:'valorprel'            , typeName:'decimal'                 },
            {name:'valorgru'             , typeName:'decimal'                 },
            {name:'grupopadre'           , typeName:'text'                    },
            {name:'nivel'                , typeName:'integer'                 },
            {name:'esproducto'           , typeName:'text'                    },
            {name:'ponderador'           , typeName:'decimal'                 },
            {name:'indice'               , typeName:'decimal'                 },
            {name:'indiceprel'           , typeName:'decimal'                 },
            {name:'incidencia'           , typeName:'decimal'                 },
            {name:'indiceredondeado'     , typeName:'decimal'                 },
            {name:'incidenciaredondeada' , typeName:'decimal'                 },
            {name:'ponderadorimplicito'  , typeName:'decimal'                 },
        ],
        primaryKey: ['periodo','calculo','agrupacion','grupo'],
    }
}