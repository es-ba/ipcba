CREATE OR REPLACE FUNCTION cvp.completar_valorizacion_nuevoshogares_haciaatras()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vperiodosA RECORD;
BEGIN

EXECUTE Cal_Mensajes('a2010m01', 0,'Completar_Valorizacion_NuevosHogares_HaciaAtras', pTipo:='comenzo');  
ALTER TABLE calculos DISABLE TRIGGER calculos_controlar_abrir_cerrar_calculo_trg;
FOR vperiodosA IN 
    SELECT c.periodo, c.calculo, a.agrupacion
      FROM calculos c , agrupaciones a
      WHERE c.calculo=0 AND a.valoriza IS TRUE AND a.calcular_junto_grupo='Z' and paravarioshogares IS TRUE
      ORDER BY  c.periodo, c.calculo, a.agrupacion
  LOOP
    DELETE FROM calHogGru
      WHERE periodo=vperiodosA.Periodo AND calculo=vperiodosA.Calculo AND agrupacion=vperiodosA.Agrupacion;
    DELETE FROM CalHogSubtotales
      WHERE periodo=vperiodosA.Periodo AND calculo=vperiodosA.Calculo AND agrupacion=vperiodosA.Agrupacion;
  
    EXECUTE CalHog_Valorizar(vperiodosA.Periodo, vperiodosA.Calculo, vperiodosA.Agrupacion); 
    EXECUTE CalHog_Subtotalizar(vperiodosA.Periodo, vperiodosA.Calculo, vperiodosA.Agrupacion); 

  END LOOP; 
ALTER TABLE calculos ENABLE TRIGGER calculos_controlar_abrir_cerrar_calculo_trg;  
EXECUTE Cal_Mensajes('a2010m01', 0,'Completar_Valorizacion_NuevosHogares_HaciaAtras', pTipo:='finalizo');  
END;
$function$;
