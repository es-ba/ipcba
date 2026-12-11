"use strict";

import * as pg from "pg-promise-strict";

// Catálogos que el sistema necesita para que el escenario de los tests sea válido (claves foráneas y reglas de disparadores).
// Es configuración del sistema, no tiene datos de personas. Se inserta sólo lo que falta, así que sirve tanto para una base
// recién armada con el dump como para una que ya tenga estos catálogos.

type Valor = string | number | boolean | null;
type Catalogo = {tabla:string, columnas:string[], filas:Valor[][]};

const catalogos:Catalogo[] = [
    {
        tabla: 'tipoinf',
        columnas: ['tipoinformante', 'otrotipoinformante', 'nombretipoinformante'],
        filas: [
            ["H", null, "Híbrido"],
            ["S", "T", "Supermercado"],
            ["T", "S", "Tradicional"],
        ],
    },
    {
        tabla: 'muestras',
        columnas: ['muestra', 'descripcion', 'alta_inmediata_hasta_periodo'],
        filas: [
            [1, "Original del CCBA", null],
        ],
    },
    {
        tabla: 'tipopre',
        columnas: ['tipoprecio', 'nombretipoprecio', 'espositivo', 'visibleparaencuestador', 'registrablanqueo', 'activo', 'puedecopiar', 'orden', 'puedecambiaratributos', 'inconsistente'],
        filas: [
            ["A", "Marca de dato probablemente inválido desde recepción", "N", "N", true, "S", "N", 100, false, false],
            ["D", "Desaparición de mercado", "N", "S", false, "S", "S", 90, false, false],
            ["E", "Falta estacional", "N", "S", false, "S", "N", 60, false, false],
            ["F", "Fijado por el informante mediante un Programa específico", "S", "S", false, "S", "N", 140, true, false],
            ["H", "Hueco-hubo un descuido en el relevamiento", "N", "N", false, "S", "N", 80, false, false],
            ["I", "Imputación Manual", "S", "N", false, "S", "N", 130, true, false],
            ["L", "labor interrumpida", "N", "N", false, "S", "S", 150, true, true],
            ["M", "Marca de dato probablemente inválido desde análisis", "N", "N", true, "S", "N", 110, false, false],
            ["N", "No vende", "N", "S", false, "S", "S", 20, false, false],
            ["O", "Oferta", "S", "S", false, "S", "N", 40, true, false],
            ["P", "Precio normal", "S", "S", false, "S", "N", 10, true, false],
            ["R", "Regulados o acordados", "S", "S", false, "S", "N", 70, true, false],
            ["S", "Sin existencia", "N", "S", false, "S", "N", 30, false, false],
            ["V", "Producto en existencia sin precio informado", "N", "S", false, "S", "N", 50, false, false],
            ["Y", "Empalmes", "S", "N", false, "S", "N", 120, true, false],
        ],
    },
    {
        tabla: 'razones',
        columnas: ['razon', 'nombrerazon', 'espositivoinformante', 'espositivoformulario', 'escierredefinitivoinf', 'escierredefinitivofor', 'visibleparaencuestador', 'escierretemporalfor'],
        filas: [
            [0, "Enviado a dispositivo móvil", "S", "S", "N", "N", "N", "N"],
            [1, "Respuesta efectiva", "S", "S", "N", "N", "S", "N"],
            [2, "No existe local comercial", "N", "N", "S", "S", "N", "N"],
            [3, "Cerrado definitivo", "N", "N", "S", "S", "N", "N"],
            [4, "Rubro diferente al seleccionado", "N", "N", "S", "S", "N", "N"],
            [5, "Cerrado momentáneo", "N", "N", "N", "N", "S", "S"],
            [6, "Ausencia momentánea", "N", "N", "N", "N", "S", "S"],
            [7, "Rechazo", "N", "N", "S", "S", "N", "N"],
            [8, "Otro (especificar)", "N", "N", "N", "N", "S", "S"],
            [9, "Domicilio inexistente", "N", "N", "S", "S", "N", "N"],
            [10, "Informante inactivo por reemplazo", "N", "N", "S", "S", "N", "N"],
            [11, "Rubro inexistente", "S", "N", "N", "S", "N", "N"],
            [12, "Cierre temporal de sección/rubro", "S", "N", "N", "N", "S", "S"],
            [13, "Relevamiento omitido", "N", "N", "N", "N", "N", "N"],
            [14, "Error de listado", "N", "N", "S", "S", "N", "N"],
            [15, "Contacto alternativo no válido", "N", "N", "N", "N", "S", "S"],
            [16, "Rechazo (detectado y confirmado durante el relevamiento)", "N", "N", "N", "N", "S", "S"],
            [17, "Cierre definitivo (detectado y confirmado durante el relevamiento)", "N", "N", "N", "N", "S", "S"],
            [18, "Informante extendido", "N", "N", "N", "N", "S", "S"],
        ],
    },
    {
        tabla: 'tareas',
        columnas: ['tarea', 'encuestador', 'activa', 'periodobaja', 'operativo', 'recepcionista'],
        filas: [
            [1, null, "S", null, "C", null], // sin encuestador ni recepcionista: son claves a personas
        ],
    },
];

export async function asegurarCatalogo(client:pg.Client):Promise<void>{
    for(var catalogo of catalogos){
        var columnas = catalogo.columnas.map(c=>`"${c}"`).join(', ');
        for(var fila of catalogo.filas){
            await client.query(
                `INSERT INTO ${catalogo.tabla} (${columnas}) VALUES (${fila.map((_, i)=>'$'+(i+1)).join(', ')}) ON CONFLICT DO NOTHING`,
                fila
            ).execute();
        }
    }
    // el disparador de razones cruza con personal: sin ninguna fila, toda razón se rechaza
    await client.query(
        `INSERT INTO personal (persona, labor, nombre, apellido, username)
            SELECT 'TST00', 'A', 'TEST Catalogo', 'de pruebas', 'test_catalogo' WHERE NOT EXISTS (SELECT 1 FROM personal)`
    ).execute();
}
