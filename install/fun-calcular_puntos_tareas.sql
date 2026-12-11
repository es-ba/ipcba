CREATE OR REPLACE FUNCTION cvp.calcular_puntos_tareas(pperiodo text, ppanel integer)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
vtarea RECORD;
pinicio text:='a2014m06'; --periodo para arrancar la nueva etapa, ya que el ecuestador 33 cambió de tarea respecto a las corridas anteriores
                          --y falla el cálculo de puntos si no se setea un período de arranque 
BEGIN   
   FOR vtarea in
      SELECT r.tarea, r.encuestador, extract( day from (c.fechasalida - coalesce(a.vfechaultsuperpaneltarea,a.vfechaprimerpaneltarea)::timestamp without time zone ))    
                                     + 10*extract(day from (c.fechasalida -coalesce(b.vfechaultsupencuestador,b.vfechaprimerencuestador)::timestamp without time zone))
                                     + 1
                                     as puntos 
        FROM cvp.reltar r 
          INNER JOIN cvp.relpan as c ON c.periodo= r.periodo AND c.panel=r.panel      
          LEFT JOIN (SELECT r.tarea, MAX(CASE WHEN r.realizada='S' THEN fechasalida ELSE NULL END) vfechaultsuperpaneltarea, min(fechasalida) vfechaprimerpaneltarea
                       FROM cvp.reltar r
                         JOIN cvp.relpan p  ON  r.periodo=p.periodo and r.panel=p.panel
                       WHERE  r.panel=ppanel          
                       GROUP BY r.tarea ) as a ON r.tarea=a.tarea
          LEFT JOIN (SELECT v.tarea, v.encuestador, max(CASE WHEN v.realizada='S' THEN p.fechasalida ELSE NULL END) vfechaultsupencuestador, MIN(p.fechasalida) vfechaprimerencuestador 
                        FROM cvp.reltar v   
                          JOIN cvp.relpan p ON p.periodo=v.periodo AND p.panel=v.panel --pk verificada
                          WHERE v.periodo > pinicio
                        GROUP by v.tarea, v.encuestador ) as b ON r.encuestador=b.encuestador 
        WHERE r.periodo=pperiodo AND r.panel=ppanel
   LOOP      
      UPDATE cvp.reltar SET puntos=vtarea.puntos
        WHERE periodo=pperiodo AND panel=ppanel AND tarea=vtarea.tarea;
   END LOOP; 
END;
$function$;
