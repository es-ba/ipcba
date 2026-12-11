CREATE OR REPLACE FUNCTION cvp.distanciaperiodos(deperiodo text, aperiodo text)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
--Retorna la cantidad de meses entre 2 periodos
declare
  DPeriodo date;
  HastaPeriodo date;
  CantPeriodos integer;
begin
DPeriodo := substr(deperiodo,2,4)||'-'||substr(deperiodo,7,2)||'-01' as date; --primer día del periodo deperiodo
HastaPeriodo := substr(aperiodo,2,4)||'-'||substr(aperiodo,7,2)||'-01' as date; --primer día del periodo aperiodo

CantPeriodos:= (DATE_PART('year', DPeriodo::date) - DATE_PART('year', HastaPeriodo::date)) * 12 +
               (DATE_PART('month', DPeriodo::date) - DATE_PART('month', HastaPeriodo::date));
return CantPeriodos;
end;
$function$;
