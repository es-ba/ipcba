CREATE OR REPLACE FUNCTION cvp.completar_indexacion_haciaatras()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vperiodosAgrup RECORD;
BEGIN

EXECUTE Cal_Mensajes('a2010m01', 0,'Completar_Indexacion_HaciaAtras', pTipo:='comenzo');  
ALTER TABLE calculos DISABLE TRIGGER calculos_controlar_abrir_cerrar_calculo_trg;
FOR vperiodosAgrup IN 
    SELECT c.periodo, c.calculo, a.agrupacion
      FROM calculos c , agrupaciones a
      WHERE c.calculo=0 AND a.valoriza IS FALSE AND a.calcular_junto_grupo='Z'
      ORDER BY  c.periodo, c.calculo, a.agrupacion
  LOOP
    DELETE FROM calgru
      WHERE periodo=vperiodosAgrup.periodo AND calculo=vperiodosAgrup.Calculo AND agrupacion=vperiodosAgrup.agrupacion;
    execute CalGru_Indexar_Otro(vperiodosAgrup.periodo, vperiodosAgrup.Calculo, vperiodosAgrup.agrupacion );
  END LOOP; 
ALTER TABLE calculos ENABLE TRIGGER calculos_controlar_abrir_cerrar_calculo_trg;  
EXECUTE Cal_Mensajes('a2010m01', 0,'Completar_Indexacion_HaciaAtras', pTipo:='finalizo');  
END;
$function$;
