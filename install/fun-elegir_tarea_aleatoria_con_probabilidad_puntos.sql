CREATE OR REPLACE FUNCTION cvp.elegir_tarea_aleatoria_con_probabilidad_puntos(ptareaspuntos cvp.tarea_puntos[])
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vsuma integer := 0;
  rtp   cvp.tarea_puntos;
  r     double precision;
  x     double precision;
  tarea_elegida  integer;
BEGIN
  FOREACH rtp IN ARRAY ptareaspuntos
  LOOP
      vsuma := vsuma + rtp.puntos;
  END LOOP;
  x=random();       
  r= x*vsuma;
  FOREACH rtp IN ARRAY ptareaspuntos
    LOOP
       IF r>= rtp.puntos THEN
            r= r-rtp.puntos;
       ELSE
            tarea_elegida= rtp.tarea;
            EXIT ;
       END IF;
    END LOOP;
  --raise notice 'random %  suma %  R %', x, vsuma, r; 
  RETURN tarea_elegida;
END;
$function$;
