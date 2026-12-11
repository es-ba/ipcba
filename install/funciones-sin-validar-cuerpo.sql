-- las funciones que siguen pueden nombrar objetos de esquemas que el sistema no crea (mant, expo, etc.)
set check_function_bodies = off;
set search_path = cvp, ccc, public;

create type ccc.res_col7 as ("renglon" bigint, "formato_renglon" text, "columna1" text, "columna2" text, "columna3" text, "columna4" text, "columna5" text, "columna6" text, "columna7" text);
create type ccc.type_cuadro_matriz as ("formato_renglon" text, "periodo" text, "lateral1" text, "lateral2" text, "cabezal1" text, "celda" text);
create type ccc.type_cuadro_matriz_perfil as ("formato_renglon" text, "periodo" text, "lateral1" text, "lateral2" text, "lateral3" text, "celda" text);
create type ccc.type_cuadro_up as ("renglon" bigint, "formato_renglon" text, "columna1" text, "columna2" text, "columna3" text, "columna4" text, "columna5" text, "columna6" text, "columna7" text, "columna8" text);
