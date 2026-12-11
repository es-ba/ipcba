CREATE OR REPLACE FUNCTION cvp.completar_bebidas()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE    
  vhgru Record;
  vhg  Record;
  vAgrupacion character varying(9);
  vPeriodo character varying(11);
  vcalculo integer;
BEGIN
vAgrupacion = 'A';
vcalculo = 0;
 FOR vhg IN 
    SELECT *
     FROM calHogGru c 
      WHERE c.calculo = vCalculo
        AND c.agrupacion = vAgrupacion
        AND c.grupo in ('A117','A118')
        AND c.valorhoggru is not null
    LOOP 
      UPDATE CalHogGru h SET valorhoggru = vhg.valorhoggru
        WHERE h.periodo = vhg.periodo
          AND h.calculo = vhg.calculo
          AND h.hogar = vhg.hogar
          AND h.agrupacion = 'B'
          AND h.grupo = vhg.grupo   
          AND h.ValorHogGru IS NULL;
      UPDATE CalHogGru h SET valorhoggru = vhg.valorhoggru
        WHERE h.periodo = vhg.periodo
          AND h.calculo = vhg.calculo
          AND h.hogar = vhg.hogar
          AND h.agrupacion = 'B'
          AND h.grupo = 'B' || substr(vhg.grupo,2,3)   
          AND h.ValorHogGru IS NULL;
          
    END LOOP;
END;
$function$;
