CREATE OR REPLACE FUNCTION cvp.cb_borrar_precios_varios_productos(plote text)
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
declare
  vProductosABorrar record;
  cProductosABorrar cursor for
select coalesce(grupo,p.producto) as producto, p.nombreproducto, case when m.noipc is null then 'FUERA DEL IPC' when m.noipc then 'CANASTA NO IPC' END AS tipo 
        from productos p left join grupos g on g.grupo = p.producto 
        left join mant.prodprod2022 m on p.producto = m.producto2022
        where (agrupacion = 'Z' and esproducto = 'S' and ponderador is null or agrupacion is null) and
		m.noipc is null 
		/*
		grupo not in ('P0111232'	--Arroz blanco doble
                     ,'P0112131'	--Hígado
                     ,'P0112427'	--Salchichón
                     ,'P0114113'	--Aceite de maíz
                     ,'P1111222'	--Pollo para llevar
                     ,'P0561145')	--Lustramuebles
        */
		and substr(coalesce(grupo,p.producto),1,3) = plote
     order by coalesce(grupo,p.producto);
begin
set search_path = cvp, mant, comun, public;
for vProductosABorrar in cProductosABorrar loop
   raise notice 'Borrando Precios de Producto % (%) de tipo: %',  vProductosABorrar.producto, vProductosABorrar.nombreproducto, vProductosABorrar.tipo;
   execute  cb_borrar_Precios_un_producto(vProductosABorrar.producto);
   execute  cb_borrar_un_producto(vProductosABorrar.producto);
end loop;
return 'Fin ok, Precios del Lote '||plote||' Borrado';
end;
$function$;
