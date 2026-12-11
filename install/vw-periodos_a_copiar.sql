CREATE OR REPLACE VIEW cvp.periodos_a_copiar AS
 SELECT periodo
   FROM cvp.periodos
  WHERE ((periodo)::text = 'a2022m06'::text);

ALTER TABLE cvp.periodos_a_copiar OWNER TO cvpowner;
GRANT SELECT ON TABLE cvp.periodos_a_copiar TO cvp_administrador;
