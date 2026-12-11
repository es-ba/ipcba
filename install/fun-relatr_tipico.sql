CREATE OR REPLACE FUNCTION cvp.relatr_tipico(p_periodo text, p_producto text, p_atributo integer)
 RETURNS SETOF cvp.relatr_tipico_type
 LANGUAGE sql
AS $function$
/*
CREATE TYPE relatr_tipico_type AS (
	valor text,
	frecuencia bigint,
	frec_ant bigint,
	obs text
);
*/
   select ra.valor, 
          count(case when ra.periodo=p_periodo then 1 else null end) as frecuencia,
          count(case when ra.periodo=p_periodo then null else 1 end) as frec_ant,
          case when a.escantidad='S' then 
               case when 
               (ra.valor::decimal<pa.rangodesde and pa.normalizable = 'S' and pa.tiponormalizacion = 'Normal' and ra.valor::decimal<> pa.valornormal) or 
               (ra.valor::decimal>pa.rangohasta and pa.normalizable = 'S' and pa.tiponormalizacion = 'Normal' and ra.valor::decimal<> pa.valornormal) 
               then '✘ fuera de rango' else null end
          else null end as obs
     from relatr ra inner join prodatr pa on pa.atributo=ra.atributo and pa.producto=ra.producto
          inner join atributos a on a.atributo=ra.atributo
     where ra.producto = p_producto and ra.atributo = p_atributo 
       and (ra.periodo = p_periodo or ra.periodo=(select periodoanterior from periodos where periodo=p_periodo))
       and ra.valor is not null
     group by ra.valor, pa.rangodesde, pa.rangohasta, a.escantidad, pa.normalizable, pa.tiponormalizacion, pa.valornormal ;
$function$;
