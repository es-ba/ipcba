CREATE OR REPLACE FUNCTION cvp.proximonumeroinformante() RETURNS integer
    LANGUAGE plpgsql
    AS $$
declare
  vRta integer;
begin
  select case when anterior<100 then 100 else anterior+1 end
    into vRta
    from (
          select i.informante, 
                 (select a.informante from cvp.informantes a where a.informante<i.informante order by a.informante desc limit 1) as anterior
            from cvp.informantes i) x
      where informante-anterior>1
        and informante>100
      order by informante;	  
  return vRta;
end;
$$;
