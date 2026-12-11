CREATE OR REPLACE FUNCTION cvp.cb_cambiar_codigos(plote text, pproducto text DEFAULT NULL::text, pclasificacionnueva boolean DEFAULT true)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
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
ALTER TABLE variedades       DISABLE TRIGGER hisc_trg;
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
ALTER TABLE variedades       ENABLE TRIGGER hisc_trg;
ALTER TABLE novpre           ENABLE TRIGGER hisc_trg;
vtermino:= current_timestamp;
raise notice 'El lote %, comenzó: %; terminó: %; demoró %', plote, vcomenzo, vtermino, vtermino - vcomenzo;

end;
$function$;
