CREATE OR REPLACE FUNCTION cvp.seleccionar_tareas_simultaneas(pperiodo text, ppanel integer, ptareaelegida integer)
 RETURNS cvp.tarea_puntos[]
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
vinf_tarea cvp.tarea_puntos;
inftareapuntos cvp.tarea_puntos array;
BEGIN 
   FOR vinf_tarea in
       WITH  informante_tarea AS (
          SELECT  v.informante, i.distrito 
            FROM cvp.relvis v
                JOIN cvp.informantes i ON i.informante=v.informante  
            WHERE v.periodo=pperiodo AND v.panel=ppanel AND v.tarea=ptareaelegida
        ), informante_cercano AS (
        SELECT r.tarea, 1 as puntos --r.puntos
          FROM cvp.reltar r
              JOIN cvp.relvis v ON r.periodo=v.periodo AND r.panel=v.panel AND r.tarea=v.tarea  --pk verificada de reltar  
              JOIN cvp.informantes i ON i.informante=v.informante --pk verificada
              JOIN cvp.pantar p ON p.panel=r.panel AND p.tarea=r.tarea --pk verificada
              JOIN cvp.tareas t on p.tarea = t.tarea --pk verificada
              JOIN informante_tarea it ON it.distrito=i.distrito 
          WHERE r.supervisor is null AND p.tamannosupervision=2  AND r.periodo=pperiodo AND r.panel=ppanel AND i.informante <>it.informante  
              AND v.tarea<>ptareaelegida AND t.activa = 'S' and t.operativo = 'C' 
        ) 
         SELECT  distinct tarea, 1 as puntos  
           FROM informante_cercano
           ORDER BY tarea
   LOOP  
      inftareapuntos :=array_append(inftareapuntos, vinf_tarea);
      raise notice  'inftareapuntos % ', inftareapuntos;        
   END LOOP ;
   RETURN inftareapuntos;
END;
$function$;
