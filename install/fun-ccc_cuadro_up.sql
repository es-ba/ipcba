CREATE OR REPLACE FUNCTION ccc.ccc_cuadro_up(parametro1 text, p_periodo_desde text, p_periodo_hasta text, parametro4 text, pempalmedesde boolean, pempalmehasta boolean, pperiodoempalme text, p_separador text)
 RETURNS SETOF ccc.type_cuadro_up
 LANGUAGE plpgsql
AS $function$
declare
  vAnchoNumeros text:='100';
begin
  return query select 0::bigint,'anchos'::text,
    'auto'::text,'auto'::text,'auto'::text,'auto'::text,'auto'::text,'auto'::text,
    vAnchoNumeros, vAnchoNumeros;
  return query select 1::bigint, 'U2.LR'::text, 'Periodo'::text,'Tipo_CA'::text, 'Tipo_género'::text, 'Edad'::text,
    'Energía (kcal)'::text, 'Unidad Consumidora'::text, 'Valorización diaria ($)'::text, 'Valorización mensual ($)'::text;
  return query select row_number() over (order by q.periodo, q.perfil)+100, formato_renglon
    , q.periodo, q.tipo, q.genero, q.edad, q.energia, q.unidcons, q.valor, q.valor_mensual
    from
    (
    select
      'D.21n' as formato_renglon, periodo, p.perfil, p.tipo, p.genero, p.edad,
      replace (round(p.energia::decimal,2)::text,'.',p_separador) energia,
      replace (round(p.unidcons::decimal,2)::text,'.',p_separador) unidcons,
      replace (round(((c.valorgru*p.unidcons)/30)::decimal,2)::text,'.',p_separador) valor,
      replace (round((c.valorgru*p.unidcons)::decimal, 2)::text,'.',p_separador) valor_mensual
    from (select pe.perfil as perfil_equivalente, pp.*
        from perfiles pe join perfiles pp on pe.equivalente and pe.tipo = pp.tipo) p
    left join calgruper c on p.perfil_equivalente = c.perfil
    join cvp.calculos_def cd on c.calculo = cd.calculo
    where grupo = parametro4
      and cd.principal
      and periodo between p_periodo_desde and p_periodo_hasta
      --and ((pempalmehasta and periodo <= pperiodoempalme) or
      --     (pempalmedesde and periodo >  pperiodoempalme))
    ) as q
    order by q.periodo, q.perfil
  ;
end;
$function$;
