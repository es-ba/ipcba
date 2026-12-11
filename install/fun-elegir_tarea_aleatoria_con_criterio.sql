CREATE OR REPLACE FUNCTION cvp.elegir_tarea_aleatoria_con_criterio(pperiodo text, ppanel integer, ptareascandidatas cvp.tarea_puntos[])
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vx                double precision;
  vprob1            double precision;
  vprob2            double precision;
  vprobper          double precision;
  vprobpantar       double precision;
  vcriterio_elegido text;
  vtarea_elegida    integer;
  vperiodo          text;
  vencuestador      text;
  vorden            double precision;
  vrecenc           record;
  vrecpantar        record;
  rtp               cvp.tarea_puntos;
  vsuma             integer := 0;
  vr                double precision;

BEGIN
  --elijo el criterio
  vx=random();
  SELECT sup_aleat_prob1, sup_aleat_prob2, sup_aleat_prob_per, sup_aleat_prob_pantar
    INTO vprob1, vprob2, vprobper, vprobpantar
    FROM cvp.parametros;  
  IF vx < vprob1 THEN vcriterio_elegido = 'A';
    ELSIF vprob1 >= vx and vx <= vprob2 THEN vcriterio_elegido = 'B';
    ELSE vcriterio_elegido = 'C';
  END IF;
  RAISE NOTICE  'elegir_tarea_aleatoria_con_criterio criterio_elegido  % ', vcriterio_elegido;        

  FOREACH rtp IN ARRAY ptareascandidatas
  LOOP
      vsuma := vsuma + rtp.puntos;
  END LOOP;
  vx=random();       
  vr= vx*vsuma;
  
  CASE WHEN vcriterio_elegido= 'A' THEN --Equiprobable (todos los paneles-tarea tienen la misma probabilidad)
    --los ordeno por un número al azar y tomo el primero
    select r.periodo, tarea, encuestador, random() as orden INTO
        vperiodo, vtarea_elegida, vencuestador, vorden
    from cvp.reltar r left join cvp.periodos p on r.periodo = p.periodo 
    where p.ingresando = 'S' --and r.supervisor is null
    --y la tarea está entre las taras candidatas
    and array[(r.tarea,1)::cvp.tarea_puntos] <@ (ptareascandidatas)
    order by 4, periodo desc
    limit 1;
    RAISE NOTICE  'tarea  % esta en las tarea candidatas %', array[(vtarea_elegida,1)::cvp.tarea_puntos], ptareascandidatas;
  WHEN vcriterio_elegido= 'B' THEN --Pesado por tiempo que no se supervisó el encuestador
    --ordenar por supervisión del encuastador de la más vieja a la más nueva
    FOR vrecenc in
        SELECT r.tarea, r.encuestador, vfechaultsupencuestador 
        FROM cvp.reltar r 
          INNER JOIN cvp.relpan as c ON c.periodo= r.periodo AND c.panel=r.panel      
          LEFT JOIN (SELECT v.tarea, v.encuestador, max(CASE WHEN v.realizada='S' THEN p.fechasalida ELSE NULL END) vfechaultsupencuestador, MIN(p.fechasalida) vfechaprimerencuestador 
                        FROM cvp.reltar v   
                          JOIN cvp.relpan p ON p.periodo=v.periodo AND p.panel=v.panel --pk verificada
                          WHERE v.periodo > pinicio
                        GROUP by v.tarea, v.encuestador ) as b ON r.encuestador=b.encuestador 
        WHERE r.periodo=pperiodo AND r.panel=ppanel --and r.supervisor is null
        --y la tarea está entre las taras candidatas
        and array[(r.tarea,1)::cvp.tarea_puntos] <@ (ptareascandidatas)
        ORDER BY 3
    loop
      RAISE NOTICE  'tarea  % esta en las tarea candidatas %', array[(vrecenc.tarea,1)::cvp.tarea_puntos], ptareascandidatas;
      RAISE NOTICE  'Radom  % ProbPantar %', vx, vprobpantar;
      /*
      IF vx < vprobper THEN
         vtarea_elegida = vrecenc.tarea;
         EXIT;
      END IF;
      */
      IF vr >= 1 THEN
        vr= vr-1;
      ELSE
        vtarea_elegida= vrecenc.tarea;
        EXIT ;
      END IF;
 
          
   end loop;
  WHEN vcriterio_elegido= 'C' THEN --Pesado por tiempo que no se supervisó el panel-tarea
    --ordenar por la supervisión del panel-tarea de la más vieja a la más nueva
    FOR vrecpantar in
        SELECT r.tarea, r.encuestador, vfechaultsuperpaneltarea 
        FROM cvp.reltar r 
          INNER JOIN cvp.relpan as c ON c.periodo= r.periodo AND c.panel=r.panel      
          LEFT JOIN (SELECT r.tarea, MAX(CASE WHEN r.realizada='S' THEN fechasalida ELSE NULL END) vfechaultsuperpaneltarea, min(fechasalida) vfechaprimerpaneltarea
                       FROM cvp.reltar r
                         JOIN cvp.relpan p  ON  r.periodo=p.periodo and r.panel=p.panel
                       WHERE  r.panel=ppanel          
                       GROUP BY r.tarea ) as a ON r.tarea=a.tarea
        WHERE r.periodo=pperiodo AND r.panel=ppanel --and r.supervisor is null
        --y la tarea está entre las taras candidatas
        and array[(r.tarea,1)::cvp.tarea_puntos] <@ (ptareascandidatas)
        ORDER BY 3
    loop
       RAISE NOTICE  'Radom  % ProbPantar %', vx, vprobpantar;
       RAISE NOTICE  'tarea  % esta en las tarea candidatas %', array[(vrecpantar.tarea,1)::cvp.tarea_puntos], ptareascandidatas;
       /*
       IF vx < vprobpantar THEN
         vtarea_elegida = vrecpantar.tarea;
         EXIT;
       END IF;
       */
      IF vr >= 1 THEN
        vr= vr-1;
      ELSE
        vtarea_elegida= vrecpantar.tarea;
        EXIT ;
      END IF;
       
    end loop;
  END CASE;
  RAISE NOTICE  'elegir_tarea_aleatoria_con_criterio tarea_elegida  % ', vtarea_elegida;
  RETURN vtarea_elegida;
END;
$function$;
