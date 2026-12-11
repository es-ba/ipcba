CREATE OR REPLACE FUNCTION cvp.completar_ponderadoresz()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE  
 vmaxniv integer;
 vEmpezo  time:=clock_timestamp();
 vTermino time;
BEGIN 
SELECT MAX(nivel) INTO vmaxniv
  FROM cvp.grupos
  WHERE agrupacion='Z';
FOR i IN REVERSE vmaxniv-1..0 LOOP

UPDATE cvp.grupos g SET ponderador=
  (SELECT  SUM(g2.ponderador)  
     FROM  cvp.grupos g2
     WHERE  g2.grupopadre=g.grupo  AND g2.agrupacion=g.agrupacion 
     GROUP BY g2.grupopadre)  
  WHERE g.agrupacion='Z' AND g.nivel=i;     

END LOOP ;

vTermino:=clock_timestamp();
raise notice '%',' Completar_ponderadoresZ: Empezo '||cast(vEmpezo as text)||' termino '||cast(vTermino as text)||' demoro '||(vTermino - vEmpezo);
END;
$function$;
