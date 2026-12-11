CREATE OR REPLACE VIEW ccc.valorizacion_canasta_totales_var_ccc AS
 SELECT periodo,
    calculo,
    hogar,
    agrupacion,
    grupo,
    grupopadre,
    nivel,
    nombregrupo,
    valorhoggru,
    variacion,
    variacioninteranual,
    variacionredondeada,
    variacioninteranualredondeada
   FROM ( SELECT v.periodo,
            v.calculo,
            v.hogar,
            v.agrupacion,
            v.grupo,
            v.grupopadre,
            v.nivel,
            v.nombregrupo,
            v.valorhoggru,
                CASE
                    WHEN (v_a.valorhoggru = (0)::double precision) THEN NULL::numeric
                    ELSE ((((v.valorhoggru)::numeric / (v_a.valorhoggru)::numeric) * (100)::numeric) - (100)::numeric)
                END AS variacion,
                CASE
                    WHEN (v_b.valorhoggru = (0)::double precision) THEN NULL::numeric
                    ELSE ((((v.valorhoggru)::numeric / (v_b.valorhoggru)::numeric) * (100)::numeric) - (100)::numeric)
                END AS variacioninteranual,
            round(
                CASE
                    WHEN (v_a.valorhoggru = (0)::double precision) THEN NULL::numeric
                    ELSE ((((v.valorhoggru)::numeric / (v_a.valorhoggru)::numeric) * (100)::numeric) - (100)::numeric)
                END, 1) AS variacionredondeada,
            round(
                CASE
                    WHEN (v_b.valorhoggru = (0)::double precision) THEN NULL::numeric
                    ELSE ((((v.valorhoggru)::numeric / (v_b.valorhoggru)::numeric) * (100)::numeric) - (100)::numeric)
                END, 1) AS variacioninteranualredondeada
           FROM (((ccc.valorizacion_canasta_totales_ccc v
             JOIN cvp.periodos p ON ((v.periodo = (p.periodo)::text)))
             LEFT JOIN ccc.valorizacion_canasta_totales_ccc v_a ON (((v_a.periodo = (p.periodoanterior)::text) AND (v_a.calculo = v.calculo) AND (v_a.hogar = v.hogar) AND (v_a.agrupacion = v.agrupacion) AND (v_a.grupo = v.grupo))))
             LEFT JOIN ccc.valorizacion_canasta_totales_ccc v_b ON (((v_b.periodo = cvp.periodo_igual_mes_anno_anterior(v_a.periodo)) AND (v_b.calculo = v.calculo) AND (v_b.hogar = v.hogar) AND (v_b.agrupacion = v.agrupacion) AND (v_b.grupo = v.grupo))))) unnamed_subquery;

ALTER TABLE ccc.valorizacion_canasta_totales_var_ccc OWNER TO cvpowner;
GRANT SELECT ON TABLE ccc.valorizacion_canasta_totales_var_ccc TO ccc_analista;
GRANT SELECT ON TABLE ccc.valorizacion_canasta_totales_var_ccc TO cvp_administrador;
