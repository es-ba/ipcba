CREATE OR REPLACE FUNCTION cvp.get_app_user(
	p_var text DEFAULT 'user'::text)
    RETURNS text
    LANGUAGE 'sql'
    COST 100
    STABLE PARALLEL UNSAFE
AS $BODY$

  select current_setting('backend_plus._' || p_var);
$BODY$;

ALTER FUNCTION cvp.get_app_user(text)
    OWNER TO cvpowner;