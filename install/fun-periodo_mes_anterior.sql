CREATE OR REPLACE FUNCTION cvp.periodo_mes_anterior(pperiodo text)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE
AS $function$
    SELECT  CASE WHEN substr($1,7,2)='01' then 'a'||(substr($1,2,4)::integer -1)||'m12'
                 ELSE 'a'||substr($1,2,4)||'m'||lpad((substr($1,7,2)::integer -1)::text,2,'0')
                 END 
  $function$;
