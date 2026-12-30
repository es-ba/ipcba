"use strict";

/* Instalar, sincronizar y vaciar el dispositivo móvil
 * Es la lógica de las pantallas de servicio de /dm (sin React). Lo que el dispositivo guarda va en las mismas claves 'ipc2.0-*' que usaban
 * las pantallas del menú (ver hoja-de-ruta-react.ts): un dispositivo que se actualiza no pierde su instalación ni su hoja de ruta.
 */

import { datetime } from "best-globals";
import { Estructura, HojaDeRuta } from "./dm-tipos";
import { LOCAL_STORAGE_STATE_NAME, LOCAL_STORAGE_ESTRUCTURA_NAME, hayHojaDeRuta, hdrEstaDescargada } from "./dm-react";

declare var structFromManifest: Estructura;

var my = myOwn;

export const CLAVE_ID_INSTALACION: string = 'ipc2.0-id_instalacion';
export const CLAVE_TOKEN_INSTALACION: string = 'ipc2.0-token_instalacion';
export const CLAVE_FECHA_HORA_INSTALACION: string = 'ipc2.0-fecha_hora_instalacion';
export const CLAVE_ENCUESTADOR: string = 'ipc2.0-encuestador';
export const CLAVE_IPAD: string = 'ipc2.0-ipad';
export const CLAVE_DESCARGADO: string = 'ipc2.0-descargado';
export const CLAVE_VACIADO: string = 'ipc2.0-vaciado';

export const PALABRA_PARA_FORZAR: string = 'forzar';
export const MENSAJE_DESCARGA_COMPLETA: string = 'descarga completa';

/* LLAMADAS AL SERVIDOR */

export const MENSAJE_SIN_CONEXION: string = 'No se pudo comunicar con el servidor. Compruebe la conexión a internet e intente de nuevo.';

type ErrorDeAjax = { message?: string, status?: number };

/** el servidor no contestó: sin red, sin servidor o sin puerta de enlace. El cliente de backend-plus los informa con textos poco claros ("404 Cannot POST ... (ProgressEvent)", "Boxed error ...") */
export function esErrorDeConexion(err: unknown): boolean {
    var { message, status } = (err || {}) as ErrorDeAjax;
    return (typeof status == 'number' && [0, 502, 503, 504].indexOf(status) >= 0)
        || /\(ProgressEvent\)|^Boxed error|Failed to fetch|NetworkError|Load failed/i.test(message || '');
}

/** el error es el que arma llamarAlServidor cuando no hay comunicación con el servidor */
export function esErrorSinConexion(err: unknown): boolean {
    return (err as ErrorDeAjax | null | undefined)?.message === MENSAJE_SIN_CONEXION;
}

/** la respuesta que da el service worker (fallback-ajax) cuando no llega al servidor */
export function esRespuestaDeFallback(respuesta: unknown): boolean {
    var { ok, error } = (respuesta || {}) as { ok?: unknown, error?: { sinConexion?: unknown } };
    return ok === false && !!error && error.sinConexion === true;
}

/** llama a un procedimiento del servidor; si no hay comunicación el error dice eso, sea cual sea el modo en que falló */
export async function llamarAlServidor<T>(procedimiento: string, parametros: { [nombre: string]: unknown }): Promise<T> {
    var respuesta: unknown;
    try {
        respuesta = await my.ajax[procedimiento](parametros);
    } catch (err: unknown) {
        throw esErrorDeConexion(err) || !window.navigator.onLine ? new Error(MENSAJE_SIN_CONEXION) : err;
    }
    if (esRespuestaDeFallback(respuesta)) {
        throw new Error(MENSAJE_SIN_CONEXION);
    }
    return respuesta as T;
}

export type TipoAviso = 'danger' | 'warning' | 'all-ok';
export type Aviso = { tipo: TipoAviso, texto: string };

/* INSTALAR */

type EncuestadorConIpad = { nombre_encuestador: string, apellido_encuestador: string, ipad: string };
/** la hoja de ruta que quedó cargada y sin descargar en ese dispositivo */
type EncuestadorConHoja = EncuestadorConIpad & { periodo: string, panel: string | number, tarea: string | number };

