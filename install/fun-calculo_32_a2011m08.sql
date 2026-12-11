CREATE OR REPLACE FUNCTION cvp.calculo_32_a2011m08()
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
declare
  vEmpezo     time;  
  vTermino    time;  
  vDummy text;
  vLoop integer:= 0;
  vPerCalculo record;
  cPerCalculo cursor for
    SELECT * 
      FROM Calculos 
      WHERE calculo between -3 and -2
      ORDER BY calculo, case when calculo=-2 then periodo else null end,
               case when calculo=-3 then periodo else null end desc;      
               
begin
  vEmpezo:=clock_timestamp(); 
  for vPerCalculo in cPerCalculo loop
    raise notice 'Borrando calculo % %',vPerCalculo.periodo,vPerCalculo.calculo;
    SELECT Calculo_Borrar(vPerCalculo.periodo,vPerCalculo.calculo)
      into vDummy;
    raise notice 'Termino de Borrar calculo % %',vPerCalculo.periodo,vPerCalculo.calculo;
  end loop;
  
  for vPerCalculo in cPerCalculo loop
    raise notice 'Comenzando calculo % %',vPerCalculo.periodo,vPerCalculo.calculo;
    select CalcularUnPeriodo(vPerCalculo.periodo,vPerCalculo.calculo)
      into vDummy;
    raise notice 'PAP PER BASE 1';
    vloop := vloop +1;
    if vloop>20 then
      exit ;
    end if;
   
  end loop;
  vTermino:=clock_timestamp();  
  Raise Notice '%', 'Calculo_32_a2011m08: EMPEZO '||cast(vEmpezo as text)||' TERMINO '||cast(vTermino as text)||' DEMORO '||(vTermino - vEmpezo);  
  return 'Periodo -3-2 a2011m08 finalizado'||(vTermino - vEmpezo);
end;
$function$;
