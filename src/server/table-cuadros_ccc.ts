"use strict";

import { TableDefinition } from "backend-plus";

export const cuadros_ccc = ():TableDefinition =>{
    return {
        name:'cuadros_ccc',
        schema:'ccc',
        title:'textos de los cuadros',
        editable:false,
        fields:[
            {name:'cuadro'            , typeName:'text', dataLength:11       , nullable:false },
            {name:'descripcion'       , typeName:'text', dataLength:200       , isName:true },
            {name:'funcion'           , typeName:'text', dataLength:30       },
            {name:'parametro1'        , typeName:'text', dataLength:100       },
            {name:'periodo'           , typeName:'text', dataLength:20       },
            {name:'nivel'             , typeName:'integer'    },
            {name:'grupo'             , typeName:'text', dataLength:9       },
            {name:'agrupacion'        , typeName:'text', dataLength:9       },
            {name:'encabezado'        , typeName:'text', dataLength:500       },
            {name:'pie'               , typeName:'text', dataLength:300       },
            {name:'ponercodigos'      , typeName:'boolean'    },
            {name:'agrupacion2'       , typeName:'text', dataLength:9       },
            {name:'hogares'           , typeName:'integer'    },
            {name:'tipo_hogar'        , typeName:'text', dataLength:100       },
            {name:'pie1'              , typeName:'text'       },
            {name:'cantdecimales'     , typeName:'integer'    },
            {name:'desde'             , typeName:'text', dataLength:11       },
            {name:'orden'             , typeName:'text', dataLength:11       },
            {name:'encabezado2'       , typeName:'text', dataLength:500       },
            {name:'activo'            , typeName:'text'        , nullable:false, defaultValue: 'S' },
            {name:'empalmedesde'      , typeName:'boolean'    },
            {name:'empalmehasta'      , typeName:'boolean'    },

        ],
        primaryKey:['cuadro'],
        foreignKeys:[
            {references:'cuadros_funciones_ccc', fields:['funcion']},
        ],
        constraints: [
            { constraintType: 'check', consName: 'texto invalido en descripcion de tabla cuadros_ccc', expr: `comun.cadena_valida(descripcion::text, 'amplio'::text)` },
            { constraintType: 'check', consName: 'texto invalido en parametro1 de tabla cuadros_ccc', expr: `comun.cadena_valida(parametro1::text, 'amplio'::text)` },
            { constraintType: 'check', consName: 'texto invalido en pie de tabla cuadros_ccc', expr: `comun.cadena_valida(pie::text, 'amplio'::text)` }
        ],
    };
}