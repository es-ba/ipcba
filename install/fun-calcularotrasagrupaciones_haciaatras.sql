CREATE OR REPLACE FUNCTION cvp.calcularotrasagrupaciones_haciaatras()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vperiodos RECORD;
  vEmpezo  time:=clock_timestamp();
  vTermino time; 
  curAgrup CURSOR FOR 
    SELECT  a.agrupacion 
      FROM agrupaciones a ;
  vagrup RECORD;  
BEGIN
  FOR vperiodos IN 
    SELECT c.periodo, c.calculo, cd.agrupacionPrincipal
      FROM calculos c inner join calculos_def cd on c.calculo=cd.calculo
      ORDER BY calculo,
        case when calculo =-1 then -1* to_number(substr(periodo,2,4)||substr(periodo,7,2),'999999') else to_number(substr(periodo,2,4)||substr(periodo,7,2),'999999') end LOOP
    for vagrup in curAgrup loop
      IF vagrup.agrupacion <> vperiodos.agrupacionPrincipal THEN
        raise notice 'Periodo % - Calculo% - Agrupacion % ', vperiodos.periodo, vperiodos.calculo, vagrup.agrupacion::character varying(1);      
        INSERT INTO CalGru(periodo, calculo, agrupacion, grupo, grupopadre, nivel, esproducto)
          (SELECT         vperiodos.periodo, vperiodos.Calculo, g.agrupacion, g.grupo, g.grupoPadre, g.nivel, g.esProducto
             FROM Grupos  g 
             WHERE g.agrupacion= vagrup.agrupacion
          ); 
        execute CalGru_Valorizar_Otro(vperiodos.periodo, vperiodos.Calculo, vagrup.agrupacion);
        execute CalGru_info_Otro(vperiodos.periodo, vperiodos.Calculo, vagrup.agrupacion);
      END IF;  
    end loop; 
  END LOOP;  
  vTermino:=clock_timestamp();
  raise notice '%','calcularOtrasAgrupaciones_haciaAtras: Empezo '||cast(vEmpezo as text)||' termino '||cast(vTermino as text)||' demoro '||(vTermino - vEmpezo);
 END;
$function$;
