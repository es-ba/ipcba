CREATE OR REPLACE VIEW cvp.calgru_empalme AS
 SELECT periodo,
    calculo,
    agrupacion,
    grupo,
    indice,
    indiceredondeado
   FROM ( SELECT DISTINCT c.periodo,
            c.calculo,
            c.agrupacion,
            c.grupo,
            c.indice,
            c.indiceredondeado
           FROM (((cvp.calgru c
             JOIN cvp.parametros p ON (p.unicoregistro))
             JOIN cvp.calculos_def cd ON ((c.calculo = cd.calculo)))
             JOIN cvp.empalme_b1112 e ON ((((c.agrupacion)::text = (e.agrupacion)::text) AND ((c.grupo)::text = (e.grupo)::text))))
          WHERE (cd.principal AND ((c.periodo)::text > (p.periodo_empalme)::text))
        UNION
         SELECT c.periodo,
            c.calculo,
            c.agrupacion,
            c.grupo,
            c.indice,
            c.indiceredondeado
           FROM cvp.calgru_b1112_b21 c) q;

ALTER TABLE cvp.calgru_empalme OWNER TO cvpowner;
GRANT SELECT ON TABLE cvp.calgru_empalme TO cvp_administrador;
