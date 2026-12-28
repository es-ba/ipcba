"use strict";

/* Opciones del dispositivo (letra grande, columnas de faltantes y advertencias)
 * Son del dispositivo y no de la hoja de ruta: se guardan aparte, no en el estado de la hoja de ruta, y sobreviven a vaciar, instalar y cargar otra hoja de ruta.
 */

export type OpcionesDm = {
    letraGrandeFormulario: boolean
    mostrarColumnasFaltantesYAdvertencias: boolean
};

export const CLAVE_OPCIONES_DM: string = 'ipc2.0-opciones';

export const EVENTO_OPCIONES_DM: string = 'dm-opciones';

export function opcionesDmPorDefecto(): OpcionesDm {
    return {letraGrandeFormulario: false, mostrarColumnasFaltantesYAdvertencias: false};
}

/** lo guardado, completando con el valor por defecto lo que falte o no sea un booleano */
export function leerOpcionesDm(): OpcionesDm {
    var opciones: OpcionesDm = opcionesDmPorDefecto();
    try {
        var guardado: Partial<Record<keyof OpcionesDm, unknown>> | null = JSON.parse(localStorage.getItem(CLAVE_OPCIONES_DM) || 'null');
        if (guardado != null && typeof guardado == 'object') {
            if (typeof guardado.letraGrandeFormulario == 'boolean') opciones.letraGrandeFormulario = guardado.letraGrandeFormulario;
            if (typeof guardado.mostrarColumnasFaltantesYAdvertencias == 'boolean') opciones.mostrarColumnasFaltantesYAdvertencias = guardado.mostrarColumnasFaltantesYAdvertencias;
        }
    } catch (_err) {
        // un valor guardado ilegible se ignora: valen las opciones por defecto
    }
    return opciones;
}

/** guarda y avisa a quien esté mostrando las opciones (EVENTO_OPCIONES_DM) */
export function guardarOpcionesDm(opciones: OpcionesDm): void {
    localStorage.setItem(CLAVE_OPCIONES_DM, JSON.stringify(opciones));
    window.dispatchEvent(new Event(EVENTO_OPCIONES_DM));
}
