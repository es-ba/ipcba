ALTER TABLE cvp.formulariosimportados SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_formulariosimportados_trg() SET SCHEMA mant;

ALTER TABLE cvp.locks SET SCHEMA mant;

ALTER TABLE cvp.novespinf SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_novespinf_trg SET SCHEMA mant;

ALTER TABLE cvp.novext SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_novext_trg SET SCHEMA mant;

ALTER TABLE cvp.pasoatraves SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_pasoatraves_trg SET SCHEMA mant;
ALTER FUNCTION cvp.pasoatraves_trg SET SCHEMA mant;

ALTER TABLE cvp.personalmigtemp SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_personalmigtemp_trg() SET SCHEMA mant;

ALTER TABLE cvp.variedades SET SCHEMA mant;
ALTER FUNCTION cvp.hisc_variedades_trg SET SCHEMA mant;

--------------------Adaptaciones
ALTER FUNCTION cvp.actualizar_esquema_expo(text) OWNER TO cvpowner;

CREATE OR REPLACE FUNCTION cvp.cb_cambiar_codigos(IN plote text,IN pproducto text DEFAULT NULL::text,IN pclasificacionnueva boolean DEFAULT  true)
    RETURNS void
    LANGUAGE 'plpgsql'
    VOLATILE SECURITY DEFINER
    PARALLEL UNSAFE
    COST 100
    
AS $BODY$
declare
  vcomenzo timestamp without time zone;
  vtermino timestamp without time zone;
  vcantproductos integer := 0;
  vListaProductos record;
  cListaProductos cursor for
    select * from 
	(select  p.producto as productoOrigen,
	         p.nombreproducto as nombreproductoOrigen,
	         case when pclasificacionNueva then pp.producto2022       else pp.producto            end as productoDestino, 
		     case when pclasificacionNueva then pp.nombreproducto2022 else p.nombreproducto      end as nombreproductoDestino , 
		     case when pProducto is null then true 
	           when pProducto is not null and p.producto = pProducto then true
			   else false
		     end as filtro, noipc
        from productos p, prodprod2022 pp 
	    where p.producto = pp.producto or p.producto = pp.producto2022
	) Q
    where filtro and substr(productoOrigen, 1,3) = plote 
	and noipc --agregado 13/3/2022 para cambiar codigos de productos canasta no ipc
	order by productoOrigen;
begin
select current_timestamp into vcomenzo;

set search_path = cvp, mant, comun, public;
--deshabilito triggers que impiden el cambio:
ALTER TABLE novobs           DISABLE TRIGGER novobs_abi_trg;
ALTER TABLE novprod          DISABLE TRIGGER novprod_abi_trg;
ALTER TABLE relatr           DISABLE TRIGGER relatr_abi_trg;
ALTER TABLE relpre           DISABLE TRIGGER relpre_abi_trg;
ALTER TABLE novpre           DISABLE TRIGGER novpre_abi_trg;

ALTER TABLE relatr           DISABLE TRIGGER relatr_dm_trg;
ALTER TABLE relpre           DISABLE TRIGGER relpre_dm_trg;
ALTER TABLE relvis           DISABLE TRIGGER relvis_dm_trg;

ALTER TABLE relpre           DISABLE TRIGGER relpre_restaura_atributos_trg;
ALTER TABLE relatr           DISABLE TRIGGER relatr_normaliza_precio_cambio_trg;
ALTER TABLE relpre           DISABLE TRIGGER relpre_desp_actualiza_ultima_visita_trg;
ALTER TABLE relpre           DISABLE TRIGGER relpre_valida_trg;

--deshabilitar los históricos
ALTER TABLE especificaciones DISABLE TRIGGER hisc_trg;
ALTER TABLE novobs           DISABLE TRIGGER hisc_trg;
ALTER TABLE novprod          DISABLE TRIGGER hisc_trg;
ALTER TABLE pb_externos      DISABLE TRIGGER hisc_trg;
ALTER TABLE prerep           DISABLE TRIGGER hisc_trg;
ALTER TABLE prodatr          DISABLE TRIGGER hisc_trg;
ALTER TABLE relatr           DISABLE TRIGGER hisc_trg;
ALTER TABLE relpre           DISABLE TRIGGER hisc_trg;
ALTER TABLE novpre           DISABLE TRIGGER hisc_trg;

for vListaProductos in cListaProductos loop
  raise notice 'Cambiando código de producto % (%) por % (%)', vListaProductos.productoOrigen, vListaProductos.nombreproductoOrigen, vListaProductos.productoDestino, vListaProductos.nombreproductodestino;
  update productos set producto = vListaProductos.productoDestino --, nombreproducto = vListaProductos.nombreproductoDestino --los codigos noipc no cambian nombre 
  where producto = vListaProductos.productoOrigen;
  --update calgru set grupo = vListaProductos.productoDestino 
  --where grupo = vListaProductos.productoOrigen;
  vcantproductos = vcantproductos + 1;
  raise notice '# Productos cambiados: %', vcantproductos;
