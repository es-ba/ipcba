CREATE OR REPLACE VIEW cvp.transf_data_orig AS
 SELECT c.periodo,
    c.agrupacion,
    c.grupo,
    round((c.valorgru)::numeric, 2) AS valorgruredondeado
   FROM ((cvp.calgru c
     JOIN cvp.transf_info t ON (((t.operativo = 'val_can'::text) AND ((c.agrupacion)::text = t.agrupacion) AND ((c.grupo)::text = t.grupo))))
     JOIN cvp.calculos cal ON (((cal.calculo = c.calculo) AND ((cal.periodo)::text = (c.periodo)::text) AND ((cal.transmitir_canastas)::text = 'S'::text))))
  ORDER BY c.periodo, c.agrupacion, c.grupo, (round((c.valorgru)::numeric, 2));

ALTER TABLE cvp.transf_data_orig OWNER TO cvpowner;
