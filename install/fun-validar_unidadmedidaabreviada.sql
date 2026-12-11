CREATE OR REPLACE FUNCTION cvp.validar_unidadmedidaabreviada(p_producto character varying)
 RETURNS boolean
 LANGUAGE plpgsql
AS $function$
DECLARE
  rec record; --registro para las especificaciones completas
  ruma record; --registro para las unidades de medida abreviadas
  v_es_valida  boolean;
  v_arr_espec decimal array;
  v_arr_unid decimal array;
  v_elem decimal;
  v_i integer;
BEGIN
v_es_valida = true;
v_arr_espec = array[]::decimal[];
FOR rec IN
 SELECT DISTINCT producto, nombreproducto, especificacioncompleta, 
     regexp_matches(replace(especificacioncompleta,'m3',''),'[0-9]*\.?[0-9]+','g')::decimal[] as arr_espec
   FROM cvp.paraimpresionformulariosenblanco
   WHERE producto = p_producto
   ORDER BY producto, nombreproducto, especificacioncompleta, 
     regexp_matches(replace(especificacioncompleta,'m3',''),'[0-9]*\.?[0-9]+','g')::decimal[]
 LOOP
    v_arr_espec = array_cat(v_arr_espec, rec.arr_espec);
    --RAISE notice 'Valores % espec %', v_arr_espec, rec.arr_espec;
 END LOOP;
--RAISE NOTICE 'Especificaciones %',  v_arr_espec;
v_arr_unid = array[]::decimal[];
FOR ruma IN
  SELECT producto, unidadmedidaabreviada, regexp_matches(replace(unidadmedidaabreviada,'m3',''),'[0-9]*\.?[0-9]+','g')::decimal[] as arr_unid
   FROM cvp.productos
   WHERE producto = p_producto
   ORDER BY producto, regexp_matches(replace(unidadmedidaabreviada,'m3',''),'[0-9]*\.?[0-9]+','g')::decimal[]
 LOOP 
    v_arr_unid = array_cat(v_arr_unid, ruma.arr_unid);
    --RAISE notice 'Valores % unid %', v_arr_unid, ruma.arr_unid;
 END LOOP;
 v_es_valida = v_arr_espec @> v_arr_unid; --el array de especificaciones contiene al array de unidades
--RAISE NOTICE 'Unidades %',  v_arr_unid;
 IF NOT v_es_valida THEN
     FOREACH v_elem IN ARRAY v_arr_unid
       LOOP
         v_es_valida = false;
         v_i = 1;
         WHILE not v_es_valida and v_i < array_length(v_arr_espec, 1) loop
           v_es_valida = v_elem between v_arr_espec[v_i] and v_arr_espec[v_i+1];
           --RAISE notice 'Elemento de unidades % Elemento de especificaciones inf % sup %', v_elem, v_arr_espec[v_i], v_arr_espec[v_i+1];
           v_i = v_i+1;
         end loop;
       END LOOP;
  END IF;
 RETURN v_es_valida;
END;
$function$;
