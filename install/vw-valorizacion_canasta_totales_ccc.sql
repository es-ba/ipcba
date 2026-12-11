CREATE OR REPLACE VIEW ccc.valorizacion_canasta_totales_ccc AS
 SELECT periodo,
    calculo,
    hogar,
    agrupacion,
    grupo,
    grupopadre,
    nivel,
    nombregrupo,
    valorhoggru
   FROM ( SELECT v.periodo,
            v.calculo,
            v.hogar,
            g.agrupacion,
            g.grupo_padre AS grupo,
            gc.grupopadre,
            gc.nivel,
                CASE
                    WHEN ((v.hogar ~~ '%Hogar%'::text) AND (gc.nivel = 0)) THEN gc.nombrecanasta_tot
                    ELSE gc.nombregrupo
                END AS nombregrupo,
            sum(v.valorhoggru) AS valorhoggru
           FROM ((ccc.valorizacion_canasta_ccc v
             JOIN ccc.gru_grupos_ccc g ON (((v.agrupacion = 'G'::text) AND (g.agrupacion = 'H'::text) AND (v.grupo = g.grupo))))
             JOIN ccc.grupos_ccc gc ON (((g.agrupacion = gc.agrupacion) AND (g.grupo_padre = gc.grupo))))
          GROUP BY v.periodo, v.calculo, v.hogar, g.agrupacion, g.grupo_padre,
                CASE
                    WHEN ((v.hogar ~~ '%Hogar%'::text) AND (gc.nivel = 0)) THEN gc.nombrecanasta_tot
                    ELSE gc.nombregrupo
                END, gc.grupopadre, gc.nivel
          ORDER BY v.periodo, v.calculo, v.hogar, g.agrupacion, g.grupo_padre,
                CASE
                    WHEN ((v.hogar ~~ '%Hogar%'::text) AND (gc.nivel = 0)) THEN gc.nombrecanasta_tot
                    ELSE gc.nombregrupo
                END, gc.grupopadre, gc.nivel) unnamed_subquery;

ALTER TABLE ccc.valorizacion_canasta_totales_ccc OWNER TO cvpowner;
GRANT SELECT ON TABLE ccc.valorizacion_canasta_totales_ccc TO ccc_analista;
GRANT SELECT ON TABLE ccc.valorizacion_canasta_totales_ccc TO cvp_administrador;
