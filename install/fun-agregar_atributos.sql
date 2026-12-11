CREATE OR REPLACE FUNCTION cvp.agregar_atributos(pproducto text, patributo integer, pvalor text, pperiododesde text, pperiodohasta text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE    
  vEmpezo  time:=clock_timestamp();
  vTermino time; 
  vnormalizable varchar(1);
BEGIN
perform VoyPor('Agregar_Atributos');
raise notice 'Atributos a agregar de producto % ', pProducto;

     INSERT INTO cvp.relatr (periodo, informante, visita, producto, observacion,  atributo, valor)
     SELECT                  p.periodo,p.informante,p.visita,p.producto,p.observacion,pAtributo, pValor
       FROM cvp.relpre p
       LEFT JOIN  cvp.relatr a ON  p.periodo=a.periodo AND p.informante=a.informante 
                            AND p.visita=a.visita AND p.producto=a.producto 
                            AND p.observacion=a.observacion 
                            AND a.atributo=pAtributo  
       WHERE a.periodo IS NULL AND p.producto=pProducto AND p.periodo BETWEEN pPeriododesde AND pPeriodohasta
       ORDER BY p.periodo, p.informante, p.visita, p.producto, p.observacion;
 
 
perform VoyPor('Agregar_Atributos');

vTermino:=clock_timestamp();
raise notice '%','Agregar_Atributos: Empezo '||cast(vEmpezo as text)||' termino '||cast(vTermino as text)||' demoro '||(vTermino - vEmpezo);
END;
$function$;
