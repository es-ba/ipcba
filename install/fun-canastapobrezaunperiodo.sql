CREATE OR REPLACE FUNCTION cvp.canastapobrezaunperiodo(pperiodo text, pcalculo integer)
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
declare
   vEmpezo     time;  
   vTermino    time;  
begin
set search_path = cvp, comun, public;   
vEmpezo:=clock_timestamp(); 

DELETE FROM calprodAgr WHERE periodo = pPeriodo and calculo = pCalculo and agrupacion = 'D';
DELETE FROM calgru WHERE periodo = pPeriodo and calculo = pCalculo and agrupacion = 'D';
DELETE FROM calhoggru WHERE periodo = pPeriodo and calculo = pCalculo and agrupacion = 'D';
DELETE FROM calhogsubtotales WHERE periodo = pPeriodo and calculo = pCalculo and agrupacion = 'D';

EXECUTE cal_copiar_CalProdAgr(pPeriodo, pCalculo, 'D');

execute calprod_valorizar(pPeriodo, pCalculo, 'D');
execute calgru_valorizar(pPeriodo, pCalculo, 'D');
execute calhog_valorizar(pPeriodo, pCalculo, 'D');
execute calhog_subtotalizar(pPeriodo, pCalculo, 'D');

vTermino:=clock_timestamp();  
  Raise Notice '%', 'Valorizacion canasta pobreza: EMPEZO '||cast(vEmpezo as text)||' TERMINO '||cast(vTermino as text)||' DEMORO '||(vTermino - vEmpezo);  
  return 'Valorizacion canasta pobreza completa en '||(vTermino - vEmpezo);
end;
$function$;