export type ResultadoPreparar = {
    tiene_ipad_sin_descargar: EncuestadorConHoja[],
    tiene_otro_ipad: EncuestadorConIpad[],
    supera_tolerancia: boolean,
    supera_advertencia: boolean,
};

export type PreparacionInstalacion = { avisos: Aviso[], puedeInstalar: boolean };

type FechaConFormato = { toYmdHms: () => string };

export type InstalacionCreada = {
    id_instalacion: string | number,
    token_instalacion: string,
    fecha_hora: FechaConFormato,
    encuestador: string,
    ipad: string,
};

/** traduce lo que contesta el servidor antes de instalar en avisos para mostrar; sólo la fecha y hora fuera de tolerancia impide instalar */
export function interpretarPreparacion(resultado: ResultadoPreparar): PreparacionInstalacion {
    var avisos: Aviso[] = [];
    var sinAdvertencias: boolean = true;
    var ipadSinDescargar: EncuestadorConHoja | undefined = resultado.tiene_ipad_sin_descargar[0];
    if (ipadSinDescargar) {
        sinAdvertencias = false;
        avisos.push({
            // instalar no toca la hoja de ruta del servidor: lo que se perdería en este dispositivo ya lo frena la pantalla (forzar); esto es informativo
            tipo: 'warning',
            texto: `El encuestador ${ipadSinDescargar.nombre_encuestador} ${ipadSinDescargar.apellido_encuestador} tiene la hoja de ruta (período ${ipadSinDescargar.periodo}, panel ${ipadSinDescargar.panel}, tarea ${ipadSinDescargar.tarea}) sin descargar en el dispositivo ${ipadSinDescargar.ipad}. Descárguela desde ese dispositivo antes de cargarla en otro: después ya no se podrá descargar.`
        });
    }
    var ipadAnterior: EncuestadorConIpad | undefined = resultado.tiene_otro_ipad[0];
    if (ipadAnterior) {
        sinAdvertencias = false;
        avisos.push({
            tipo: 'warning',
            texto: `El encuestador ${ipadAnterior.nombre_encuestador} ${ipadAnterior.apellido_encuestador} ya tiene el dispositivo ${ipadAnterior.ipad} asignado.`
        });
    }
    if (resultado.supera_tolerancia) {
        avisos.push({ tipo: 'danger', texto: 'Configurar correctamente fecha y hora del dispositivo para continuar la instalación.' });
        return { avisos, puedeInstalar: false };
    }
    if (resultado.supera_advertencia) {
        sinAdvertencias = false;
        avisos.push({ tipo: 'warning', texto: 'Revisar fecha y hora del dispositivo.' });
    }
    if (sinAdvertencias) {
        avisos.push({ tipo: 'all-ok', texto: 'No hay advertencias, presione instalar para confirmar instalacion.' });
    }
    return { avisos, puedeInstalar: true };
}

export async function prepararInstalacion(numeroEncuestador: string, numeroIpad: string): Promise<PreparacionInstalacion> {
    var resultado: ResultadoPreparar = await llamarAlServidor<ResultadoPreparar>('instalacion_preparar', {
        numero_encuestador: numeroEncuestador,
        numero_ipad: numeroIpad,
        fecha_ipad: datetime.now()
    });
    return interpretarPreparacion(resultado);
}

export function versionDelSistema(): string | null {
    return document.body.getAttribute('app-version');
}

/** instala el dispositivo: guarda el token y deja sin hoja de ruta, sin marca de descargada y sin marca de vaciada */
export async function instalarDispositivo(numeroEncuestador: string, numeroIpad: string): Promise<void> {
    var creada: InstalacionCreada = await llamarAlServidor<InstalacionCreada>('instalacion_crear', {
        numero_encuestador: numeroEncuestador,
        numero_ipad: numeroIpad,
        token_original: my.getLocalVar(CLAVE_TOKEN_INSTALACION),
        version_sistema: versionDelSistema()
    });
    my.setLocalVar(CLAVE_ID_INSTALACION, creada.id_instalacion);
    my.setLocalVar(CLAVE_TOKEN_INSTALACION, creada.token_instalacion);
    my.setLocalVar(CLAVE_FECHA_HORA_INSTALACION, creada.fecha_hora.toYmdHms());
    my.setLocalVar(CLAVE_ENCUESTADOR, creada.encuestador);
    my.setLocalVar(CLAVE_IPAD, creada.ipad);
    my.removeLocalVar(CLAVE_DESCARGADO);
    my.removeLocalVar(CLAVE_VACIADO);
    my.removeLocalVar(LOCAL_STORAGE_STATE_NAME);
}

