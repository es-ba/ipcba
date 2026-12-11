CREATE OR REPLACE FUNCTION cvp.cb_borrar_un_producto(pproducto text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$

begin
raise notice 'Borrando tablas fijas del producto % ', pproducto;
set search_path = cvp, mant, comun, public;

INSERT INTO mant.dicprodatr_borrados select * from dicprodatr WHERE producto = pproducto;
DELETE FROM dicprodatr WHERE producto = pproducto;
INSERT INTO mant.especificaciones_borrados select * from especificaciones WHERE producto = pproducto;
DELETE FROM especificaciones WHERE producto = pproducto;
INSERT INTO mant.forprod_borrados select * from forprod WHERE producto = pproducto;
DELETE FROM forprod WHERE producto = pproducto;
INSERT INTO mant.infoextprod_borrados select * from infoextprod WHERE producto = pproducto;
DELETE FROM infoextprod WHERE producto = pproducto;
INSERT INTO mant.pb_externos_borrados select * from pb_externos WHERE producto = pproducto;
DELETE FROM pb_externos WHERE producto = pproducto;
INSERT INTO mant.prerep_borrados select * from prerep WHERE producto = pproducto;
DELETE FROM prerep WHERE producto = pproducto;
INSERT INTO mant.prodagr_borrados select * from prodagr WHERE producto = pproducto;
DELETE FROM prodagr WHERE producto = pproducto;
INSERT INTO mant.prodcantporunidcons_borrados select * from prodcantporunidcons WHERE producto = pproducto;
DELETE FROM prodcantporunidcons WHERE producto = pproducto;
INSERT INTO mant.prodatrval_borrados select * from prodatrval WHERE producto = pproducto;
DELETE FROM prodatrval WHERE producto = pproducto;
INSERT INTO mant.proddivestimac_borrados select * from proddivestimac WHERE producto = pproducto;
DELETE FROM proddivestimac WHERE producto = pproducto;
INSERT INTO mant.proddiv_borrados select * from proddiv WHERE producto = pproducto;
DELETE FROM proddiv WHERE producto = pproducto;
INSERT INTO mant.selprodatr_borrados select * from selprodatr WHERE producto = pproducto;
DELETE FROM selprodatr WHERE producto = pproducto;
INSERT INTO mant.selprod_borrados select * from selprod WHERE producto = pproducto;
DELETE FROM selprod WHERE producto = pproducto;
INSERT INTO mant.valvalatr_borrados select * from valvalatr WHERE producto = pproducto;
DELETE FROM valvalatr WHERE producto = pproducto;
INSERT INTO mant.prodatr_borrados select * from prodatr WHERE producto = pproducto;
DELETE FROM prodatr WHERE producto = pproducto;

INSERT INTO mant.productos_borrados select * from productos WHERE producto = pproducto;
DELETE FROM productos where producto = pproducto;
INSERT INTO mant.grupos_borrados select * from grupos where grupo = pproducto and esproducto = 'S';
DELETE FROM grupos where grupo = pproducto and esproducto = 'S';

raise notice 'Terminó de borrar tablas fijas del producto % ', pproducto;
end;
$function$;
