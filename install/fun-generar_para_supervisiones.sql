CREATE OR REPLACE FUNCTION cvp.generar_para_supervisiones(pperiodo text, ppanel integer)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE 
  vcanttareascandidatas integer;
BEGIN
 --relsup
    INSERT INTO cvp.relsup(periodo,panel,supervisor)
        SELECT p.periodo, p.panel, p.supervisor
            FROM (SELECT p.periodo, p.panel, s.persona AS supervisor
                        FROM cvp.relpan p, cvp.personal s  
                        WHERE p.periodo=pperiodo AND p.panel= ppanel AND s.labor='S' and s.activo='S') as p
                 LEFT JOIN cvp.relsup x ON  x.periodo=p.periodo AND x.panel= p.panel AND x.supervisor= p.supervisor -- pk verificada
            WHERE x.periodo IS NULL;

  --reltar 08/01/19 ahora se hace en la generación del panel:
  /*
    INSERT INTO cvp.relTar(periodo, panel, tarea, encuestador)
        SELECT p.periodo, p.panel, t.tarea, a.encuestador
            FROM cvp.relpan p INNER JOIN cvp.pantar t ON p.panel= t.panel  
                              INNER JOIN cvp.tareas a ON a.tarea= t.tarea -- pk verificada
                              INNER JOIN (SELECT periodo, panel, tarea, count(*) as cantvisitas
                                            FROM cvp.relvis re 
                                            LEFT JOIN cvp.razones ra on re.razon = ra.razon --pk verificada
                                            WHERE periodo = pperiodo and panel = ppanel and coalesce(ra.espositivoformulario, 'S') = 'S'
                                            GROUP BY periodo, panel, tarea) vis 
                                            ON p.periodo = vis.periodo and p.panel = vis.panel and t.tarea = vis.tarea --periodo-panel-tarea con visitas generadas (no vacías)
                                                                                                                       --y con por lo menos 1 respondente: REQ IPCBA*335
                              LEFT JOIN cvp.reltar x ON x.periodo= p.periodo AND x.panel=p.panel AND x.tarea= t.tarea --pk verificada
            WHERE p.periodo=pperiodo AND p.panel= ppanel AND t.tamannosupervision IS NOT NULL 
                  AND a.operativo = 'C' and a.activa = 'S' AND   --tareas de campo y activas
                  x.periodo IS NULL;
*/
--ver si hay tareas generadas candidatas a ser supervisadas
    SELECT COUNT(*) INTO vcanttareascandidatas
        FROM cvp.reltar p
        INNER JOIN cvp.pantar t ON p.panel = t.panel AND p.tarea = t.tarea
        INNER JOIN cvp.tareas a ON a.tarea = t.tarea
        INNER JOIN (SELECT periodo, panel, tarea, count(*) as cantvisitas
                        FROM cvp.relvis re 
                        LEFT JOIN cvp.razones ra on re.razon = ra.razon --pk verificada
                        WHERE periodo = pperiodo and panel = ppanel and coalesce(ra.espositivoformulario, 'S') = 'S'
                        GROUP BY periodo, panel, tarea) vis 
                        ON p.periodo = vis.periodo and p.panel = vis.panel and t.tarea = vis.tarea --periodo-panel-tarea con visitas generadas (no vacías)
                                                                                                   --y con por lo menos 1 respondente: REQ IPCBA*335
        WHERE p.periodo=pperiodo AND p.panel= ppanel AND t.tamannosupervision IS NOT NULL 
            AND a.operativo = 'C' and a.activa = 'S';   --tareas de campo y activas y con tamannosupervision definido
    IF vcanttareascandidatas=0 THEN
      --no se encontraron tareas con las condiciones requeridadas (activas, operativo C y con visitas generadas)
      raise Exception 'Error, No hay tareas candidatas para el periodo %, panel %', pperiodo, ppanel;  
    END IF;
/* 08/01/19 ahora se hace en la genración del panel:                  
    UPDATE cvp.reltar r
        SET encuestador= s.encuestador
        FROM (SELECT p.periodo, p.panel, t.tarea, a.encuestador 
                  FROM cvp.relpan p INNER JOIN cvp.pantar t ON p.panel= t.panel  
                              INNER JOIN cvp.tareas a ON a.tarea= t.tarea -- pk verificada
                              LEFT JOIN cvp.reltar x ON x.periodo= p.periodo AND x.panel=p.panel AND x.tarea= t.tarea --pk verificada
                  WHERE p.periodo=pperiodo AND p.panel= ppanel AND t.tamannosupervision IS NOT NULL AND
                        p.generacionsupervisiones IS NULL AND p.fechasalida > f_hoy
                        AND a.operativo = 'C' and a.activa = 'S' AND   --tareas de campo y activas
                        x.periodo IS NOT NULL
              ) as s
        WHERE r.periodo=s.periodo AND r.panel= s.panel and r.tarea=s.tarea AND s.encuestador IS DISTINCT FROM r.encuestador ;
*/        
    --raise notice 'Periodo % panel %', pperiodo, ppanel;
END
$function$;
