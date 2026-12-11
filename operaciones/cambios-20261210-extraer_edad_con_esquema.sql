set search_path = ccc;
set role cvpowner;

-- las llamadas sin esquema impiden restaurar un backup: pg_restore trabaja con search_path vacío

CREATE OR REPLACE FUNCTION ccc.extraer_edad_desde(
	rango_edad_str character varying)
    RETURNS integer
    LANGUAGE 'sql'
    COST 100
    IMMUTABLE PARALLEL UNSAFE
AS $BODY$
SELECT (ccc.extraer_rango_edad(rango_edad_str)).edad_desde;
$BODY$;

CREATE OR REPLACE FUNCTION ccc.extraer_edad_hasta(
	rango_edad_str character varying)
    RETURNS integer
    LANGUAGE 'sql'
    COST 100
    IMMUTABLE PARALLEL UNSAFE
AS $BODY$
SELECT (ccc.extraer_rango_edad(rango_edad_str)).edad_hasta;
$BODY$;

CREATE OR REPLACE FUNCTION ccc.extraer_unidad_medida(
	rango_edad_str character varying)
    RETURNS character varying
    LANGUAGE 'sql'
    COST 100
    IMMUTABLE PARALLEL UNSAFE
AS $BODY$
SELECT (ccc.extraer_rango_edad(rango_edad_str)).unidad_medida;
$BODY$;
