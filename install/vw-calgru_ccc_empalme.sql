CREATE OR REPLACE VIEW ccc.calgru_ccc_empalme AS
 SELECT periodo,
    calculo,
    agrupacion,
    grupo,
    agrupacion_b1112,
    grupo_b1112,
    indice,
    indiceredondeado
   FROM ( SELECT c.periodo,
            c.calculo,
            c.agrupacion,
            string_agg((c.grupo)::text, '-'::text ORDER BY (c.grupo)::text) AS grupo,
            e.agrupacion_b1112,
            string_agg((e.grupo_b1112)::text, '-'::text ORDER BY (e.grupo_b1112)::text) AS grupo_b1112,
            (sum((c.indice * c.ponderador)) / sum(
                CASE
                    WHEN (c.indice IS NULL) THEN NULL::double precision
                    ELSE c.ponderador
                END)) AS indice,
            round(((sum((c.indice * c.ponderador)) / sum(
                CASE
                    WHEN (c.indice IS NULL) THEN NULL::double precision
                    ELSE c.ponderador
                END)))::numeric, 2) AS indiceredondeado
           FROM (((cvp.calgru c
             JOIN cvp.parametros p ON (p.unicoregistro))
             JOIN cvp.calculos_def cd ON ((c.calculo = cd.calculo)))
             JOIN ccc.empalme_ccc_b1112 e ON ((((c.agrupacion)::text = (e.agrupacion_b21)::text) AND ((c.grupo)::text = (e.grupo_b21)::text))))
          WHERE (cd.principal AND ((c.periodo)::text > (p.periodo_empalme)::text))
          GROUP BY c.periodo, c.calculo, c.agrupacion, e.agrupacion_b1112, e.agrupamiento
        UNION
         SELECT c.periodo,
            c.calculo,
            c.agrupacion,
            c.grupo,
            c.agrupacion_b1112,
            c.grupo_b1112,
            c.indice,
            c.indiceredondeado
           FROM ccc.calgru_ccc_b1112_b21 c) q;

ALTER TABLE ccc.calgru_ccc_empalme OWNER TO cvpowner;
GRANT SELECT ON TABLE ccc.calgru_ccc_empalme TO ccc_analista;
GRANT SELECT ON TABLE ccc.calgru_ccc_empalme TO cvp_administrador;
