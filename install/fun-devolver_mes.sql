CREATE OR REPLACE FUNCTION cvp.devolver_mes(pperiodo text)
 RETURNS text
 LANGUAGE sql
AS $function$
    SELECT TO_CHAR(TO_DATE(SUBSTR($1,7,2)||'/'||SUBSTR($1,2,4),'mm'),'TMMonth') 
  $function$;
