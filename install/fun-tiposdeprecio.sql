CREATE OR REPLACE FUNCTION cvp.tiposdeprecio()
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vTiposDePrecio RECORD;
  vRta TEXT:='';
BEGIN
  FOR vTiposDePrecio IN 
    SELECT t.tipoprecio, t.nombretipoprecio
	    FROM cvp.tipopre t
      WHERE t.VisibleParaEncuestador='S' and t.activo = 'S'
  LOOP
    vRta:=vRta || ', ' || vTiposDePrecio.tipoprecio || '=' || vTiposDePrecio.nombretipoprecio;
  END LOOP;  
  RETURN 'Tipos de Precio:' || substr(vRta,2);
END;
$function$;
