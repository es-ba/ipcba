set role to postgres;
-- los roles son compartidos por todas las bases del servidor: se crean sólo si faltan y nunca se borran
do $do$
declare
  v_rol text;
begin
  foreach v_rol in array array['cvp_usuarios','cvp_recepcionista','cvp_personal','cvp_analistas','cvp_administrador','cvp_coordinacion','ccc_analista'] loop
    if not exists (select 1 from pg_roles where rolname = v_rol) then
      execute format('create role %I', v_rol);
    end if;
  end loop;
end;
$do$;

GRANT cvp_usuarios TO cvp_analistas;
GRANT cvp_analistas TO cvp_administrador;
GRANT cvp_administrador TO cvp_coordinacion;
set role to cvpowner;