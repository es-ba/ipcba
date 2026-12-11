CREATE OR REPLACE VIEW ccc.empalme_ccc_b1112_vw AS
 SELECT agrupacion_b1112,
    string_agg((grupo_b1112)::text, '-'::text ORDER BY (grupo_b1112)::text) AS grupo_b1112,
    string_agg((nombre_b1112)::text, ' y '::text ORDER BY x.grupo_b1112) AS nombre_b1112,
    agrupacion_b21,
    string_agg((grupo_b21)::text, '-'::text ORDER BY (grupo_b21)::text) AS grupo_b21,
    string_agg((nombre_b21)::text, ' y '::text ORDER BY x.grupo_b21) AS nombre_b21,
    max(nivel_b1112) AS nivel_b1112,
    max(nivel_b21) AS nivel_b21
   FROM ( SELECT e.agrupamiento,
            e.agrupacion_b1112,
            e.grupo_b1112,
            COALESCE(ga.nombregrupo, p.nombreproducto) AS nombre_b1112,
            e.agrupacion_b21,
            e.grupo_b21,
            COALESCE(g.nombregrupo, p.nombreproducto) AS nombre_b21,
            g.nivel AS nivel_b21,
            ga.nivel AS nivel_b1112
           FROM (((ccc.empalme_ccc_b1112 e
             LEFT JOIN cvp.grupos_b1112 ga ON ((((e.agrupacion_b1112)::text = (ga.agrupacion)::text) AND ((e.grupo_b1112)::text = (ga.grupo)::text))))
             LEFT JOIN cvp.grupos g ON ((((e.agrupacion_b21)::text = (g.agrupacion)::text) AND ((e.grupo_b21)::text = (g.grupo)::text))))
             LEFT JOIN cvp.productos p ON (((g.grupo)::text = (p.producto)::text)))) x
  GROUP BY agrupamiento, agrupacion_b1112, agrupacion_b21;

ALTER TABLE ccc.empalme_ccc_b1112_vw OWNER TO cvpowner;
GRANT SELECT ON TABLE ccc.empalme_ccc_b1112_vw TO ccc_analista;
GRANT SELECT ON TABLE ccc.empalme_ccc_b1112_vw TO cvp_administrador;
