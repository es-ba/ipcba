CREATE OR REPLACE VIEW cvp.control_sinvariacion2 AS
 SELECT periodo,
    informante,
    nombreinformante,
    tipoinformante,
    producto,
    nombreproducto,
    visita,
    observacion,
    panel,
    tarea,
    recepcionista,
    precionormalizado,
    sum(cantprecio) AS cantprecios,
    tipoprecio,
    comentariosrelpre,
    formulario,
    direccion,
    telcontacto,
    web,
    modalidad
   FROM ( SELECT p.periodo,
            p.informante,
            i.nombreinformante,
            i.tipoinformante,
            p.producto,
            prod.nombreproducto,
            p.visita,
            p.observacion,
            v.panel,
            v.tarea,
            v.recepcionista,
            p.precionormalizado,
            pant.periodo AS periodo_ant,
                CASE
                    WHEN (pant.precionormalizado IS NULL) THEN p.precionormalizado
                    ELSE pant.precionormalizado
                END AS precioparacontar,
                CASE
                    WHEN ((pant.precionormalizado =
                    CASE
                        WHEN (pant.precionormalizado IS NULL) THEN p.precionormalizado
                        ELSE pant.precionormalizado
                    END) AND ((pant.periodo)::text <= (p.periodo)::text)) THEN 1
                    ELSE 0
                END AS cantprecio,
            p.tipoprecio,
            p.comentariosrelpre,
            p.formulario,
            i.direccion,
            i.telcontacto,
            i.web,
            t.modalidad
           FROM ((((((cvp.relpre p
             JOIN cvp.relvis v ON ((((p.periodo)::text = (v.periodo)::text) AND (p.informante = v.informante) AND (p.visita = v.visita) AND (p.formulario = v.formulario))))
             JOIN cvp.reltar t ON ((((p.periodo)::text = (t.periodo)::text) AND (v.panel = t.panel) AND (v.tarea = t.tarea))))
             JOIN ( SELECT periodos.periodo,
                    cvp.moverperiodos((periodos.periodo)::text, '-3'::integer) AS perreferencia
                   FROM cvp.periodos
                  WHERE ((periodos.periodo)::text >= 'a2024m05'::text)) per ON (((p.periodo)::text = (per.periodo)::text)))
             JOIN cvp.relpre pant ON (((p.informante = pant.informante) AND ((p.producto)::text = (pant.producto)::text) AND (p.visita = pant.visita) AND (p.observacion = pant.observacion) AND ((p.precionormalizado = pant.precionormalizado) OR (pant.precionormalizado IS NULL) OR ((pant.precionormalizado <> p.precionormalizado) AND ((pant.periodo)::text >= per.perreferencia) AND ((pant.periodo)::text <= (p.periodo)::text))))))
             JOIN cvp.informantes i ON ((p.informante = i.informante)))
             JOIN cvp.productos prod ON (((p.producto)::text = (prod.producto)::text)))
          WHERE (p.precionormalizado IS NOT NULL)) q
  GROUP BY periodo, informante, nombreinformante, tipoinformante, producto, nombreproducto, visita, observacion, panel, tarea, recepcionista, precionormalizado, tipoprecio, comentariosrelpre, formulario, direccion, telcontacto, web, modalidad
 HAVING ((min(precioparacontar) = max(precioparacontar)) AND (sum(cantprecio) >= 4))
  ORDER BY periodo, informante, nombreinformante, tipoinformante, producto, nombreproducto, visita, observacion, panel, tarea, recepcionista, precionormalizado, tipoprecio, comentariosrelpre, formulario, direccion, telcontacto, web, modalidad;

ALTER TABLE cvp.control_sinvariacion2 OWNER TO cvpowner;
GRANT SELECT ON TABLE cvp.control_sinvariacion2 TO cvp_administrador;
GRANT SELECT ON TABLE cvp.control_sinvariacion2 TO cvp_recepcionista;
