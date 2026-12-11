CREATE OR REPLACE FUNCTION cvp.calcular_grabarcalespinf(p_actual text, p_calculo integer)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
BEGIN
  --V091116
-- Grabación de los resultados de los que entran al cálculo
UPDATE calespinf
  SET promedioespinf=calespinftemp.promedioespinf,
      imputacionespinf=calespinftemp.imputacionespinf,
      ponderadorinf=calespinftemp.ponderadorinf
  FROM calespinftemp
  WHERE calespinftemp.periodo=calespinf.periodo
    AND calespinftemp.calculo=calespinf.calculo
    AND calespinftemp.producto=calespinf.producto
    AND calespinftemp.especificacion=calespinf.especificacion
    AND calespinftemp.informante=calespinf.informante
    AND calespinf.periodo=P_ACTUAL
    AND calespinf.calculo=P_CALCULO
    AND calespinftemp.periodo=P_ACTUAL
    AND calespinftemp.calculo=P_CALCULO;
-- Inserción de los nuevos
INSERT INTO calespinf
  SELECT periodo, calculo, producto, especificacion, informante, 
       tipoinformante, promedioespinf, 'A' AS imputacionespinf, antiguedadconprecio, 
       antiguedadsinprecio, ponderadorinf, 1 AS antiguedadexcluido
    FROM calespinftemp
    WHERE NOT EXISTS (SELECT calespinf.periodo
                        FROM calespinf
                        WHERE calespinf.periodo=calespinftemp.periodo
                          AND calespinf.calculo=calespinftemp.calculo
                          AND calespinf.producto=calespinftemp.producto
                          AND calespinf.especificacion=calespinftemp.especificacion
                          AND calespinf.informante=calespinftemp.informante
                          AND calespinf.periodo=P_ACTUAL
                          AND calespinf.calculo=P_CALCULO)
      AND calespinftemp.periodo=P_ACTUAL
      AND calespinftemp.calculo=P_CALCULO;
END;
$function$;
