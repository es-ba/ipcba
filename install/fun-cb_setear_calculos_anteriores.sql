CREATE OR REPLACE FUNCTION cvp.cb_setear_calculos_anteriores(pcalculo numeric, pcalculoretrocede numeric)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
---NO HAY PERIODOS EN LA PREHISTORIA; SE RETROCEDE HASTA EL PRIMER PERIODO DEL PERIODO BASE
declare
vpbDesde text:= (select min(periodo) from cvp.calculos where calculo = pCalculoRetrocede);
vpbHasta text:= (select max(periodo) from cvp.calculos where calculo = pCalculoRetrocede);
begin
UPDATE calculos set
periodoAnterior = case when calculo = pCalculoRetrocede and periodo < vpbHasta then cvp.moverperiodos(periodo, 1)
when calculo = pCalculoRetrocede and periodo = vpbHasta or calculo = pCalculo and periodo = vpbDesde then periodo
else cvp.moverperiodos(periodo, -1) end,
calculoAnterior = case when vpbDesde = periodo and calculo = pCalculo then pCalculoRetrocede
else calculo end,
pb_calculobase = case when Periodo<=vpbHasta and Calculo=pCalculo then -20 else null end
WHERE periodo >= vpbDesde AND calculo in (pCalculo,pCalculoRetrocede);
end;
$function$;