end loop;
--vuelvo a habilitar triggers:
ALTER TABLE novobs           ENABLE TRIGGER novobs_abi_trg;
ALTER TABLE novprod          ENABLE TRIGGER novprod_abi_trg;
ALTER TABLE relatr           ENABLE TRIGGER relatr_abi_trg;
ALTER TABLE relpre           ENABLE TRIGGER relpre_abi_trg;
ALTER TABLE novpre           ENABLE TRIGGER novpre_abi_trg;

ALTER TABLE relatr           ENABLE TRIGGER relatr_dm_trg;
ALTER TABLE relpre           ENABLE TRIGGER relpre_dm_trg;
ALTER TABLE relvis           ENABLE TRIGGER relvis_dm_trg;

ALTER TABLE relpre           ENABLE TRIGGER relpre_restaura_atributos_trg;
ALTER TABLE relatr           ENABLE TRIGGER relatr_normaliza_precio_cambio_trg;
ALTER TABLE relpre           ENABLE TRIGGER relpre_desp_actualiza_ultima_visita_trg;
ALTER TABLE relpre           ENABLE TRIGGER relpre_valida_trg;

--habilitar los históricos
ALTER TABLE especificaciones ENABLE TRIGGER hisc_trg;
ALTER TABLE novobs           ENABLE TRIGGER hisc_trg;
ALTER TABLE novprod          ENABLE TRIGGER hisc_trg;
ALTER TABLE pb_externos      ENABLE TRIGGER hisc_trg;
ALTER TABLE prerep           ENABLE TRIGGER hisc_trg;
ALTER TABLE prodatr          ENABLE TRIGGER hisc_trg;
ALTER TABLE relatr           ENABLE TRIGGER hisc_trg;
ALTER TABLE relpre           ENABLE TRIGGER hisc_trg;
ALTER TABLE novpre           ENABLE TRIGGER hisc_trg;
vtermino:= current_timestamp;
raise notice 'El lote %, comenzó: %; terminó: %; demoró %', plote, vcomenzo, vtermino, vtermino - vcomenzo;

end;
$BODY$;

ALTER FUNCTION cvp.controlar_estado_carga(boolean, text, integer, integer, integer, integer, integer, text, integer)
    OWNER TO cvpowner;

ALTER FUNCTION cvp.formularioshdr(text, integer, integer, date, text)
    OWNER TO cvpowner;

CREATE OR REPLACE FUNCTION cvp.get_app_user(
	p_var text DEFAULT 'user'::text)
    RETURNS text
    LANGUAGE 'sql'
    COST 100
    STABLE PARALLEL UNSAFE
AS $BODY$

  select current_setting('backend_plus._' || p_var);
$BODY$;

ALTER FUNCTION cvp.get_app_user(text)
    OWNER TO cvpowner;

ALTER FUNCTION cvp.relpre_es_seleccionado(text, text, integer, integer, integer)
    OWNER TO cvpowner;

CREATE OR REPLACE FUNCTION cvp.semver_to_decimal(
	p_semver text)
    RETURNS numeric
    LANGUAGE 'sql'
    COST 100
    STABLE PARALLEL UNSAFE
AS $BODY$
  select regexp_replace(p_semver, '^(\d+(\.\d*)?)(\D.*|$)$','\1')::decimal;
$BODY$;

ALTER FUNCTION cvp.semver_to_decimal(text)
    OWNER TO cvpowner;

ALTER SEQUENCE cvp.secuencia_bitacora
    OWNER TO cvpowner;

ALTER FUNCTION cvp.adm_blanqueo_precios_trg()
    OWNER TO cvpowner;

CREATE OR REPLACE FUNCTION cvp.agrupaciones_fijas_trg()
    RETURNS trigger
    LANGUAGE 'plpgsql'
    COST 100
    VOLATILE NOT LEAKPROOF
AS $BODY$

DECLARE 
  v_agrupacion text;
  v_tipo text;
