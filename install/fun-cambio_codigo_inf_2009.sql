CREATE OR REPLACE FUNCTION cvp.cambio_codigo_inf_2009(pinfo numeric, plocal numeric)
 RETURNS integer
 LANGUAGE plpgsql
 IMMUTABLE
AS $function$
declare 
  vCodigo text:=substr(pInfo::text,1);
begin
  while substr(vCodigo,1,1)='9' and length(vCodigo)>1 loop
    vCodigo:=substr(vCodigo,2);
  end loop;
  if pLocal>9 then
    vCodigo:=vCodigo||pLocal::text;
  elseif pLocal<>1 then
    vCodigo:=vCodigo||'0'||pLocal::text;
  end if;
  -- /*
  while length(vCodigo)>6 loop
    vCodigo:=substr(vCodigo,2);
  end loop;
  -- */
  return vCodigo::integer;
end;
$function$;
