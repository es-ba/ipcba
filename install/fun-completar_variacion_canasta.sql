CREATE OR REPLACE FUNCTION cvp.completar_variacion_canasta()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vperiodosAgrup RECORD;
BEGIN

EXECUTE Cal_Mensajes('a2010m01', 0,'completar_variacion_canasta', pTipo:='comenzo');  
FOR vperiodosAgrup IN 
    SELECT c.periodo, c.calculo, a.agrupacion
      FROM calculos c , agrupaciones a
      WHERE c.calculo=0 AND a.valoriza IS TRUE AND a.calcular_junto_grupo='Z'
      ORDER BY  c.periodo, c.calculo, a.agrupacion
  LOOP
    execute CalGru_Canasta_Variacion(vperiodosAgrup.periodo, vperiodosAgrup.Calculo, vperiodosAgrup.agrupacion );
  END LOOP;  
EXECUTE Cal_Mensajes('a2010m01', 0,'completar_variacion_canasta', pTipo:='finalizo');  

END;
$function$;
