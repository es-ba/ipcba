# CLAUDE.md — ipcba

Sistema del Índice de Precios al Consumidor. Corre sobre Backend-Plus y PostgreSQL. Cubre el relevamiento de precios en campo (con dispositivo móvil offline-first, PWA con service worker), la recepción, ingreso y análisis de lo relevado, el cálculo del índice y la valorización de las canastas de consumo y crianza (CCC).

---

## Estructura de archivos

| Carpeta | Contenido |
|---|---|
| `src/server` | backend: `server-ipcba.js` (aplicación, configuración, menú), `procedures-ipcba.js` (procedimientos) y las tablas `table-*` |
| `src/client` | pantallas web (menú, hoja de ruta, cuadros, impresión de formularios) |
| `src/unlogged` | dispositivo móvil (DM) en React |
| `src/test` | tests (`test.ts`) |
| `install` | SQL para crear la base: esquemas, funciones (`fun-*`), triggers (`trg-*`), vistas (`vw-*`), secuencias (`seq-*`) |
| `operaciones` | scripts SQL para actualizar bases ya instaladas |
| `docs` | documentación para desarrolladores (cálculo y relevamiento) |
| `skins` | estilos e imágenes propios |
| `dist` | generado por el build, no se versiona ni se edita |

Las tablas siguen la convención de `backend-plus`: cada tabla tiene su archivo con prefijo `table-` en `src/server`.

> 📝 Antes de trabajar con cualquier tabla, leer su archivo `table-*` correspondiente. Ahí están los nombres exactos de columnas, labels y la lógica definida a nivel de tabla.

---

## Stack

- **Backend**: Node.js, `backend-plus` como framework base (autenticación, tablas, procedimientos, API REST).
- **Lenguaje**: mezcla de **JavaScript** (la mayor parte del backend, incluidos `server-ipcba.js` y `procedures-ipcba.js`) y **TypeScript** 5.9 (tablas más nuevas, DM, parte del cliente y tests). `tsc` sólo compila y controla los `.ts`/`.tsx`; los `.js` no tienen ningún control de tipos.
- **Frontend**: pantallas estándar de backend-plus (grillas editables) y pantallas en **React** 17 con Material-UI 5 (`@mui/material`) y Redux (DM y hoja de ruta).
- **Base de datos**: PostgreSQL. Esquemas `cvp` (principal), `ccc` (canastas), `ipcba` (usuarios), `his` (historial), `precios_app` y `comun`. El dueño de los objetos es `cvpowner`.

---

## Convenciones de código

- **Todos los tipos explícitos en el código TypeScript**. No agregar `any`, casts vía `unknown` ni otra magia sin justificación. Si un callback recibe un parámetro sin tipo, tiparlo.
- Si existe código de bajo nivel inevitablemente sin tipado estricto, debe estar encapsulado en ubicaciones muy delimitadas y tratado como excepción.
- El código nuevo que pueda ir en un archivo propio va en TypeScript. Los `.js` existentes se van a ir pasando a TypeScript como tarea propia: no convertirlos como efecto lateral de otro cambio.
- **Preservar el estilo existente** al modificar archivos, incluyendo el uso de `var` donde ya se usa.
- **No tocar el formato de lo que ya existe**: el diff de un cambio debe mostrar sólo las líneas que cambian de verdad.
  - No reindentar, no reformatear, no quitar ni agregar espacios al final de las líneas, y no agregar ni quitar el salto de línea final del archivo.
  - Respetar el fin de línea de cada archivo: la mayoría usa CRLF, pero hay archivos con LF. Las líneas nuevas van con el mismo fin de línea que el resto del archivo. Revisar con `git ls-files --eol <archivo>`.
  - En Windows no editar con `sed -i` ni herramientas que reescriban el archivo completo.
  - Antes de commitear, comparar `git diff --stat` con `git diff --ignore-all-space --ignore-cr-at-eol --stat`. Si dan distinto, hay cambios de formato que revertir.
- **No repetir código**: antes de escribir una consulta, constante o función, buscar si ya existe y, si existe, exportarla y reutilizarla.
- Los nombres de tablas, columnas y variables de dominio van **en castellano**, consistentes con la base.
- Seguir las convenciones de `backend-plus` para tablas, procedimientos y endpoints.
- Los procedimientos se definen en `src/server/procedures-ipcba.js`, no en `server-ipcba.js`.
- Los permisos dependen del rol (`usu_rol`) y se repiten en tablas, menú (`getMenu` en `server-ipcba.js`), procedimientos y a veces en triggers de la base. Al dar o quitar un permiso, buscar el rol en todos esos lugares.