/* ESTADO DEL DISPOSITIVO */

export type DispositivoInstalado = { token: string, ipad: string, encuestador: string };

/** null si el dispositivo no está instalado (falta el token, el ipad o el encuestador) */
export function dispositivoInstalado(): DispositivoInstalado | null {
    var token: string | null = my.getLocalVar(CLAVE_TOKEN_INSTALACION);
    var ipad: string | null = my.getLocalVar(CLAVE_IPAD);
    var encuestador: string | null = my.getLocalVar(CLAVE_ENCUESTADOR);
    return token && ipad && encuestador ? { token, ipad, encuestador } : null;
}

export type HojaDeRutaCargada = { periodo: string, panel: number, tarea: number, descargada: boolean };

/** la hoja de ruta que el dispositivo tiene para relevar; null si no tiene o si está vaciado */
export function hojaDeRutaCargada(): HojaDeRutaCargada | null {
    if (!hayHojaDeRuta()) return null;
    var hdr: HojaDeRuta = my.getLocalVar(LOCAL_STORAGE_STATE_NAME);
    return { periodo: hdr.periodo, panel: hdr.panel, tarea: hdr.tarea, descargada: hdrEstaDescargada() };
}

/** qué hoja de ruta tiene el dispositivo, para completar "el dispositivo ..." */
export function descripcionDeHojaDeRuta(hoja: HojaDeRutaCargada | null): string {
    return hoja ?
        `tiene la hoja de ruta ${hoja.periodo} (panel ${hoja.panel}, tarea ${hoja.tarea}) ${hoja.descargada ? 'ya descargada' : 'sin descargar'}`
    :
        'no tiene hoja de ruta cargada';
}

/** la advertencia previa a cerrar la sesión si el dispositivo tiene una hoja de ruta cargada que todavía no se descargó; null si no hay trabajo pendiente */
export function advertenciaDeLogout(hoja: HojaDeRutaCargada | null): string | null {
    if (!hoja || hoja.descargada) return null;
    return `El dispositivo tiene la hoja de ruta ${hoja.periodo} (panel ${hoja.panel}, tarea ${hoja.tarea}) sin descargar. Cerrar la sesión no borra lo relevado, pero para descargarla va a tener que iniciar sesión de nuevo.`;
}

/** la advertencia de reinstalar un dispositivo que ya está instalado: de quién es y qué hoja de ruta tiene */
export function advertenciaDeReinstalacion(actual: DispositivoInstalado, hoja: HojaDeRutaCargada | null): string {
    return `El dispositivo ya está instalado para el encuestador ${actual.encuestador}, dispositivo ${actual.ipad} y ${descripcionDeHojaDeRuta(hoja)}. Instalar de nuevo reemplaza la instalación actual.`;
}

/** reinstalar sólo es riesgoso (rojo) si el dispositivo tiene una hoja de ruta sin descargar, porque se podría perder lo relevado; si no, es una advertencia */
export function tipoDeAvisoDeReinstalacion(hoja: HojaDeRutaCargada | null): TipoAviso {
    return reinstalacionRequiereForzar(hoja) ? 'danger' : 'warning';
}

/** reinstalar un dispositivo con una hoja de ruta sin descargar pierde lo relevado: hay que forzarlo; si ya se descargó o no hay hoja, no se pierde nada */
export function reinstalacionRequiereForzar(hoja: HojaDeRutaCargada | null): boolean {
    return !!hoja && !hoja.descargada;
}

/* SINCRONIZAR */

export type SituacionSincronizacion = 'sin-instalar' | 'por-descargar' | 'por-cargar';

/** con una hoja de ruta sin descargar sólo se puede descargar; si no, se puede cargar (haya o no una ya descargada) */
export function situacionSincronizacion(): SituacionSincronizacion {
    if (!dispositivoInstalado()) return 'sin-instalar';
    return hayHojaDeRuta() && !hdrEstaDescargada() ? 'por-descargar' : 'por-cargar';
}

