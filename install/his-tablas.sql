-- modi_trg copia la fila completa por posición: las columnas de his tienen que seguir el orden de la tabla de origen

drop table if exists his.relpan;
create table his.relpan as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.relpan with no data;
alter table his.relpan alter column "periodo" set not null;
alter table his.relpan alter column "panel" set not null;
grant select on table his.relpan to cvp_administrador;

drop table if exists his.relvis;
create table his.relvis as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.relvis with no data;
alter table his.relvis alter column "periodo" set not null;
alter table his.relvis alter column "informante" set not null;
alter table his.relvis alter column "formulario" set not null;
alter table his.relvis alter column "panel" set not null;
alter table his.relvis alter column "tarea" set not null;
alter table his.relvis alter column "visita" set not null;
alter table his.relvis alter column "ultimavisita" set not null;
alter table his.relvis alter column "preciosgenerados" set not null;
ALTER TABLE his.relvis ALTER COLUMN preciosgenerados SET DEFAULT false;
ALTER TABLE his.relvis ALTER COLUMN ultimavisita SET DEFAULT 1;
ALTER TABLE his.relvis ALTER COLUMN verificado_rec SET DEFAULT 'N'::character varying;
ALTER TABLE his.relvis ALTER COLUMN visita SET DEFAULT 1;
grant select on table his.relvis to cvp_administrador;

drop table if exists his.relpre;
create table his.relpre as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.relpre with no data;
alter table his.relpre alter column "periodo" set not null;
alter table his.relpre alter column "producto" set not null;
alter table his.relpre alter column "observacion" set not null;
alter table his.relpre alter column "informante" set not null;
alter table his.relpre alter column "formulario" set not null;
alter table his.relpre alter column "visita" set not null;
ALTER TABLE his.relpre ALTER COLUMN "esvisiblecomentarioendm" SET DEFAULT false;
ALTER TABLE his.relpre ALTER COLUMN "visita" SET DEFAULT 1;
grant select on table his.relpre to cvp_administrador;

drop table if exists his.relatr;
create table his.relatr as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.relatr with no data;
alter table his.relatr alter column "periodo" set not null;
alter table his.relatr alter column "producto" set not null;
alter table his.relatr alter column "observacion" set not null;
alter table his.relatr alter column "informante" set not null;
alter table his.relatr alter column "atributo" set not null;
alter table his.relatr alter column "visita" set not null;
ALTER TABLE his.relatr ALTER COLUMN "visita" SET DEFAULT 1;
grant select on table his.relatr to cvp_administrador;

drop table if exists his.novobs;
create table his.novobs as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.novobs with no data;
alter table his.novobs alter column "periodo" set not null;
alter table his.novobs alter column "calculo" set not null;
alter table his.novobs alter column "producto" set not null;
alter table his.novobs alter column "informante" set not null;
alter table his.novobs alter column "observacion" set not null;
alter table his.novobs alter column "revisar_recep" SET DEFAULT false;
grant select on table his.novobs to cvp_administrador;

drop table if exists his.novprod;
create table his.novprod as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.novprod with no data;
alter table his.novprod alter column "periodo" set not null;
alter table his.novprod alter column "calculo" set not null;
alter table his.novprod alter column "producto" set not null;
alter table his.novprod alter column "promedioext" set not null;
grant select on table his.novprod to cvp_administrador;

drop table if exists his.novpre;
create table his.novpre as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.novpre with no data;
alter table his.novpre alter column "periodo" set not null;
alter table his.novpre alter column "producto" set not null;
alter table his.novpre alter column "observacion" set not null;
alter table his.novpre alter column "informante" set not null;
alter table his.novpre alter column "visita" set not null;
alter table his.novpre alter column "confirma" set not null;
ALTER TABLE his.novpre ALTER COLUMN "revisar_recep" SET DEFAULT false;
ALTER TABLE his.novpre ALTER COLUMN "visita" SET DEFAULT 1;
grant select on table his.novpre to cvp_administrador;

drop table if exists his.relsup;
create table his.relsup as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.relsup with no data;
alter table his.relsup alter column "periodo" set not null;
alter table his.relsup alter column "panel" set not null;
alter table his.relsup alter column "supervisor" set not null;
grant select on table his.relsup to cvp_administrador;

drop table if exists his.reltar;
create table his.reltar ("nue_usu" character varying(30), "nue_ope" character varying(1), "periodo" character varying(11) not null, "panel" integer not null, "tarea" integer not null, "supervisor" character varying(10), "encuestador" character varying(10), "realizada" cvp.sino_dom, "resultado" text, "observaciones" text, "puntos" integer, "modi_usu" character varying(30), "modi_fec" timestamp without time zone, "modi_ope" character varying(1), "cargado" timestamp without time zone, "descargado" timestamp without time zone, "vencimiento_sincronizacion" timestamp without time zone, "id_instalacion" integer, "vencimiento_sincronizacion2" timestamp without time zone, "archivo_manifiesto" text, "archivo_estructura" text, "archivo_hdr" text, "datos_descarga" jsonb, "fechasalidadesde" date, "fechasalidahasta" date, "archivo_cache" text, "modalidad" text, "fecha_backup" timestamp without time zone, "visiblepararelevamiento" cvp.sino_dom);
grant select on table his.reltar to cvp_administrador;

drop table if exists his.relmon;
create table his.relmon as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.relmon with no data;
alter table his.relmon alter column "periodo" set not null;
alter table his.relmon alter column "moneda" set not null;
grant select on table his.relmon to cvp_administrador;

drop table if exists his.relenc;
create table his.relenc as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.relenc with no data;
alter table his.relenc alter column "periodo" set not null;
alter table his.relenc alter column "panel" set not null;
alter table his.relenc alter column "tarea" set not null;
alter table his.relenc alter column "encuestador" set not null;
grant select on table his.relenc to cvp_administrador;

drop table if exists his.prerep;
create table his.prerep as select null::character varying(30) as nue_usu, null::character varying(1) as nue_ope, * from cvp.prerep with no data;
alter table his.prerep alter column "periodo" set not null;
alter table his.prerep alter column "producto" set not null;
alter table his.prerep alter column "informante" set not null;
grant select on table his.prerep to cvp_administrador;

drop table if exists his.relinf;
create table his.relinf ("nue_usu" character varying(30), "nue_ope" character varying(1), "periodo" character varying(11) not null, "informante" integer not null, "visita" integer not null, "observaciones" text, "modi_usu" character varying(30), "modi_fec" timestamp without time zone, "modi_ope" character varying(1), "panel" integer, "tarea" integer, "fechasalidadesde" date, "fechasalidahasta" date, "observaciones_campo" text, "codobservaciones" text, "recuperos" text);
grant select on table his.relinf to cvp_administrador;

drop table if exists his.relpantarinf;
create table his.relpantarinf ("nue_usu" character varying(30), "nue_ope" character varying(1), "periodo" character varying(11), "informante" integer, "visita" integer, "panel" integer, "tarea" integer, "observaciones" text, "modi_usu" character varying(30), "modi_fec" timestamp without time zone, "modi_ope" character varying(1), "fechasalidadesde" date, "fechasalidahasta" date, "observaciones_campo" text, "codobservaciones" text, "recuperos" text, "token_relevamiento_backup" text, "encuestador_backup" text, "fecha_backup" timestamp without time zone);
grant select on table his.relpantarinf to cvp_administrador;
