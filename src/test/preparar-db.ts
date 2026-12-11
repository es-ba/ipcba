"use strict";

// Arma la base de los tests (cvp_test_db) a partir del dump que genera `npm run dump`.
// Uso: npm run test:db:preparar [-- --recrear]
// Se conecta como superusuario con las variables estándar de PostgreSQL: PGHOST, PGPORT, PGUSER y PGPASSWORD.
// El rol cvpowner (el dueño de la base, con el que se conectan los tests) se crea con la contraseña de db.password de local-config.yaml.
// Los catálogos que necesitan los tests los inserta el propio test (src/test/catalogo.ts).

import * as ChildProcess from "child_process";
import * as Fs from "fs";
import * as MiniTools from "mini-tools";

const BASE = 'cvp_test_db'; // el nombre está fijado en test.ts: nunca apuntar a una base en uso
const ARCHIVO_DUMP = 'local-db-dump.sql';
const SALIDA_NULA = process.platform === 'win32' ? 'NUL' : '/dev/null';

type ResultadoPsql = {estado:number|null, salida:string, errores:string};

function psql(argumentos:string[]):ResultadoPsql{
    var resultado = ChildProcess.spawnSync('psql', ['-w', '-X', ...argumentos], {
        encoding: 'utf8',
        maxBuffer: 1024*1024*512,
        env: {...process.env, PGCLIENTENCODING: 'UTF8'},
    });
    if(resultado.error){
        throw new Error(`No se pudo ejecutar psql (¿está en el PATH?): ${resultado.error.message}`);
    }
    return {estado: resultado.status, salida: resultado.stdout.trim(), errores: resultado.stderr};
}

function sentencia(sql:string):ResultadoPsql{
    var r = psql(['-d', 'postgres', '-At', '-c', sql]);
    if(r.estado !== 0){
        throw new Error(`Falló "${sql}": ${r.errores.trim()}`);
    }
    return r;
}

type ConfigDb = {user?:string, password?:string};

async function leerConfigDb():Promise<ConfigDb>{
    var config:{db:ConfigDb} = await MiniTools.readConfig([{db:{}}, 'local-config']);
    return config.db;
}

function literal(texto:string):string{
    return "'" + texto.replace(/'/g, "''") + "'";
}

async function preparar():Promise<void>{
    var db = await leerConfigDb();
    if(db.user !== 'cvpowner' || !db.password){
        throw new Error('local-config.yaml tiene que tener db.user: cvpowner y su db.password: los tests se conectan con ese rol');
    }
    if(!Fs.existsSync(ARCHIVO_DUMP)){
        throw new Error(`No existe ${ARCHIVO_DUMP}. Se genera con npm run dump (el script test:db:preparar ya lo hace).`);
    }
    var existe = sentencia(`select 1 from pg_database where datname = '${BASE}'`).salida === '1';
    if(existe){
        if(!process.argv.includes('--recrear')){
            throw new Error(`${BASE} ya existe. Para borrarla y armarla de nuevo: npm run test:db:preparar -- --recrear`);
        }
        console.log(`Borrando ${BASE}`);
        sentencia(`drop database "${BASE}" with (force)`);
    }
    // el dump trabaja como cvpowner y sus roles son compartidos por todas las bases del servidor
    // si el rol ya existe no se toca su contraseña
    sentencia(`do $$ begin if not exists (select 1 from pg_roles where rolname = 'cvpowner') then create role cvpowner login password ${literal(db.password)}; end if; end $$`);
    sentencia(`create database "${BASE}" owner cvpowner template template0 encoding 'UTF8'`);
    // en producción esto está configurado en el rol cvpowner; acá queda en la base de tests para no depender de eso
    sentencia(`alter database "${BASE}" set search_path to ipcba, cvp, comun, public`);
    console.log(`Cargando ${ARCHIVO_DUMP} en ${BASE}`);
    var carga = psql(['-d', BASE, '-q', '-o', SALIDA_NULA, '-f', ARCHIVO_DUMP]);
    var errores = carga.errores.split(/\r?\n/).filter(linea=>/ERROR/.test(linea));
    if(errores.length){
        console.log(errores.slice(0, 10).join('\n'));
        throw new Error(`La carga dio ${errores.length} errores`);
    }
    console.log(`${BASE} lista. Los catálogos los agrega el test al correr: npm run test:db`);
}

preparar().catch(err=>{
    console.error(err instanceof Error ? err.message : err);
    process.exitCode = 1;
});
