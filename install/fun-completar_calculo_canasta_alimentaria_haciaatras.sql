CREATE OR REPLACE FUNCTION cvp.completar_calculo_canasta_alimentaria_haciaatras()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE    
  vrec Record;
  vhgru Record;
  vhg  Record;
  vAgrupacion character varying(9);
  vPeriodo character varying(11);
  vcalculo integer;
BEGIN
vPeriodo = 'a2014m10';
vCalculo = 0;
vAgrupacion = 'B';
EXECUTE Cal_Mensajes(vPeriodo, vCalculo,'completar_calculo_canasta_alimentaria_haciaatras','comenzo');

--para los cuadros de canastas:
INSERT INTO cvp.cuadros (cuadro, descripcion, funcion, parametro1, periodo, nivel, grupo, agrupacion, encabezado, pie, ponercodigos, 
  agrupacion2, hogares, pie1, cantdecimales, desde, orden) 
  VALUES ('HC', 'Canastas de Consumo de la Ciudad de Buenos Aires', 'res_cuadro_matriz_canasta', 'Listado de Valorización de la Canasta', 'periodo',
  NULL, NULL, 'B', 'Cuadro HC||| IPCBA. Canastas de consumo de la Ciudad de Buenos Aires', 'Fuente: Dirección General de Estadística y Censos (Ministerio de Hacienda GCBA).', 
  NULL, NULL, NULL, '(**) Surge de dividir el valor mensual de la canasta por 30.|||(***) Dato provisorio.', NULL, NULL, NULL);
INSERT INTO cvp.cuadros_funciones (funcion, usa_parametro1, usa_periodo, usa_nivel, usa_grupo, usa_agrupacion, usa_ponercodigos, 
  usa_agrupacion2, usa_cuadro, usa_hogares, usa_cantdecimales, usa_desde, usa_orden) 
  VALUES ('res_cuadro_matriz_canasta', true, true, false, false, true, false, false, false, true, false, true, false);
UPDATE cvp.cuadros_funciones SET usa_ponercodigos = true where funcion = 'res_cuadro_matriz_canasta';
UPDATE cvp.cuadros SET ponercodigos = false where cuadro = 'HC';
--FIN para los cuadros de canastas

--Para los nuevos grupos de la canasta alimentaria:
delete from cvp.calhoggru where agrupacion = 'B' and grupo = 'A11';
delete from cvp.grupos where agrupacion = 'B' and grupo = 'A11';
--por las dudas, para recuperarlo:
--insert into cvp.grupos (agrupacion, grupo, grupopadre, nivel, esproducto, agrupacionorigen) VALUES ('B', 'A11', 'B11', 3, 'N', 'A');

insert into cvp.grupos (agrupacion, grupo, nombregrupo, grupopadre, nivel, esproducto) 
select 'B' as agrupacion, 'B'||substr(grupo,2,3) as grupo, nombregrupo, 'B'||substr(grupopadre,2,2) as grupopadre, nivel, esproducto 
from cvp.grupos where substr(grupo,2,3) between '111' and '119' and nivel = 3 and agrupacion = 'A';

insert into cvp.grupos (agrupacion, grupo, grupopadre, nivel, esproducto, agrupacionorigen) 
select 'B' as agrupacion, grupo, 'B'||substr(grupo,2,3) as grupopadre, 4::integer as nivel, esproducto, 'A' as agrupacionorigen 
from cvp.grupos where substr(grupo,2,3) between '111' and '119' and nivel = 3 and agrupacion = 'A';

delete from cvp.parhoggru where parametro='Nadeq' and agrupacion ='A' and grupo ='A11';
--por las dudas, para recuperarlo:
--insert into cvp.parhoggru values ('Nadeq','A','A11');
insert into cvp.parhoggru values ('Nadeq','A','A111');
insert into cvp.parhoggru values ('Nadeq','A','A112');
insert into cvp.parhoggru values ('Nadeq','A','A113');
insert into cvp.parhoggru values ('Nadeq','A','A114');
insert into cvp.parhoggru values ('Nadeq','A','A115');
insert into cvp.parhoggru values ('Nadeq','A','A116');
insert into cvp.parhoggru values ('Nadeq','A','A117');
insert into cvp.parhoggru values ('Nadeq','A','A118');
insert into cvp.parhoggru values ('Nadeq','A','A119');
--FIN Para los nuevos grupos de la canasta alimentaria

