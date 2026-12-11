CREATE OR REPLACE FUNCTION cvp.relpre_es_seleccionado(p_periodo text, p_producto text, p_observacion integer, p_informante integer, p_visita integer)
 RETURNS integer
 LANGUAGE sql
 STABLE
AS $function$
  select sp.sel_nro
    from selprod sp 
       inner join selprodatr spa on sp.producto=spa.producto and sp.sel_nro=spa.sel_nro
       left join (select * 
                    from relAtr 
                    where periodo=p_periodo 
                      and producto=p_producto 
                      and observacion=p_observacion 
                      and informante=p_informante 
                      and visita=p_visita
                  ) atr on atr.atributo=spa.atributo
    where sp.producto=p_producto
    group by sp.sel_nro,sp.descripcion,sp.proveedor,sp.cantidad
    having count(case when 
        case when spa.atributo=13 
          then (select comun.cadena_normalizar(destino) 
                  from dicprodatr d 
                  where d.producto=spa.producto and d.atributo=spa.atributo and d.origen=atr.valor) 
          else comun.cadena_normalizar(atr.valor) end
          =spa.valor then 1 else null end)=count(*)
$function$;
