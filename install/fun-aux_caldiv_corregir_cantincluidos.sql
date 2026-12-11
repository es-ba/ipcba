CREATE OR REPLACE FUNCTION cvp.aux_caldiv_corregir_cantincluidos(pperiodo text, pcalculo integer)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE    
  vr RECORD; 
BEGIN  
execute Cal_Mensajes(pPeriodo, pCalculo,'aux_CalDiv_corregir_cantIncuidos','comenzo');
  UPDATE cvp.caldiv a
    SET cantincluidos= b.incluidos
    FROM (select periodo, calculo, producto, division, COUNT(CASE WHEN antiguedadIncluido>0 THEN 1 ELSE NULL END) incluidos
            FROM cvp.calobs 
            WHERE periodo= pperiodo and calculo=pcalculo
               AND promobs>0
            GROUP BY periodo, calculo, producto, division
          ) as b
    WHERE a.periodo=pperiodo
        and a.calculo=pcalculo
        and a.periodo= b.periodo
        and a.calculo=b.calculo
        and a.producto=b.producto
        and a.division=b.division
        and a.cantincluidos is distinct from b.incluidos;

for vr in
  SELECT DISTINCT d.periodo, d.calculo, d.producto, d.profundidad, d.division
      FROM  CalDiv c join  CalDiv d ON c.periodo=d.periodo AND c.calculo=d.calculo AND c.producto=d.producto AND c.divisionpadre=d.division
      WHERE c.periodo=pperiodo 
        AND c.calculo=pcalculo
      ORDER BY d.periodo, d.calculo, d.producto, d.profundidad DESC, d.division
Loop
    UPDATE CalDiv t
        SET CantIncluidos= n_incluidos
        FROM ( SELECT SUM(a.CantIncluidos) n_incluidos
                 FROM  caldiv a  
                 WHERE a.periodo=pperiodo AND a.calculo=pcalculo AND a.producto=vr.producto AND a.divisionpadre=vr.division
              ) as p           
        WHERE t.periodo=pperiodo AND t.calculo=pcalculo AND t.producto=vr.producto AND t.division=vr.division 
             and t.cantincluidos is distinct from p.n_incluidos;
end loop;
execute Cal_Mensajes(pPeriodo, pCalculo,'aux_CalDiv_corregir_cantIncluidos','finalizo');   
END;
$function$;
