CREATE OR REPLACE FUNCTION cvp.cb_borrar_atribagrup(pproducto text, pvalor text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
declare
  vatribBorrados integer;
  vcantidadprecios integer;
  vListaAtribAgrup record;
  cListaAtribAgrup cursor for
        select a.periodo, a.producto, a.observacion, a.informante, a.visita, v.formulario, o.nombreproducto, a.valor
            from relatr a 
			 join relpre p on a.periodo = p.periodo and a.producto = p.producto and  a.observacion = p.observacion and a.informante = p.informante and a.visita = p.visita
             join relvis v on p.periodo = v.periodo and p.informante = v.informante and p.visita = v.visita and  p.formulario = v.formulario
             join productos o on a.producto = o.producto
            where
			    a.producto = pproducto and a.valor = pvalor
              --(a.producto = 'Q0724211'	and a.valor = 'Ricchieri') or
              --(a.producto = 'Q0941111'	and a.valor = 'Cinemark Puerto Madero') or 
              --(a.producto = 'Q0952111'	and a.valor = 'Popular') or
              --(a.producto = 'Q0961121'	and a.valor = 'COLONIA DE SACRAMENTO') or
              --(a.producto = 'Q1121111'	and a.valor = 'CORDOBA') or
              --(a.producto = 'Q0941111'	and a.valor = 'Arteplex Centro')
            order by a.producto, a.periodo desc, a.informante, a.observacion, a.visita desc;

begin
set search_path = cvp, mant, comun, public;
--deshabilito triggers que impiden el cambio:
alter table relatr    disable trigger relatr_abi_trg;
alter table relvis    disable trigger relvis_abi_trg;
alter table relpre    disable trigger relpre_abi_trg;
alter table novpre    disable trigger novpre_abi_trg;

for vListaAtribAgrup in cListaAtribAgrup loop
  raise notice 'Borrando Atributo Agrupador % ( de %) per: %, prod: %,obs: %, inf %, vis %', vListaAtribAgrup.valor, vListaAtribAgrup.nombreproducto, vListaAtribAgrup.periodo, vListaAtribAgrup.producto, vListaAtribAgrup.observacion, vListaAtribAgrup.informante, vListaAtribAgrup.visita;
  select count(*) into vatribBorrados 
  from relatr 
  where periodo     = vListaAtribAgrup.periodo     and
        producto    = vListaAtribAgrup.producto    and  
		observacion = vListaAtribAgrup.observacion and  
		informante  = vListaAtribAgrup.informante  and  
		visita      = vListaAtribAgrup.visita;
  delete from blaatr 
  where periodo     = vListaAtribAgrup.periodo     and
        producto    = vListaAtribAgrup.producto    and  
		observacion = vListaAtribAgrup.observacion and  
		informante  = vListaAtribAgrup.informante  and  
		visita      = vListaAtribAgrup.visita;
  delete from relatr 
  where periodo     = vListaAtribAgrup.periodo     and
        producto    = vListaAtribAgrup.producto    and  
		observacion = vListaAtribAgrup.observacion and  
		informante  = vListaAtribAgrup.informante  and  
		visita      = vListaAtribAgrup.visita;
  raise notice '        Cantidad de atributos borrados: %', vatribBorrados;
  delete from blapre 
  where periodo     = vListaAtribAgrup.periodo     and
        producto    = vListaAtribAgrup.producto    and  
		observacion = vListaAtribAgrup.observacion and  
		informante  = vListaAtribAgrup.informante  and  
		visita      = vListaAtribAgrup.visita;
  delete from novpre 
  where periodo     = vListaAtribAgrup.periodo     and
        producto    = vListaAtribAgrup.producto    and  
		observacion = vListaAtribAgrup.observacion and  
		informante  = vListaAtribAgrup.informante  and  
		visita      = vListaAtribAgrup.visita;
  delete from relpre 
  where periodo     = vListaAtribAgrup.periodo     and
        producto    = vListaAtribAgrup.producto    and  
		observacion = vListaAtribAgrup.observacion and  
		informante  = vListaAtribAgrup.informante  and  
		visita      = vListaAtribAgrup.visita;
  raise notice '        Precio borrado';
  select count(*)
    into vcantidadprecios
    from relpre
    where periodo   = vListaAtribAgrup.periodo     and
          informante= vListaAtribAgrup.informante  and
          formulario= vListaAtribAgrup.formulario  and
          visita    = vListaAtribAgrup.visita;
  IF vcantidadprecios=0 THEN
     delete from relvis    
     where periodo   = vListaAtribAgrup.periodo     and
       informante= vListaAtribAgrup.informante      and
       formulario= vListaAtribAgrup.formulario      and
       visita    = vListaAtribAgrup.visita;
     raise notice '        Visita borrada per: %, prod: %,obs: %, inf %, vis %', vListaAtribAgrup.periodo, vListaAtribAgrup.producto, vListaAtribAgrup.observacion, vListaAtribAgrup.informante, vListaAtribAgrup.visita;
  END IF;
end loop;
--vuelvo a habilitar triggers:
alter table relatr    enable trigger relatr_abi_trg;
alter table relvis    enable trigger relvis_abi_trg;
alter table relpre    enable trigger relpre_abi_trg;
alter table novpre    enable trigger novpre_abi_trg;
end;
$function$;
