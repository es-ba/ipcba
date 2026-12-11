CREATE OR REPLACE FUNCTION cvp.cb_setear_umbrales()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
declare
  vexiste integer;
  vumbralpriimp integer;
  vumbraldescarte integer;
  vumbrabajaauto integer;
  vListaProductos record;
  cListaProductos cursor for
    select producto, division from
	    cvp.proddiv 
		where umbralpriimp is null or umbraldescarte is null or umbralbajaauto is null
	order by producto;
begin

for vListaProductos in cListaProductos loop
  vexiste := null;
  select 1, umbralpriimp, umbraldescarte, umbralbajaauto into vexiste, vumbralpriimp, vumbraldescarte, vumbrabajaauto
  from mant.proddiv_ac 
  where producto = vListaProductos.producto and 
        division = vListaProductos.division;
  update cvp.proddiv set 
      umbralpriimp = vumbralpriimp, 
      umbraldescarte = vumbraldescarte, 
      umbralbajaauto = vumbrabajaauto
  where producto = vListaProductos.producto and
        division = vListaProductos.division;
  IF vexiste IS DISTINCT FROM 1 and vListaProductos.division = 'U' THEN
     select 1, umbralpriimp, umbraldescarte, umbralbajaauto into vexiste, vumbralpriimp, vumbraldescarte, vumbrabajaauto
     from mant.proddiv_ac 
     where producto = vListaProductos.producto and 
           division = 'T'; --copio los de T
     update cvp.proddiv set 
        umbralpriimp = vumbralpriimp, 
        umbraldescarte = vumbraldescarte, 
        umbralbajaauto = vumbrabajaauto
     where producto = vListaProductos.producto and
           division = vListaProductos.division;
  end if;
  IF vexiste IS DISTINCT FROM 1 and vListaProductos.division in ('S', 'T') THEN
     select 1, umbralpriimp, umbraldescarte, umbralbajaauto into vexiste, vumbralpriimp, vumbraldescarte, vumbrabajaauto
     from mant.proddiv_ac 
     where producto = vListaProductos.producto and 
           division = 'U'; --copio los de U en ambas divisiones
     update cvp.proddiv set 
        umbralpriimp = vumbralpriimp, 
        umbraldescarte = vumbraldescarte, 
        umbralbajaauto = vumbrabajaauto
     where producto = vListaProductos.producto and
              division = vListaProductos.division;
  end if;
end loop;
end;
$function$;