FOR vrec IN
   SELECT periodo 
    FROM cvp.calculos
    where calculo = 0 
    ORDER BY periodo 
LOOP
vPeriodo = vrec.periodo;
--PARTE CalGru
 --Se borra el grupo A11 agrupacion B porque se va a reemplazar por los grupos alimentarios de nivel 3
 DELETE FROM calgru 
   WHERE periodo = vPeriodo and calculo = vCalculo and agrupacion = 'B' and grupo = 'A11';  --pk verificada
   
 --se insertan los grupos alimentarios
 INSERT INTO CalGru(periodo, calculo, agrupacion, grupo, grupopadre, nivel, esproducto, ponderador)
      (SELECT vPeriodo, vCalculo, g.agrupacion, g.grupo, g.grupoPadre, g.nivel, g.esProducto, g.ponderador
         FROM Grupos g 
         WHERE g.agrupacion ='B' AND substr(grupo,2,3) between '111' and '119'); 

 --Como en Calgru_valorizar sólo para los grupos que se incorporan:
 --Hojas que no son producto y se construyen a partir de otra agrupacion       
 UPDATE CalGru cg SET ValorGru=cp.ValorGru
     FROM Calgru cp, Grupos g
     WHERE cg.periodo=vPeriodo AND cg.calculo=vCalculo AND cg.agrupacion= vAgrupacion AND cg.grupo=cp.grupo --PK verificada
       AND cp.periodo=cg.periodo AND cp.calculo=cg.calculo AND cp.agrupacion= g.agrupacionOrigen AND cp.grupo=cg.grupo--pk verificada
       AND cg.esproducto='N' AND g.agrupacionOrigen IS NOT NULL
       AND g.grupo=cg.grupo AND g.agrupacion=cg.Agrupacion --PK verificada
       AND substr(cg.grupo,2,3) between '111' and '119';
 -- GRUPOS 
 UPDATE CalGru cg SET ValorGru=SumValor
   FROM (SELECT ch.GrupoPadre, sum(ch.ValorGru) AS SumValor
           FROM CalGru ch
           WHERE ch.periodo=vPeriodo AND ch.calculo=vCalculo  AND ch.agrupacion=vAgrupacion
              AND substr(ch.grupo,2,3) between '111' and '119'           
           GROUP BY ch.GrupoPadre) ch
   WHERE cg.periodo=vPeriodo AND cg.calculo=vCalculo AND cg.agrupacion=vAgrupacion  AND cg.grupo=ch.grupoPadre -- PK verificada
     AND cg.nivel=3 AND cg.esproducto='N';
--FIN como en Calgru_valorizar sólo para los grupos que se incorporan
--variacion en calgru
  UPDATE CalGru c
    SET variacion=CASE WHEN c0.valorgru=0 THEN null ELSE round((c.valorgru/c0.valorgru*100-100)::decimal,1) END
    FROM CalGru c0,
         Calculos p   
    WHERE p.periodo=vPeriodo AND p.calculo=vCalculo --Pk verificada
      AND c.periodo=p.periodo AND c.calculo=p.calculo AND c.agrupacion=vAgrupacion AND substr(c.grupo,2,3) between '111' and '119'
      AND c0.periodo=p.periodoAnterior AND c0.calculo=p.calculoAnterior AND c0.agrupacion=c.agrupacion AND c0.grupo=c.grupo; --Pk verificada
--FIN variacion en calgru
--FIN PARTE CalGru

--PARTE CalHogGru
 vAgrupacion = 'A';
 UPDATE CalHogGru SET CoefHogGru = null 
   WHERE periodo = vPeriodo AND calculo = vCalculo AND agrupacion = vAgrupacion AND grupo = 'A11'; 
 INSERT INTO CalHogGru (periodo, calculo,hogar, agrupacion, grupo, CoefHogGru)
  (SELECT vPeriodo as Periodo, vCalculo as Calculo, Hogar, g.Agrupacion, g.Grupo
         , CASE WHEN MIN(COALESCE(ABS(CoefHogPar)))>0 THEN EXP(SUM(LN(NULLIF(CoefHogPar,0)))) ELSE 0 END AS CoefHogGru
     FROM hogpar h JOIN parhoggru g ON h.parametro = g.parametro  AND g.agrupacion=vAgrupacion
          INNER JOIN agrupaciones a ON g.agrupacion=a.agrupacion --PK verificada
     WHERE a.paraVariosHogares AND substr(g.grupo,2,3) between '111' and '119'
     GROUP BY Hogar, g.Agrupacion, g.Grupo
     ORDER BY Hogar, g.Agrupacion, g.Grupo);
