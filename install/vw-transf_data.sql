CREATE OR REPLACE VIEW cvp.transf_data AS
 SELECT c.periodo,
    c.agrupacion,
    c.grupo,
    round((c.valorgru)::numeric, 2) AS valorgruredondeado,
    round((c.valorgrupromedio)::numeric, 2) AS valorgrupromedioredondeado
   FROM ((cvp.calgru_promedios c
     JOIN cvp.transf_info t ON (((t.operativo = 'val_can'::text) AND ((c.agrupacion)::text = t.agrupacion) AND ((c.grupo)::text = t.grupo))))
     JOIN cvp.calculos cal ON (((cal.calculo = c.calculo) AND ((cal.periodo)::text = (c.periodo)::text) AND ((cal.transmitir_canastas)::text = 'S'::text))))
  ORDER BY c.periodo, c.agrupacion, c.grupo, (round((c.valorgru)::numeric, 2)), (round((c.valorgrupromedio)::numeric, 2));

ALTER TABLE cvp.transf_data OWNER TO cvpowner;
