CREATE OR REPLACE FUNCTION cvp.analyse_schema(pschemaname text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vtab RECORD;
BEGIN
/*
select cvp.analyse_schema('comun');
select cvp.analyse_schema('cvp');
select cvp.analyse_schema('his');
select cvp.analyse_schema('ipcba');
*/
  for vtab in (select t.relname::varchar AS table_name
                FROM pg_class t
                JOIN pg_namespace n ON n.oid = t.relnamespace
                WHERE t.relkind = 'r' and n.nspname::varchar = pschemaName
                order by 1)
  LOOP
    RAISE NOTICE 'ANALYZE verbose %.%', pschemaName, vtab.table_name;
    EXECUTE 'ANALYZE verbose '||pschemaName||'.'||vtab.table_name;
  end loop;
end;
$function$;