-- inserto los coeficientes que están marcados con AgrupacionOrigen en Grupos.
vAgrupacion = 'B';
 INSERT INTO CalHogGru (periodo, calculo,hogar, agrupacion, grupo, CoefHogGru)
   (SELECT cg.Periodo, cg.Calculo, cg.Hogar, g.Agrupacion, cg.Grupo, cg.CoefHogGru
      FROM CalHogGru cg 
           INNER JOIN grupos g ON g.grupo=cg.grupo AND cg.agrupacion=g.AgrupacionOrigen --PK verificada
           INNER JOIN agrupaciones a ON g.agrupacion=a.agrupacion --PK verificada
      WHERE a.paraVariosHogares AND substr(g.grupo,2,3) between '111' and '119'
        AND cg.Periodo=vPeriodo AND cg.Calculo=vCalculo  AND g.Agrupacion=vAgrupacion
      ORDER BY cg.Hogar, g.Agrupacion, cg.Grupo);
-- sube por niveles
 INSERT INTO CalHogGru (periodo, calculo, hogar, agrupacion, grupo)
   (SELECT DISTINCT periodo, calculo, hogar, agrupacion, grupopadre
      FROM (SELECT c.*, g.grupopadre, g.nivel
              FROM CalHogGru c, Grupos g
              WHERE c.periodo = vPeriodo AND c.calculo = vCalculo AND c.agrupacion = g.agrupacion AND c.grupo = g.grupo 
                AND g.nivel = 4 AND c.agrupacion=vAgrupacion  AND substr(g.grupo,2,3) between '111' and '119') AS x);

 FOR vhgru IN --toma los grupos-Hoja de CalHogGru
   SELECT h.periodo, h.calculo, h.Hogar, h.agrupacion, h.grupo, c.valorgru, h.coefhoggru, g.agrupacionOrigen 
     FROM CalHogGru h 
          INNER JOIN Grupos g ON g.grupo = h.grupo AND g.agrupacion=h.agrupacion  --PK verificada
          INNER JOIN CalGru c ON c.grupo=g.grupo AND c.agrupacion = COALESCE(g.agrupacionOrigen,g.agrupacion) 
                              AND c.periodo = h.periodo AND c.calculo = h.calculo --PK verificada
     WHERE h.coefhoggru IS NOT NULL
       AND h.periodo = vPeriodo 
       AND h.calculo = vCalculo
       AND h.agrupacion in ('A', 'B')
       AND substr(g.grupo,2,3) between '111' and '119'
 LOOP
   UPDATE CalHogGru x SET valorHogGru = 
        CASE WHEN vhgru.agrupacionOrigen IS NULL THEN vhgru.valorGru * vhgru.coefHogGru 
            ELSE (SELECT valorHogGru 
                    FROM CalHogGru z 
                    WHERE z.periodo=x.periodo AND z.calculo=x.calculo 
                      AND z.agrupacion=vhgru.AgrupacionOrigen AND z.grupo=x.grupo AND z.hogar=x.hogar)
        END
     WHERE periodo = vhgru.periodo 
       AND calculo = vhgru.calculo 
       AND hogar = vhgru.Hogar 
       AND agrupacion = vhgru.agrupacion 
       AND grupo = vhgru.grupo;
 END LOOP;
 FOR vhg IN 
    SELECT h.periodo, h.calculo, h.Hogar, h.agrupacion, h.grupo
     FROM Grupos g 
      INNER JOIN CalHogGru h ON g.agrupacion = h.agrupacion AND g.grupo = h.grupo --FK verificada
      WHERE g.nivel = 3
        AND h.periodo = vPeriodo 
        AND h.calculo = vCalculo
        AND h.ValorHogGru IS NULL
        AND h.agrupacion=vAgrupacion
    LOOP 
      UPDATE CalHogGru c SET valorhoggru = 
        (SELECT SUM(valorhoggru)
           FROM Grupos g
               INNER JOIN CalHogGru h ON g.agrupacion = h.agrupacion AND g.grupo = h.grupo --FK verificada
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
--FIN PARTE CalHogGru
END LOOP;
EXECUTE Cal_Mensajes(vPeriodo, vCalculo,'completar_calculo_canasta_alimentaria_haciaatras','finalizo');     
END;
$function$;
