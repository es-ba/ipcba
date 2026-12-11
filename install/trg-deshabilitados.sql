-- disparadores que en producción están deshabilitados
ALTER TABLE cvp.agrupaciones DISABLE TRIGGER agrupaciones_fijas_trg;
ALTER TABLE cvp.grupos DISABLE TRIGGER agrupaciones_fijas_trg;
ALTER TABLE cvp.relvis DISABLE TRIGGER relvis_fechas_visita_trg;
ALTER TABLE cvp.relvis DISABLE TRIGGER relvis_personal_trg;
