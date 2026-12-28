"use strict"

import { TableDefinition } from "backend-plus";

export function users():TableDefinition{
    return {
        editable: false,
        name: 'users',
        fields: [
            {name: 'username', typeName: 'text', nullable: false },
            {name: 'md5pass', typeName:'text'},
            {name: 'active_until', typeName: 'date'},
            {name: 'locked_since', typeName: 'date'},
            {name: 'rol', typeName:'text'},
        ],
        primaryKey: ['username'],
    }
}