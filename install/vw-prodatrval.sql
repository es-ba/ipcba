CREATE OR REPLACE VIEW cvp.prodatrval AS
 SELECT producto,
    atributo,
    valor,
    orden,
    atributo_2,
    valor_2,
    modi_usu AS usuario,
    (modi_fec)::date AS fecha
   FROM cvp.prodatrval_edit
  WHERE activo;

GRANT SELECT ON TABLE cvp.prodatrval TO cvp_usuarios;
