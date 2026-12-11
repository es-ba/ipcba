CREATE OR REPLACE FUNCTION cvp.periodo_diciembre_anterior(pperiodo text)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE
AS $function$
    SELECT 'a' || (substr($1, 2, 4)::integer - 1) ||'m12'
  $function$;