---

## Interfaz: botones y colores

- **Rojo (`danger`) sólo cuando se pierden datos** (por ejemplo vaciar un dispositivo con una hoja de ruta sin descargar, descartar cambios, cerrar sesión con trabajo sin descargar). Si no hay riesgo de perder datos, la advertencia va en amarillo (`warning`) y la acción en azul.
- **Los botones de acción son rellenos (`contained`)**: azul (`primary`) para la acción normal y rojo (`danger`) para la que pierde datos. **Cancelar es neutro y con borde (`outline`, `secondary`)**, nunca relleno ni de color.
- **Orden: el rojo a la izquierda, el azul a la derecha.** El rojo va a la izquierda de cancelar (`[rojo] [cancelar]`) y el azul a su derecha (`[cancelar] [azul]`).
- Cuando una acción exige forzar escribiendo una palabra, el botón queda **deshabilitado hasta que se escribe** y la palabra se acepta sin distinguir mayúsculas ni espacios a los costados. El campo muestra un placeholder que dice qué escribir (`escriba "forzar"`).
- Los campos de texto cortos (números, palabras de confirmación) no ocupan todo el ancho: unos 25 caracteres. Los campos llevan placeholder (`Ingrese Nº Encuestador`).
- El menú muestra "requiere conexión" pero no bloquea las opciones, y las acciones que se hacen pocas veces (instalar) van en una sección aparte.
- En los avisos, lo que hace perder datos (por ejemplo "sin descargar") se resalta en negrita.

---

## Compilación

- **Compilación sin fallbacks**: el build no tolera errores. No agregar `|| echo "continue w/error"` a los scripts de `package.json`. Un error de compilación se corrige en el código.
- `npm run build` compila los cuatro proyectos (`tsconfig-client`, `tsconfig-test`, `tsconfig-server`, `tsconfig-unlogged`) y después `mixin-patch` copia a `dist/` todo lo que no es `.ts` de `src/`.
- Para controlar tipos sin generar archivos: `npx tsc -p tsconfig-server.json --noEmit` (ídem con los otros tres).
- En VS Code hay que usar el TypeScript del proyecto (comando "TypeScript: Select TypeScript Version" → "Use Workspace Version"). Con el que trae el editor aparecen errores que el build no tiene.
- `mixin-patch` necesita `local-config.yaml`. En una copia nueva del repo hay que crearlo (a partir de `example-local-config.yaml`) antes de `npm install` o `npm ci`, porque la instalación dispara el build (`prepublish`).
- Si `mixin-patch` se cuelga sin salida, casi seguro hay un `.d.ts` viejo en `dist/`: borrar `dist/` y volver a compilar.
- `package-lock.json` se versiona: si cambian las dependencias, va en el mismo commit.

---

## Versión del DM

Si cambia algo que el dispositivo móvil guarda en caché, incrementar `APP_DM_VERSION` en `src/server/server-ipcba.js`. Si se agrega un archivo que el DM necesita sin conexión, sumarlo a la lista de `createResourcesForCacheJson`.

---

## Base de datos

### Lógica de negocio en PostgreSQL

Gran parte de las reglas de negocio, incluido el cálculo del índice y de las canastas, está implementada como **funciones almacenadas, triggers y vistas en PostgreSQL**. Es deliberado: garantiza que las reglas no puedan saltearse desde el backend.

> ⚠️ Antes de entender o modificar una regla de negocio, buscar primero en `install/` si hay una función o trigger que la implemente. No reimplementar en el backend lógica que ya existe en la base.

### Scripts de instalación y de actualización

- La base existe desde antes que el sistema. Hoy **no se crea a partir del dump**: se trabaja sobre la base en uso, haciéndole backups, y los cambios llegan por los scripts de `operaciones/`. Adecuar el sistema para poder generarla con el dump es una posible tarea futura.
- `install/` guarda la definición de funciones, triggers y vistas. Los archivos que incluiría el dump se listan en `install.dump.scripts` dentro de `server-ipcba.js`.
  - Si un archivo de esa lista no existe, backend-plus **no da error**: deja en el dump un comentario `-- no <archivo>`. Al agregar o renombrar un SQL, verificar que el nombre coincida exactamente.
