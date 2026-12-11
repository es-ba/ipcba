CREATE OR REPLACE VIEW cvp.calgru_b1112_b21_vw AS
 SELECT ce.periodo,
    ce.calculo,
    ce.agrupacion,
    ce.grupo,
    ce.indice,
    ce.indiceredondeado,
        CASE
            WHEN (ce_a.indiceredondeado = (0)::double precision) THEN NULL::numeric
            ELSE round(((((ce.indiceredondeado / ce_a.indiceredondeado) * (100)::double precision) - (100)::double precision))::numeric, 1)
        END AS variacion,
        CASE
            WHEN (ce_vi.indiceredondeado = (0)::double precision) THEN NULL::numeric
            ELSE round(((((ce.indiceredondeado / ce_vi.indiceredondeado) * (100)::double precision) - (100)::double precision))::numeric, 1)
        END AS variacioninteranualredondeada,
        CASE
            WHEN (ce_va.indiceredondeado = (0)::double precision) THEN NULL::numeric
            ELSE round(((((ce.indiceredondeado / ce_va.indiceredondeado) * (100)::double precision) - (100)::double precision))::numeric, 1)
        END AS variacionacumuladaanualredondeada,
    g.nombregrupo AS nombre,
    g.nivel
   FROM (((((((cvp.calgru_empalme ce
     JOIN cvp.parametros p ON (p.unicoregistro))
     LEFT JOIN cvp.grupos g ON ((((ce.agrupacion)::text = (g.agrupacion)::text) AND ((ce.grupo)::text = (g.grupo)::text))))
     LEFT JOIN cvp.calculos c ON ((((ce.periodo)::text = (c.periodo)::text) AND (ce.calculo = c.calculo) AND ((c.periodo)::text > (p.periodo_empalme)::text))))
     LEFT JOIN cvp.calculos_b1112 cb ON ((((ce.periodo)::text = (cb.periodo)::text) AND (ce.calculo = cb.calculoprincipal_b21) AND ((cb.periodo)::text <= (p.periodo_empalme)::text))))
     LEFT JOIN cvp.calgru_empalme ce_a ON ((((ce_a.periodo)::text = (COALESCE(c.periodoanterior, cb.periodoanterior))::text) AND (ce_a.calculo = COALESCE(c.calculoanterior, cb.calculoprincipal_b21)) AND ((ce_a.agrupacion)::text = (ce.agrupacion)::text) AND ((ce_a.grupo)::text = (ce.grupo)::text))))
     LEFT JOIN cvp.calgru_empalme ce_vi ON ((((ce_vi.agrupacion)::text = (ce.agrupacion)::text) AND ((ce_vi.grupo)::text = (ce.grupo)::text) AND (ce_vi.calculo = COALESCE(c.calculoanterior, cb.calculoprincipal_b21)) AND ((ce_vi.periodo)::text = cvp.periodo_igual_mes_anno_anterior((ce.periodo)::text)))))
     LEFT JOIN cvp.calgru_empalme ce_va ON ((((ce_va.agrupacion)::text = (ce.agrupacion)::text) AND ((ce_va.grupo)::text = (ce.grupo)::text) AND (ce_va.calculo = COALESCE(c.calculoanterior, cb.calculoprincipal_b21)) AND ((ce_va.periodo)::text = (('a'::text || (((substr((COALESCE(ce.periodo))::text, 2, 4))::integer - 1))::text) || 'm12'::text)))));

ALTER TABLE cvp.calgru_b1112_b21_vw OWNER TO cvpowner;
GRANT SELECT ON TABLE cvp.calgru_b1112_b21_vw TO cvp_administrador;