export type InfoCarga = {
    periodo: string,
    panel: number,
    tarea: number,
    cargado: boolean,
    descargado: boolean,
    id_instalacion: string | number | null,
    ipad: string | null,
    encuestador_instalacion: string | null,
    nombre: string | null,
    apellido: string | null,
};

/** pregunta al servidor qué hoja de ruta le toca cargar al dispositivo; falla si la sincronización está deshabilitada o vencida */
export async function consultarCarga(token: string): Promise<InfoCarga> {
    return await llamarAlServidor<InfoCarga>('hojaderuta_traer2', { token_instalacion: token });
}

/** la hoja de ruta está cargada en otro dispositivo y todavía no se descargó: cargarla acá obliga a forzar y el otro dispositivo ya no podrá descargarla */
export function cargadaEnOtroDispositivo(info: InfoCarga): boolean {
    return !!(info.cargado && !info.descargado && info.id_instalacion);
}

export type CargadorDeEstructura = (periodo: string, panel: number, tarea: number) => Promise<Estructura>;

/** la estructura de la hoja de ruta es un script del servidor que deja la variable global structFromManifest */
export function cargarEstructura(periodo: string, panel: number, tarea: number): Promise<Estructura> {
    return new Promise((resolver: (estructura: Estructura) => void, rechazar: (motivo: Error) => void) => {
        var script: HTMLScriptElement = document.createElement('script');
        script.src = `carga-dm/${periodo}p${panel}t${tarea}_estructura.js`;
        script.onload = () => resolver(structFromManifest);
        script.onerror = () => rechazar(new Error('no se pudo cargar la estructura'));
        document.body.appendChild(script);
    });
}

/** carga la hoja de ruta en el dispositivo y lo deja listo para relevar (no descargada y no vaciada) */
export async function cargarHojaDeRuta(token: string, info: InfoCarga, cargador: CargadorDeEstructura = cargarEstructura): Promise<void> {
    var { periodo, panel, tarea } = info;
    await llamarAlServidor<unknown>('dm2_cargar', { periodo, panel, tarea, token_instalacion: token });
    var hdr: HojaDeRuta = await llamarAlServidor<HojaDeRuta>('hdr_json_leer', { periodo, panel, tarea });
    my.setLocalVar(LOCAL_STORAGE_STATE_NAME, hdr);
    var estructura: Estructura = await cargador(periodo, panel, tarea);
    my.setLocalVar(LOCAL_STORAGE_ESTRUCTURA_NAME, estructura);
    my.setLocalVar(CLAVE_DESCARGADO, false);
    my.setLocalVar(CLAVE_VACIADO, false);
}

/** devuelve al servidor la hoja de ruta del dispositivo; si la descarga se completó queda marcada como descargada */
export async function descargarHojaDeRuta(token: string): Promise<string> {
    var mensaje: string = await llamarAlServidor<string>('dm2_descargar', {
        token_instalacion: token,
        hoja_de_ruta: my.getLocalVar(LOCAL_STORAGE_STATE_NAME),
        custom_data: false,
        current_token: null
    });
    if (mensaje == MENSAJE_DESCARGA_COMPLETA) {
        my.setLocalVar(CLAVE_DESCARGADO, true);
    }
    return mensaje;
}

/* VACIAR */

export type SituacionVaciado = 'sin-instalar' | 'vaciado' | 'por-vaciar';

export function situacionVaciado(): SituacionVaciado {
    if (!dispositivoInstalado()) return 'sin-instalar';
    return my.getLocalVar(CLAVE_VACIADO) ? 'vaciado' : 'por-vaciar';
}

/** vaciar una hoja de ruta que no se descargó pierde lo relevado: hay que forzarlo escribiendo la palabra; si ya se descargó o no hay hoja, no se pierde nada */
export function vaciadoRequiereForzar(): boolean {
    var hoja: HojaDeRutaCargada | null = hojaDeRutaCargada();
    return !!hoja && !hoja.descargada;
}

/** no distingue mayúsculas de minúsculas ni espacios de los costados: el teclado del dispositivo suele poner la primera letra en mayúscula */
export function palabraDeForzarCorrecta(texto: string): boolean {
    return texto.trim().toLowerCase() == PALABRA_PARA_FORZAR;
}

export function vaciarDispositivo(): void {
    my.setLocalVar(CLAVE_VACIADO, true);
}