- Todo cambio de estructura, función, trigger o vista se hace en **dos lugares**: el archivo de `install/` y un script en `operaciones/` para las bases ya instaladas.
- Nombre del script: `cambios-AAAAMMDD-descripcion.sql` (por ejemplo `cambios-20261105-canastas_con_calculo_cerrado.sql`).
- El script empieza fijando `set search_path` (`cvp` o `ccc`, según corresponda) y `set role cvpowner;`.
- Tiene que poder correrse más de una vez sin romper nada (`create or replace`, `drop ... if exists`, `add column if not exists`).
- **Historial**: los cambios se registran en el esquema `his` mediante triggers propios (ver `install/trg-modi_trg.sql` y `install/schema-his.sql`). Si se agregan o quitan columnas en una tabla con historial, revisar la tabla correspondiente de `his`: `modi_trg` inserta la fila completa.

---

## Configuración

- La configuración local va en `local-config*.yaml` (no se versiona). Hay ejemplos en `example-local-config*.yaml`.
- La variable de entorno `BACKEND_PLUS_LOCAL_CONFIG` elige cuál usar (por ejemplo, la del DM o la de canastas, ver `.vscode/launch.json`).
- `npm start` levanta el servidor. `npm run dump` genera el dump (sobrescribe `local-db-dump*.sql`); hoy no se usa para crear ni actualizar bases.

---

## Casos de prueba

- **Framework**: Mocha; cobertura con nyc (se configura en `package.json`).

| Comando | Qué hace |
|---|---|
| `npm test` | compila y corre los tests sin base de datos (`src/test/unit`) |
| `npm run test:unit` | los mismos, sin compilar |
| `npm run coverage` | compila, corre esos tests y mide cobertura (informe en `coverage/`) |
| `npm run test:db:preparar` | genera el dump y arma `cvp_test_db` desde cero con él (si ya existe, pide `-- --recrear`) |
| `npm run test:todos` | compila una vez y corre los tests sin base y después los de base; corta si alguno falla (necesita `cvp_test_db`) |
| `npm run test:db` | compila y corre los tests contra PostgreSQL (`src/test/test.ts`, que arma el escenario, y `src/test/dm-db.ts`) |
| `npm run coverage:db` | compila, corre los tests sin base y con base, y mide la cobertura sumada (informe en `coverage/`) |

- Los tests con base **escriben y borran datos** en `cvp_test_db` (el nombre está fijado en `test.ts`; el resto de la conexión sale de `local-config.yaml`). Nunca apuntarlos a una base en uso.
- `cvp_test_db` se arma con `npm run test:db:preparar`, que necesita `psql` en el PATH. Toma el servidor de `local-config.yaml` y pregunta usuario y contraseña de un superusuario de PostgreSQL (sin terminal, usa `PGUSER` y `PGPASSWORD`). Sólo trae la estructura: los catálogos que hacen falta (tipos de informante, razones, tipos de precio, muestras y una tarea) los inserta el propio test desde `src/test/catalogo.ts`. Esos datos son configuración, sin datos de personas: no copiar datos reales a la base de tests.
- `src/test/unit/app-de-prueba.ts` carga la aplicación sin levantar el servidor ni conectar a la base. Revisar sus funciones antes de escribir un test nuevo.
- **Referencias** (`src/test/referencias/*.json`): fotografían permisos de tablas, menú por rol y policy, interfaz de procedimientos e inconsistencias conocidas de las tablas. Si un test falla por un cambio intencional, regenerarlas con la variable de entorno `ACTUALIZAR_REFERENCIAS=1` (en PowerShell, `$env:ACTUALIZAR_REFERENCIAS=1; npm test`) y **revisar el diff** antes de commitear. Una referencia registra lo que el sistema hace hoy, no que sea correcto.
- Toda funcionalidad crítica que se implemente o extienda debe tener sus casos de prueba.

---

## Documentación

Mantener actualizada la documentación de `docs/` a medida que se agreguen o modifiquen funcionalidades. `docs/sobre-estos-documentos.md` explica su alcance: describe módulos, motivaciones y alternativas, no la metodología.
