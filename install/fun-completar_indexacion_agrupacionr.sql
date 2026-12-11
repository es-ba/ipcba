CREATE OR REPLACE FUNCTION cvp.completar_indexacion_agrupacionr()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vperiodosA RECORD;
BEGIN

EXECUTE Cal_Mensajes('a2010m01', 0,'Completar_Indexacion_AgrupacionR', pTipo:='comenzo');  
ALTER TABLE calculos DISABLE TRIGGER calculos_controlar_abrir_cerrar_calculo_trg;
FOR vperiodosA IN 
    SELECT c.periodo, c.calculo
      FROM calculos c , agrupaciones a
      WHERE c.calculo=0 AND a.agrupacion='R' and  a.tipo_agrupacion='INDICE'  
    --    AND c.periodo >='a2010m01'
      ORDER BY  c.periodo, c.calculo
  LOOP
  --  DELETE FROM calGru
  --    WHERE periodo=vperiodosA.Periodo AND calculo=vperiodosA.Calculo AND agrupacion='R';
    EXECUTE cvp.CalGru_Indexar_Otro(vperiodosA.periodo, 0, 'R'); 
    EXECUTE cvp.CalGru_Info_Otro(vperiodosA.periodo, 0, 'R'); 
  END LOOP; 
ALTER TABLE calculos ENABLE TRIGGER calculos_controlar_abrir_cerrar_calculo_trg;  
EXECUTE Cal_Mensajes('a2010m01', 0,'Completar_Indexacion_AgrupacionR', pTipo:='finalizo');  
END;
$function$;
