CREATE OR REPLACE VIEW cvp.valorizacion_canasta_cuadros AS
 SELECT v.periodo,
    v.calculo,
    v.hogar,
    v.agrupacion,
        CASE
            WHEN ((v.grupo)::text = 'B118'::text) THEN 'B117'::character varying
            WHEN ((v.grupo)::text = 'B119'::text) THEN 'B118'::character varying
            ELSE v.grupo
        END AS grupo,
    sum(v.valorhoggru) AS valorhoggru,
    COALESCE(v.nivel, 1) AS nivel,
    v.grupopadre,
    v.grupo_n2,
        CASE
            WHEN (((g.nombregrupo)::text ~~ 'Bebidas%'::text) AND ((v.agrupacion)::text <> 'D'::text)) THEN 'Bebidas'::character varying
            ELSE g.nombregrupo
        END AS nombregrupo,
    g.nombrecanasta
   FROM (cvp.valorizacion_canasta v
     LEFT JOIN cvp.grupos g ON ((((v.agrupacion)::text = (g.agrupacion)::text) AND ((v.grupo)::text = (g.grupo)::text))))
  GROUP BY v.periodo, v.calculo, v.hogar, v.agrupacion,
        CASE
            WHEN ((v.grupo)::text = 'B118'::text) THEN 'B117'::character varying
            WHEN ((v.grupo)::text = 'B119'::text) THEN 'B118'::character varying
            ELSE v.grupo
        END, COALESCE(v.nivel, 1), v.grupopadre, v.grupo_n2,
        CASE
            WHEN (((g.nombregrupo)::text ~~ 'Bebidas%'::text) AND ((v.agrupacion)::text <> 'D'::text)) THEN 'Bebidas'::character varying
            ELSE g.nombregrupo
        END, g.nombrecanasta;

ALTER TABLE cvp.valorizacion_canasta_cuadros OWNER TO cvpowner;
GRANT SELECT ON TABLE cvp.valorizacion_canasta_cuadros TO cvp_administrador;
