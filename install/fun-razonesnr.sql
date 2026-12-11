CREATE OR REPLACE FUNCTION cvp.razonesnr()
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vRazones RECORD;
  vRta TEXT:='';
BEGIN
  FOR vRazones IN 
    SELECT r.razon, r.nombrerazon
	    FROM cvp.razones r
	    WHERE r.VisibleParaEncuestador='S'
      ORDER BY r.razon
  LOOP
    vRta:=vRta || ', ' || vRazones.razon || ' ' || vRazones.nombrerazon;
  END LOOP;  
  RETURN 'Razones:' || substr(vRta,2);
END;
$function$;
