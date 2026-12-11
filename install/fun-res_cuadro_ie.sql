CREATE OR REPLACE FUNCTION cvp.res_cuadro_ie(parametro1 text, p_periodo_hasta text, parametro3 integer, parametro4 text, p_periodo_desde text, p_separador text)
 RETURNS SETOF cvp.res_col3
 LANGUAGE plpgsql
AS $function$
declare
    vAnchoNumeros text:='100';
    v_periodo_desde text;
begin
  
  v_periodo_desde := p_periodo_desde;
  return query select 0::bigint,'anchos'::text      ,'auto'::text,'auto'::text,vAnchoNumeros;
  return query select 1::bigint, 'U5.0.'::text,'Mes'::text, null::text,'Indice¹'::text;
  return query select 2::bigint, 'P..RR'::text, null::text,null::text, 'Nivel General'::text;
  return query select row_number() over (order by c.periodo)+100, 
                 'D11nn'::text as formato_renglon,
                 cvp.devolver_mes_anio(c.periodo),''::text,
                 --replace(round(c.indiceRedondeado::numeric,2)::text,'.',p_separador)::text
                 replace(c.indiceRedondeado::text,'.',p_separador)::text
                 from calgru_empalme c 
                 join grupos g on c.agrupacion = g.agrupacion and c.grupo = g.grupo
                 join calculos_def cd on c.calculo = cd.calculo
                 --join calculos ca  on ca.periodo=c.periodo and ca.calculo=c.calculo --pk verificada
                 where c.agrupacion=parametro4 and cd.principal and c.periodo <= p_periodo_hasta and c.periodo >= v_periodo_desde 
                 and g.nivel=parametro3;
end;
$function$;
