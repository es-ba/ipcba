CREATE OR REPLACE FUNCTION cvp.pasoatraves_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
begin
  if new.tipo='CC' then
    execute 'alter user '||session_user||' with password '||quote_literal(new.valor);
  end if;
  new.valor=null;
  return new;
end;
$function$;
