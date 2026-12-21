CREATE OR REPLACE FUNCTION cvp.semver_to_decimal(
	p_semver text)
    RETURNS numeric
    LANGUAGE 'sql'
    COST 100
    STABLE PARALLEL UNSAFE
AS $BODY$
  select regexp_replace(p_semver, '^(\d+(\.\d*)?)(\D.*|$)$','\1')::decimal;
$BODY$;

ALTER FUNCTION cvp.semver_to_decimal(text)
    OWNER TO cvpowner;
