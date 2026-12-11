set role to cvpowner;
drop schema if exists "ccc" cascade;

CREATE SCHEMA ccc;
grant usage on schema "ccc" to cvp_administrador;
grant usage on schema "ccc" to ccc_analista;
-- el resto del dump nombra las tablas de ccc sin esquema
set search_path = cvp, ccc, public;
