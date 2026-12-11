CREATE OR REPLACE FUNCTION cvp.caldiv_cantreales_subir(pperiodo text, pcalculo integer)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE    
  vr RECORD; 
BEGIN  
SET search_path = cvp, comun, public;

for vr in
  SELECT DISTINCT d.periodo, d.calculo, d.producto, d.profundidad, d.division
      FROM  CalDiv c join  CalDiv d ON c.periodo=d.periodo AND c.calculo=d.calculo AND c.producto=d.producto AND c.divisionpadre=d.division
      WHERE c.periodo=pperiodo 
        AND c.calculo=pcalculo
      ORDER BY d.periodo, d.calculo, d.producto, d.profundidad DESC, d.division
Loop
    UPDATE CalDiv t
        SET CantRealesIncluidos= n_realesincluidos, CantRealesExcluidos= n_realesexcluidos 
        FROM (SELECT SUM(a.CantRealesIncluidos) n_realesincluidos, SUM(a.CantRealesExcluidos) n_realesexcluidos
              FROM  caldiv a  
              WHERE a.periodo=pperiodo AND a.calculo=pcalculo AND a.producto=vr.producto AND a.divisionpadre=vr.division
             ) as p           
        WHERE t.periodo=pperiodo AND t.calculo=pcalculo AND t.producto=vr.producto AND t.division=vr.division;
end loop;

END;
$function$;
