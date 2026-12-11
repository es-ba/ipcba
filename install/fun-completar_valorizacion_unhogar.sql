CREATE OR REPLACE FUNCTION cvp.completar_valorizacion_unhogar(phogar text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vperiodosA RECORD;
BEGIN

EXECUTE Cal_Mensajes('a2012m07', 0,'Completar_Valorizacion_UnHogar', pTipo:='comenzo');  
ALTER TABLE calculos DISABLE TRIGGER calculos_controlar_abrir_cerrar_calculo_trg;
FOR vperiodosA IN 
    SELECT c.periodo, c.calculo, a.agrupacion
      FROM calculos c , agrupaciones a
      WHERE c.calculo=0 AND a.valoriza IS TRUE AND a.calcular_junto_grupo='Z' and paravarioshogares IS TRUE 
        AND c.periodo >='a2012m07'
      ORDER BY  c.periodo, c.calculo, a.agrupacion
  LOOP
    DELETE FROM calHogGru
      WHERE periodo=vperiodosA.Periodo AND calculo=vperiodosA.Calculo AND agrupacion=vperiodosA.Agrupacion AND hogar=phogar;
    DELETE FROM CalHogSubtotales
      WHERE periodo=vperiodosA.Periodo AND calculo=vperiodosA.Calculo AND agrupacion=vperiodosA.Agrupacion AND hogar=phogar;
  
    EXECUTE CalHog_Valorizar_UnHog(vperiodosA.Periodo, vperiodosA.Calculo, vperiodosA.Agrupacion, phogar); 
    EXECUTE CalHog_Subtotalizar_UnHog(vperiodosA.Periodo, vperiodosA.Calculo, vperiodosA.Agrupacion, phogar); 

  END LOOP; 
ALTER TABLE calculos ENABLE TRIGGER calculos_controlar_abrir_cerrar_calculo_trg;  
EXECUTE Cal_Mensajes('a2012m07', 0,'Completar_Valorizacion_UnHogar', pTipo:='finalizo');  
END;
$function$;
