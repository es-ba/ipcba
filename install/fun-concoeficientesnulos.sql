CREATE OR REPLACE FUNCTION cvp.concoeficientesnulos(pperiodo character varying, pcalculo integer, phogar character varying, pagrupacion character varying, pgrupo character varying)
 RETURNS character varying
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$  
declare
 vproducto character varying;
 vcoef RECORD;
begin
vproducto := 'N';

FOR vcoef IN
  SELECT pPeriodo, pCalculo, Hogar, Agrupacion, Grupo, CoefHogPar
    FROM hogparAgr h JOIN parhoggru g ON h.parametro = g.parametro AND h.agrupacion = g.agrupacion
    WHERE Hogar = pHogar 
      AND Agrupacion = pAgrupacion
      AND Grupo = pGrupo 
LOOP
  IF vcoef.CoefHogPar = 0 THEN
     vproducto := 'S';
	 EXIT;
  END IF;
END LOOP;
RETURN vproducto;
end;
$function$;
