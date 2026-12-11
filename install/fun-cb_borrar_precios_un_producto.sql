CREATE OR REPLACE FUNCTION cvp.cb_borrar_precios_un_producto(pproducto text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
declare
  --vatribBorrados integer;
  vcantidadprecios integer;
  vPreciosABorrar record;
  cPreciosABorrar cursor for
        select p.periodo, p.producto, p.observacion, p.informante, p.visita, v.formulario, o.nombreproducto
            from relpre p
             join relvis v on p.periodo = v.periodo and p.informante = v.informante and p.visita = v.visita and  p.formulario = v.formulario
             join productos o on p.producto = o.producto
            where p.producto = pproducto
            order by p.producto, p.periodo desc, p.informante, p.observacion, p.visita desc, v.formulario;

begin
set search_path = cvp, mant, comun, public;
--deshabilito triggers que impiden el cambio:
alter table relatr    disable trigger relatr_abi_trg;
alter table relvis    disable trigger relvis_abi_trg;
alter table relpre    disable trigger relpre_abi_trg;
alter table novpre    disable trigger novpre_abi_trg;
alter table relatr    disable trigger relatr_dm_trg;
alter table relvis    disable trigger relvis_dm_trg;
alter table relpre    disable trigger relpre_dm_trg;
--deshabilito históricos
alter table relatr    disable trigger hisc_trg;
alter table relvis    disable trigger hisc_trg;
alter table relpre    disable trigger hisc_trg;
alter table novpre    disable trigger hisc_trg;


for vPreciosABorrar in cPreciosABorrar loop
  raise notice 'Borrando Precios/Atributos( de %) per: %, prod: %,obs: %, inf %, vis %', vPreciosABorrar.nombreproducto, vPreciosABorrar.periodo, vPreciosABorrar.producto, vPreciosABorrar.observacion, vPreciosABorrar.informante, vPreciosABorrar.visita;
  /*
  select count(*) into vatribBorrados 
  from relatr 
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;
  */
  insert into mant.blaatr_borrados
  select * from blaatr 
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;
  delete from blaatr 
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita; 
  insert into mant.relatr_borrados
  select * from relatr
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;
  delete from relatr 
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;
  --raise notice '        Cantidad de atributos borrados: %', vatribBorrados;
  insert into mant.blapre_borrados 
  select * from blapre  
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;
  delete from blapre 
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;
  insert into mant.novpre_borrados
  select * from novpre  
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;  
  delete from novpre 
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;
  insert into mant.relpre_borrados
  select * from relpre  
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;
  delete from relpre 
  where periodo     = vPreciosABorrar.periodo     and
        producto    = vPreciosABorrar.producto    and  
		observacion = vPreciosABorrar.observacion and  
		informante  = vPreciosABorrar.informante  and  
		visita      = vPreciosABorrar.visita;
  --raise notice '        Precio borrado';
  select count(*)
    into vcantidadprecios
    from relpre
    where periodo   = vPreciosABorrar.periodo     and
          informante= vPreciosABorrar.informante  and
          formulario= vPreciosABorrar.formulario  and
          visita    = vPreciosABorrar.visita;
  IF vcantidadprecios=0 THEN
     insert into mant.relvis_borrados 
	 select * from relvis
     where periodo   = vPreciosABorrar.periodo     and
       informante= vPreciosABorrar.informante      and
       formulario= vPreciosABorrar.formulario      and
       visita    = vPreciosABorrar.visita;	 
     delete from relvis    
     where periodo   = vPreciosABorrar.periodo     and
       informante= vPreciosABorrar.informante      and
       formulario= vPreciosABorrar.formulario      and
       visita    = vPreciosABorrar.visita;
     raise notice '        Visita borrada per: %, prod: %,obs: %, inf %, vis %', vPreciosABorrar.periodo, vPreciosABorrar.producto, vPreciosABorrar.observacion, vPreciosABorrar.informante, vPreciosABorrar.visita;
  END IF;
end loop;
--vuelvo a habilitar triggers:
alter table relatr    enable trigger relatr_abi_trg;
alter table relvis    enable trigger relvis_abi_trg;
alter table relpre    enable trigger relpre_abi_trg;
alter table novpre    enable trigger novpre_abi_trg;
alter table relatr    enable trigger relatr_dm_trg;
alter table relvis    enable trigger relvis_dm_trg;
alter table relpre    enable trigger relpre_dm_trg;

alter table relatr    enable trigger hisc_trg;
alter table relvis    enable trigger hisc_trg;
alter table relpre    enable trigger hisc_trg;
alter table novpre    enable trigger hisc_trg;

--return 'Producto borrado: '||pproducto;
end;
$function$;
