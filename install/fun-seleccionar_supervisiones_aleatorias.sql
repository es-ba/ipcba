CREATE OR REPLACE FUNCTION cvp.seleccionar_supervisiones_aleatorias(pperiodo text, ppanel integer)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
vfechaultsupencuestador timestamp without time zone;
vfechaultsuperpaneltarea timestamp without time zone;
vpuntos integer;
vsup record;
vtareaelegida integer;
vmaxperiodot text;
vtareapuntos cvp.tarea_puntos array;
vtamannosupervision integer;
vinftareapuntos cvp.tarea_puntos array;
vtareasup cvp.tarea_puntos;
vGeneracionSupervisiones timestamp without time zone;
BEGIN
SELECT  GeneracionSupervisiones INTO vGeneracionSupervisiones
  FROM cvp.relpan
  WHERE periodo=pperiodo AND panel=ppanel;
IF vGeneracionSupervisiones is null THEN  
    --calculo de puntos 
    --PERFORM cvp.calcular_puntos_tareas(pperiodo, ppanel); 
    --asignacion tarea/s a cada uno de los supervisores    
    FOR vsup in
       SELECT supervisor
         FROM cvp.relsup
         WHERE periodo=pperiodo AND panel=ppanel AND disponible='S'
         ORDER BY supervisor
    LOOP
      vtareapuntos:=null;
      FOR vtareasup in
        --elegir solo tareas candidatas
        SELECT p.tarea, 1 as puntos
          FROM cvp.reltar p
          INNER JOIN cvp.pantar t ON p.panel = t.panel AND p.tarea = t.tarea
          INNER JOIN cvp.tareas a ON a.tarea = t.tarea
          INNER JOIN (SELECT periodo, panel, tarea, count(*) as cantvisitas
                        FROM cvp.relvis re 
                        LEFT JOIN cvp.razones ra on re.razon = ra.razon --pk verificada
                        WHERE periodo = pperiodo and panel = ppanel and coalesce(ra.espositivoformulario, 'S') = 'S'
                        GROUP BY periodo, panel, tarea) vis 
                        ON p.periodo = vis.periodo and p.panel = vis.panel and t.tarea = vis.tarea --periodo-panel-tarea con visitas generadas (no vacías)
          WHERE p.periodo=pperiodo AND p.panel= ppanel AND t.tamannosupervision IS NOT NULL 
            AND a.operativo = 'C' and a.activa = 'S'   --tareas de campo y activas y con tamannosupervision definido
            AND supervisor is null
          ORDER BY p.tarea 
      LOOP  
          vtareapuntos :=array_append(vtareapuntos, vtareasup);
          RAISE NOTICE  'vtareapuntos % ', vtareapuntos; 
      END LOOP;
      --seleccion aleatoria de una tarea
      --vtareaelegida:=cvp.elegir_tarea_aleatoria_con_probabilidad_puntos(vtareapuntos); 
      vtareaelegida:=cvp.elegir_tarea_aleatoria_con_criterio(pperiodo, ppanel, vtareapuntos); 
      RAISE NOTICE  'Supervisor  % ', vsup.supervisor;        
      RAISE NOTICE  'Tareaelegida  % ', vtareaelegida;        
      UPDATE cvp.reltar SET supervisor=vsup.supervisor
        WHERE periodo=pperiodo AND panel=ppanel AND tarea=vtareaelegida; 
        
    --punto e :asignación tarea simultanea 
      SELECT tamannosupervision into vtamannosupervision
        FROM cvp.pantar p left join cvp.tareas t on p.tarea = t.tarea 
        WHERE panel=ppanel AND p.tarea=vtareaelegida and t.operativo = 'C' and t.activa = 'S';
        RAISE NOTICE 'tarea elegida % ', vtareaelegida ;
        RAISE NOTICE 'tamaño supervision % ', vtamannosupervision ;
      IF vtamannosupervision =2 THEN -- Se puede elegir por cercania otra tarea 
           vinftareapuntos:=null;
           vinftareapuntos:=cvp.Seleccionar_Tareas_Simultaneas(pperiodo, ppanel, vtareaelegida);
           RAISE NOTICE 'longitud % ', array_length(vinftareapuntos, 1) ;
           --seleccion aleatoria de tarea simultanea  
           IF array_length(vinftareapuntos, 1) IS NOT NULL THEN 
             --vtareaelegida:=cvp.elegir_tarea_aleatoria_con_probabilidad_puntos(vinftareapuntos); 
             vtareaelegida:=cvp.elegir_tarea_aleatoria_con_criterio(pperiodo, ppanel, vinftareapuntos); 
             RAISE NOTICE  'Tarea cercana elegida  % ', vtareaelegida;        
             UPDATE cvp.reltar SET supervisor=vsup.supervisor
               WHERE periodo=pperiodo AND panel=ppanel AND tarea=vtareaelegida;                     
           END IF;    
      END IF;
    END LOOP;
    UPDATE cvp.relpan SET GeneracionSupervisiones=current_timestamp  WHERE periodo=pperiodo AND panel=ppanel;
ELSE
    RAISE NOTICE  'La selección de las supervisiones aleatorias ya fue realizada para el Periodo % ,Panel % ', pperiodo, ppanel;    
END IF;    
END;
$function$;
