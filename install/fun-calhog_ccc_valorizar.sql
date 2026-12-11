CREATE OR REPLACE FUNCTION ccc.calhog_ccc_valorizar(pperiodo text, pcalculo integer, pagrupacion text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
 vmaxnivel integer;
 vhgru record;
 vhg RECORD;
BEGIN  

EXECUTE Cal_Mensajes(pPeriodo, pCalculo,'CalHog_ccc_Valorizar', pTipo:='comenzo'); 
--insercion en calhogpargru

INSERT INTO calhogpargru (periodo, calculo, hogar, agrupacion, grupo, CoefHogGru, monto_may_18, valorHogGru)
  (SELECT pPeriodo as Periodo, pcalculo as Calculo, hg.hogar, hg.agrupacion, hg.grupo, 
          sum(coeficiente * hg.cantidad) coefhoggru, 
          sum(coeficiente * hg.cantidad * COALESCE(pc.monto_promedio_may_18, p.monto_promedio_may_18)) monto_may_18,
          -- el producto de cuidados ya queda valorizado, en los pasos siguientes sólo se valorizan los que se mueven por coef_ajuste (c.indice/c_18.indice)
          sum(coeficiente * hg.cantidad * (
              CASE WHEN n.periodo IS NOT NULL and NOT pc.es_promedio THEN pc.horas_diarias*n.monto_mes_cuidado_valor_hora 
                   WHEN n.periodo IS NOT NULL and pc.es_promedio THEN pc.horas_diarias*n.monto_hora_promedio
                   ELSE NULL
              END))
     FROM hogpargru hg
     join parametros_ccc pc on hg.parametro = pc.parametro 
     JOIN agrupaciones_ccc a ON hg.agrupacion = a.agrupacion 
     LEFT JOIN productos_ccc p ON p.producto = hg.grupo
     LEFT JOIN novservdom n ON p.producto = n.producto and n.periodo = pPeriodo
   WHERE a.paravarioshogares
   GROUP BY periodo, calculo, hg.hogar, hg.agrupacion, hg.grupo
  );

-- sube por niveles
SELECT MAX(g.nivel) INTO vmaxnivel 
  FROM calhogpargru c, Grupos_CCC g
  WHERE c.periodo = pperiodo AND c.calculo = pcalculo AND c.agrupacion = g.agrupacion AND c.grupo = g.grupo AND c.agrupacion=pAgrupacion;
FOR i IN REVERSE vmaxnivel..1 LOOP
  INSERT INTO calhogpargru (periodo, calculo, hogar, agrupacion, grupo)
    (SELECT DISTINCT periodo, calculo, hogar, agrupacion, grupopadre
       FROM (SELECT c.*, g.grupopadre, g.nivel
               FROM calhogpargru c, Grupos_CCC g
               WHERE c.periodo = pperiodo AND c.calculo = pcalculo AND c.agrupacion = g.agrupacion AND c.grupo = g.grupo AND g.nivel = i AND c.agrupacion=pAgrupacion) AS x);
END LOOP;

 FOR vhgru IN --toma los grupos-Hoja de CalHogParGru
   SELECT h.periodo, h.calculo, h.Hogar, h.agrupacion, h.grupo, c.indice/c_18.indice as coef_ajuste, h.coefhoggru, h.monto_may_18 
     FROM calhogpargru h 
          INNER JOIN (SELECT agrupacion_b1112, string_agg(grupo_b1112, '-') as grupo_b1112, agrupacion_b21, string_agg(grupo_b21, '-') as grupo_b21, agrupacion, grupo  
                        FROM gruemp
                        GROUP BY agrupacion_b1112, agrupacion_b21, agrupacion, grupo) g ON g.grupo = h.grupo AND g.agrupacion = h.agrupacion  --PK verificada
          INNER JOIN calgru_ccc_empalme c ON c.grupo=g.grupo_b21 AND c.agrupacion = g.agrupacion_b21
                              AND c.agrupacion_b1112 = g.agrupacion_b1112 and c.grupo_b1112 = g.grupo_b1112
                              AND c.periodo = h.periodo AND c.calculo = h.calculo --PK verificada
          INNER JOIN cvp.parametros p on unicoregistro
          INNER JOIN calgru_ccc_empalme c_18 ON c_18.grupo=g.grupo_b21 AND c_18.agrupacion = g.agrupacion_b21
                              AND c_18.agrupacion_b1112 = g.agrupacion_b1112 and c_18.grupo_b1112 = g.grupo_b1112
                              AND c_18.periodo = p.periodo_ccc AND c_18.calculo = h.calculo --PK verificada
          --
     WHERE h.coefhoggru IS NOT NULL
       AND h.periodo = pperiodo 
       AND h.calculo = pcalculo
       AND h.agrupacion=pAgrupacion
 LOOP
   UPDATE calhogpargru x SET valorHogGru = vhgru.coef_ajuste * vhgru.monto_may_18
        --ver la cuenta para la valorización
     WHERE periodo = vhgru.periodo 
       AND calculo = vhgru.calculo 
       AND hogar = vhgru.Hogar 
       AND agrupacion = vhgru.agrupacion 
       AND grupo = vhgru.grupo;
 END LOOP;
 
 SELECT MAX(nivel) INTO vmaxnivel --para los niveles superiores
   FROM Grupos_ccc g 
        INNER JOIN calhogpargru h ON g.agrupacion = h.agrupacion AND g.grupo = h.grupo --FK verificada
   WHERE h.valorhoggru IS NOT NULL
       AND h.periodo = pperiodo 
       AND h.calculo = pcalculo
       AND h.agrupacion=pAgrupacion;
 IF vmaxnivel is not null THEN
     FOR i IN REVERSE vmaxnivel-1..0 LOOP
       FOR vhg IN 
         SELECT h.periodo, h.calculo, h.Hogar, h.agrupacion, h.grupo
           FROM Grupos_ccc g 
                INNER JOIN calhogpargru h ON g.agrupacion = h.agrupacion AND g.grupo = h.grupo --FK verificada
           WHERE g.nivel = i
             AND h.periodo = pperiodo 
             AND h.calculo = pcalculo
             AND h.ValorHogGru IS NULL
             AND h.agrupacion=pAgrupacion
       LOOP 
         UPDATE calhogpargru c SET valorhoggru = 
           (SELECT SUM(valorhoggru)
              FROM Grupos_ccc g
                  INNER JOIN calhogpargru h ON g.agrupacion = h.agrupacion AND g.grupo = h.grupo --FK verificada
              WHERE c.grupo = g.grupopadre
                AND c.periodo = h.periodo 
                AND c.calculo = h.calculo
                AND c.hogar = h.hogar
                AND c.agrupacion = h.agrupacion)
           WHERE periodo = vhg.periodo
             AND calculo = vhg.calculo
             AND hogar = vhg.hogar
             AND agrupacion = vhg.agrupacion
             AND grupo = vhg.grupo;       
       END LOOP;
     END LOOP;
 END IF;

EXECUTE Cal_Mensajes(pPeriodo, pCalculo,'CalHog_ccc_Valorizar', pTipo:='finalizo');  
END;
$function$;
