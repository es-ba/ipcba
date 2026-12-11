CREATE OR REPLACE VIEW ccc.valorizacion_canasta_ccc AS
 SELECT periodo,
    calculo,
    hogar,
    agrupacion,
    grupo,
    valorhoggru
   FROM ( SELECT c.periodo,
            c.calculo,
            c.hogar,
            c.agrupacion,
            c.grupo,
            c.valorhoggru
           FROM (ccc.calhogpargru c
             JOIN ccc.hogares_ccc h ON ((c.hogar = h.hogar)))
        UNION
         SELECT c.periodo,
            c.calculo,
            COALESCE(n.nombrennyaper, n.nnya) AS hogar,
            c.agrupacion,
            c.grupo,
            c.valorhoggru
           FROM (ccc.calhogpargru c
             JOIN ccc.nnyaper n ON ((c.hogar = n.nnya)))
        UNION
         SELECT c.periodo,
            c.calculo,
            h.hogar,
            c.agrupacion,
            c.grupo,
            sum((c.valorgru * p.unidcons)) AS valorhoggru
           FROM ((ccc.hogper h
             LEFT JOIN ccc.perfiles p ON ((h.perfil = p.perfil)))
             LEFT JOIN ccc.calgruper c ON ((c.perfil = h.perfil_equivalente)))
          GROUP BY c.periodo, c.calculo, h.hogar, c.agrupacion, c.grupo
        UNION
         SELECT c.periodo,
            c.calculo,
            COALESCE(h.nombrennyaper, h.nnya) AS hogar,
            c.agrupacion,
            c.grupo,
            (c.valorgru * p.unidcons) AS valorhoggru
           FROM ((ccc.nnyaper h
             LEFT JOIN ccc.perfiles p ON ((h.perfil = p.perfil)))
             LEFT JOIN ccc.calgruper c ON ((c.perfil = h.perfil_equivalente)))) q;

ALTER TABLE ccc.valorizacion_canasta_ccc OWNER TO cvpowner;
GRANT SELECT ON TABLE ccc.valorizacion_canasta_ccc TO ccc_analista;
GRANT SELECT ON TABLE ccc.valorizacion_canasta_ccc TO cvp_administrador;
