"use strict"

import { TableDefinition } from "backend-plus";

export function hogpargru():TableDefinition{
    return {
        editable: false,
        name: 'hogpargru',
        schema: 'ccc',
        fields: [
            {name: 'hogar', typeName: 'text', nullable: false },
            {name: 'parametro', typeName:'integer'},
            {name: 'agrupacion', typeName: 'text', nullable: false },
            {name: 'grupo', typeName: 'text', nullable: false },
            {name: 'cantidad', typeName:'integer'},
        ],
        primaryKey: ['hogar','parametro','agrupacion','grupo'],
        foreignKeys: [
          { references: 'parametros_ccc', fields: ['parametro'] },
          { references: 'grupos_ccc', fields: ['agrupacion','grupo'] },
        ],
    }
}