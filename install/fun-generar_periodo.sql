CREATE OR REPLACE FUNCTION cvp.generar_periodo(pperiodo text, pfechageneracionperiodo timestamp without time zone)
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
BEGIN
  INSERT INTO cvp.bitacora (que) VALUES ('nueva generacion periodo '||pPeriodo||' g:'||pFechaGeneracionPeriodo);
  INSERT INTO cvp.relpan(periodo,panel,PeriodoParaPanelRotativo)
    SELECT p.periodo, r_1.panel,p.periodoanterior
      FROM cvp.relpan r_1 INNER JOIN cvp.periodos p ON r_1.periodo=p.periodoanterior
        LEFT JOIN cvp.relpan r ON r.periodo=p.periodo AND r.panel=r_1.panel 
      WHERE p.periodo=pPeriodo
        AND r.periodo IS NULL;        
  INSERT INTO cvp.relmon(periodo, moneda, valor_pesos)
    SELECT pPeriodo,m.moneda, CASE WHEN m.es_nacional THEN 1 ELSE null END
      FROM cvp.monedas m     
        LEFT JOIN cvp.relmon x ON x.periodo=pPeriodo AND x.moneda=m.moneda 
      WHERE x.periodo is null; 
  RETURN NULL;
END
$function$;
