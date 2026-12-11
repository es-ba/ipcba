CREATE OR REPLACE VIEW cvp.valorizacion_canasta AS
 SELECT h.periodo,
    h.calculo,
    h.hogar,
    h.agrupacion,
    h.grupo,
    h.valorhoggru,
    c.nivel,
    c.grupopadre,
    substr((h.grupo)::text, 1, 2) AS grupo_n2
   FROM (cvp.calgru c
     JOIN cvp.calhoggru h ON ((((c.periodo)::text = (h.periodo)::text) AND (c.calculo = h.calculo) AND ((c.agrupacion)::text = (h.agrupacion)::text) AND ((c.grupo)::text = (h.grupo)::text))))
  WHERE (((c.nivel = 2) AND ((c.grupopadre)::text <> 'A1'::text) AND ((h.grupo)::text <> ALL (ARRAY['B11'::text, 'D11'::text]))) OR ((c.nivel = 3) AND ((c.grupopadre)::text = ANY (ARRAY[('B11'::character varying)::text, ('D11'::character varying)::text]))))
UNION
 SELECT calhogsubtotales.periodo,
    calhogsubtotales.calculo,
    calhogsubtotales.hogar,
    calhogsubtotales.agrupacion,
    calhogsubtotales.grupo,
    calhogsubtotales.valorhogsub AS valorhoggru,
    NULL::integer AS nivel,
    NULL::character varying AS grupopadre,
    substr((calhogsubtotales.grupo)::text, 1, 2) AS grupo_n2
   FROM cvp.calhogsubtotales
  ORDER BY 9, 7 DESC, 5;

ALTER TABLE cvp.valorizacion_canasta OWNER TO cvpowner;
GRANT SELECT ON TABLE cvp.valorizacion_canasta TO cvp_administrador;
