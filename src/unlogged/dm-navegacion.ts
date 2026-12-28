"use strict";

/* Navegación dentro de /dm
 * Todo el DM vive en la misma página: la pantalla se elige con el hash (#pantalla=instalar) y se puede ir y volver con el botón atrás.
 * Sin hash (o con uno que no se conoce) se muestra la hoja de ruta, o la pantalla inicial si el dispositivo no tiene carga.
 */

export type PantallaDm = 'hoja-de-ruta' | 'instalar' | 'sincronizar' | 'vaciar' | 'opciones';

export const PANTALLAS_DE_SERVICIO: PantallaDm[] = ['instalar', 'sincronizar', 'vaciar'];

export const TITULOS_DE_PANTALLA: Record<PantallaDm, string> = {
    'hoja-de-ruta': 'Hoja de ruta',
    'instalar': 'Instalar',
    'sincronizar': 'Sincronizar',
    'vaciar': 'Vaciar',
    'opciones': 'Opciones',
};

const PARAMETRO_PANTALLA: string = 'pantalla';

export function esPantallaDm(valor: string | null): valor is PantallaDm {
    return valor != null && Object.prototype.hasOwnProperty.call(TITULOS_DE_PANTALLA, valor);
}

export function pantallaDeServicio(pantalla: PantallaDm): boolean {
    return PANTALLAS_DE_SERVICIO.indexOf(pantalla) >= 0;
}

export function pantallaDesdeHash(hash: string): PantallaDm {
    var valor: string | null = new URLSearchParams(hash.replace(/^#/, '')).get(PARAMETRO_PANTALLA);
    return esPantallaDm(valor) ? valor : 'hoja-de-ruta';
}

/** la pantalla que corresponde mostrar: sin hoja de ruta cargada no hay hoja de ruta que mostrar, el inicio del dispositivo es sincronizar */
export function pantallaAMostrar(hash: string, hayHojaDeRuta: boolean): PantallaDm {
    var pantalla: PantallaDm = pantallaDesdeHash(hash);
    return pantalla == 'hoja-de-ruta' && !hayHojaDeRuta ? 'sincronizar' : pantalla;
}

export function hashDePantalla(pantalla: PantallaDm): string {
    return '#' + PARAMETRO_PANTALLA + '=' + pantalla;
}

export const EVENTO_CAMBIO_DE_PANTALLA: string = 'dm-cambio-de-pantalla';

/** cambia de pantalla sin recargar la página y sin sumar entradas al historial (como en dmencu): el botón atrás del navegador no vuelve a pantallas que ya no valen,
 *  por ejemplo a sincronizar con el dispositivo ya vaciado. Quien muestra las pantallas escucha EVENTO_CAMBIO_DE_PANTALLA */
export function irAPantalla(pantalla: PantallaDm): void {
    history.replaceState(null, '', location.pathname + location.search + (pantalla == 'hoja-de-ruta' ? '' : hashDePantalla(pantalla)));
    window.dispatchEvent(new Event(EVENTO_CAMBIO_DE_PANTALLA));
}

/** vuelve a la hoja de ruta recargando /dm: después de instalar, cargar, descargar o vaciar cambia lo que el dispositivo tiene guardado */
export function volverAHojaDeRutaRecargando(): void {
    history.replaceState(null, '', location.pathname + location.search);
    location.reload();
}
