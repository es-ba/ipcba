CREATE OR REPLACE FUNCTION cvp.adaptarestructura(p_version_commit_desde numeric, p_sentencias text)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
declare 
  vVersionActual numeric;
begin
  if p_sentencias='primera_vez' then
    begin
      alter table parametros add column estructuraVersionCommit numeric;
      update parametros set estructuraVersionCommit=506 where unicoregistro;
    exception
      when duplicate_column then
        raise notice 'La columna estructuraVersionCommit ya habia sido creada con anterioridad';
    end;
  else
    select estructuraVersionCommit
      into vVersionActual
      from parametros
      where unicoRegistro;
    if p_version_commit_desde>vVersionActual then
      execute p_sentencias;
      update parametros set estructuraVersionCommit=p_version_commit_desde where unicoregistro;
    end if;
  end if;
end;
$function$;
