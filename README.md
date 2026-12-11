# ipcba

### Cambiar la versión del dm (actualizar caché)

Para cambiar la versión del dm hay que abrir el archivo ``server-ipcba.js``, incrementar el valor de la variable ``APP_DM_VERSION`` que actualiza la cache de los archivos que se encuentran en ``jsonResult.cache``
### Correr los tests en una PC nueva

Hace falta Node, un servidor PostgreSQL y `psql` en el `PATH`. No hace falta tener ninguna base del sistema ni copiar datos de otro entorno.

1. Clonar el repositorio y copiar `example-local-config.yaml` a `local-config.yaml` **antes** de instalar, porque `npm install` compila. En la sección `db:` poner el `host` y el `port` del servidor, `user: cvpowner` y la contraseña que se quiera: el comando del paso 4 crea ese rol con esa contraseña (si el servidor ya tiene `cvpowner`, poner la suya).
2. `npm install`
3. `npm test`: corre los tests que no usan base de datos.
4. Para los tests con base, `npm run test:db:preparar`. Genera el dump del sistema y arma `cvp_test_db` desde cero en el servidor de `local-config.yaml`. **Pregunta el usuario y la contraseña** de un superusuario de PostgreSQL (la contraseña no se muestra); solo se usan para crear la base y no se guardan. Sin terminal interactiva (por ejemplo en CI) se toman de las variables `PGUSER` y `PGPASSWORD`.
5. `npm run test:db`

Para correr todos los tests juntos (sin base y con base): `npm run test:todos`.

Si `cvp_test_db` ya existe, el paso 4 se niega a tocarla; para borrarla y armarla de nuevo: `npm run test:db:preparar -- --recrear`. La base de tests no lleva datos reales: los catálogos que necesita los carga el propio test (`src/test/catalogo.ts`).
