CREATE OR REPLACE VIEW cvp.relpantarinf_hdr_vw AS
 SELECT r.periodo,
    r.panel,
    r.tarea,
    r.informante,
    h.razon,
    r.visita,
    h.direccion,
    h.formularioshdr AS formularios,
    h.contacto,
    h.telcontacto,
    h.web,
    h.email,
    h.ordenhdr,
    h.maxperiodoinformado,
    h.modalidad,
    r.observaciones,
    r.observaciones_campo,
    r.codobservaciones,
    r.recuperos
   FROM (cvp.relpantarinf r
     LEFT JOIN cvp.hdrexportarteorica h ON ((((r.periodo)::text = (h.periodo)::text) AND (r.informante = h.informante) AND (r.visita = h.visita) AND (r.panel = h.panel) AND (r.tarea = h.tarea))))
  WHERE ((r.periodo)::text = 'a2025m10'::text);

ALTER TABLE cvp.relpantarinf_hdr_vw OWNER TO cvpowner;
GRANT SELECT ON TABLE cvp.relpantarinf_hdr_vw TO cvp_recepcionista;
GRANT SELECT ON TABLE cvp.relpantarinf_hdr_vw TO cvp_usuarios;
