CREATE OR REPLACE FUNCTION cvp.generarordenparaformulario()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
declare
  vorden integer;
  vforprod RECORD;
begin
  FOR vforprod IN
  select formulario, producto 
  from cvp.forprod
  order by formulario, producto
  LOOP
    select max(orden) INTO vorden from cvp.forprod where formulario = vforprod.formulario;
    if vorden is null then 
      vorden = 0;
    end if;
    UPDATE cvp.forprod set orden = vorden + 1 where formulario = vforprod.formulario and producto = vforprod.producto;    
  END LOOP;
end;
$function$;
