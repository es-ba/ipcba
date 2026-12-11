CREATE OR REPLACE FUNCTION cvp.ejecuta_act_precios_normalizados()
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vperiodos RECORD;
  cantnormalizados INTEGER;
  vRta TEXT:='';
  vEmpezo  time:=clock_timestamp();
  vTermino time; 
BEGIN
  FOR vperiodos IN 
    SELECT periodo
	  FROM cvp.periodos 
      ORDER BY periodo
  LOOP
    cantnormalizados=cvp.actualizacion_precionormalizado(vperiodos.periodo);
    raise notice 'Ejecuta_act_precionormaliz Periodo % Cantregistros % ', vperiodos.periodo, cantnormalizados;      
    vRta:=vRta || ', Periodo ' || vperiodos.periodo ||' '||cantnormalizados ;
  END LOOP;  
  vTermino:=clock_timestamp();
  raise notice '%','Ejecuta_act_precios_normalizados: Empezo '||cast(vEmpezo as text)||' termino '||cast(vTermino as text)||' demoro '||(vTermino - vEmpezo);
  RETURN '' || substr(vRta,2);
END;
$function$;