BEGIN
  IF tg_op='UPDATE' OR tg_op='DELETE' THEN
    v_agrupacion:=old.agrupacion;
    SELECT tipo_agrupacion INTO v_tipo
      FROM cvp.agrupaciones
      WHERE agrupacion=v_agrupacion;
    IF v_tipo = 'GENERAL' THEN
      -- ok;
    ELSE
        RAISE 'La agrupación % no puede recibir un % en la tabla %', v_agrupacion, tg_op, tg_table_name;
    END IF;
  END IF;
  IF tg_op='UPDATE' OR tg_op='INSERT' THEN
    v_agrupacion:=new.agrupacion;
    IF TG_TABLE_NAME='agrupaciones' THEN
      IF new.tipo_agrupacion = 'GENERAL' THEN
        -- ok;
      ELSE
        RAISE 'La agrupación % no puede recibir un % en la tabla %', v_agrupacion, tg_op, tg_table_name;
      END IF;
    ELSE
    SELECT tipo_agrupacion INTO v_tipo
      FROM cvp.agrupaciones
      WHERE agrupacion=v_agrupacion;
    IF v_tipo = 'GENERAL' THEN
      -- ok;
    ELSE
      RAISE 'La agrupación % no puede recibir un % en la tabla %', v_agrupacion, tg_op, tg_table_name;
    END IF;
  END IF;
  END IF;
  IF TG_OP='DELETE' THEN
     RETURN OLD;
  ELSE   
     RETURN NEW;
  END IF;
END;
$BODY$;

ALTER FUNCTION cvp.agrupaciones_fijas_trg()
    OWNER TO cvpowner;

ALTER FUNCTION cvp.borrar_visita_trg()
    OWNER TO cvpowner;

CREATE OR REPLACE FUNCTION cvp.calcular_precionormaliz_cambio_relatr_trg()
    RETURNS trigger
    LANGUAGE 'plpgsql'
    COST 100
    VOLATILE NOT LEAKPROOF SECURITY DEFINER
AS $BODY$
DECLARE 
existesemaforo INTEGER;
vcambio cvp.relpre.cambio%type;

BEGIN
 --raise notice 'calcular_precionormaliz_cambio_relatr_trg new.valor: % , old.valor: % ', new.valor, old.valor;
 SELECT 1 INTO existesemaforo
   FROM cvp.relpresemaforo a
      WHERE  a.periodo=NEW.periodo AND a.informante=NEW.informante AND a.visita=NEW.visita 
        AND  a.producto=NEW.producto AND a.observacion=NEW.observacion; 
 IF existesemaforo IS NULL THEN
   INSERT INTO cvp.relpresemaforo(periodo,informante,visita,producto,observacion)
     VALUES(NEW.periodo,NEW.informante,NEW.visita,NEW.producto, NEW.observacion);
 
   SELECT case when count(*)=0 THEN NULL ELSE 'C' END INTO vcambio
    FROM cvp.relatr_1 a
      WHERE  a.periodo=NEW.periodo AND a.informante=NEW.informante AND a.visita=NEW.visita 
        AND  a.producto=NEW.producto AND a.observacion=NEW.observacion and a.valor is distinct from a.valor_1; 

   --raise notice 'periodo % informante % Visita % producto % observacion %', new.periodo,new.informante,new.visita,new.producto,new.observacion;

   UPDATE cvp.relpre  
      SET precionormalizado=NULL, cambio = vcambio
      WHERE periodo=NEW.periodo AND informante=NEW.informante 
        AND visita=NEW.visita AND producto=NEW.producto AND observacion=NEW.observacion;     
 END IF;
 RETURN NULL;
 
END;
$BODY$;

ALTER FUNCTION cvp.calcular_precionormaliz_cambio_relatr_trg()
    OWNER TO cvpowner;

ALTER FUNCTION cvp.restaurar_atributos_blanqueados_trg()
    OWNER TO cvpowner;

CREATE OR REPLACE FUNCTION cvp.razon_cierre_definitivo_trg()
  RETURNS trigger AS
$BODY$

DECLARE
 vexiste integer;
BEGIN
IF OLD.razon IS DISTINCT FROM NEW.razon AND NEW.razon IS DISTINCT FROM NULL THEN
    SELECT 1 INTO vexiste
    FROM cvp.razones r, cvp.personal p
    WHERE razon = new.razon and (r.escierredefinitivofor = 'S' and p.username = session_user and p.labor = 'A'
        or r.escierredefinitivofor = 'N'); 
    IF vexiste IS DISTINCT FROM 1 THEN
        RAISE EXCEPTION 'No es permitdo ingresar razón negativa para el formulario.';
        RETURN NULL;
    END IF;
END IF;
RETURN NEW;

END;
$BODY$
  LANGUAGE plpgsql VOLATILE SECURITY DEFINER;

ALTER TABLE IF EXISTS cvp.caldiv DROP CONSTRAINT IF EXISTS caltipoinf_pkey;

ALTER TABLE IF EXISTS cvp.caldiv
    ADD CONSTRAINT caldiv_pkey PRIMARY KEY (periodo, calculo, producto, division);
