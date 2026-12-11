CREATE OR REPLACE FUNCTION cvp.completar_nueva_valorizacion()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vperiodosAgrup RECORD;
BEGIN

EXECUTE Cal_Mensajes('a2010m01', 0,'completar_nueva_valorizacion ', pTipo:='comenzo');  
FOR vperiodosAgrup IN 
    SELECT c.periodo, c.calculo, a.agrupacion, case when a.agrupacion='A' then true else false end AS actualizaCalprod
      FROM calculos c , agrupaciones a
      WHERE c.calculo=0 AND a.valoriza IS TRUE AND a.calcular_junto_grupo='Z'
      ORDER BY  c.periodo, c.calculo, a.agrupacion
  LOOP
    --raise notice 'Periodo % - Calculo% - Agrupacion % ', vperiodosAgrup.periodo, vperiodosAgrup.calculo, vperiodosAgrup.agrupacion::character varying(1); 
    execute Cal_Canasta_Valorizar(vperiodosAgrup.periodo, vperiodosAgrup.Calculo, vperiodosAgrup.agrupacion, vperiodosAgrup.actualizacalprod );
  END LOOP;  
EXECUTE Cal_Mensajes('a2010m01', 0,'completar_nueva_valorizacion', pTipo:='finalizo');  

END;
$function$;
