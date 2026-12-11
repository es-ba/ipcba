CREATE OR REPLACE FUNCTION cvp.marcaratributoprincipal()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  mProductos RECORD;
  minorden Integer;
  cuantosPrincipales Integer;
BEGIN
  UPDATE cvp.prodatr SET esprincipal = 'N';
  FOR mProductos IN 
	SELECT p.producto, p.atributo, p.normalizable, p.tiponormalizacion, a.nombreatributo, a.tipodato, p.orden
	FROM cvp.prodatr p left join cvp.atributos a on p.atributo = a.atributo
	ORDER BY p.producto,p.normalizable DESC,p.orden
  LOOP
    SELECT count(*) Into cuantosPrincipales
      FROM cvp.prodatr 
      WHERE producto = mProductos.producto AND esprincipal = 'S';
    IF mProductos.normalizable = 'S' AND cuantosPrincipales = 0 THEN
      UPDATE cvp.prodatr SET esprincipal = 'S' 
        WHERE producto = mProductos.producto AND atributo = mProductos.atributo; 
    ELSE
      IF mProductos.tipodato = 'N' THEN
        SELECT min(p.orden) INTO minorden 
          FROM cvp.prodatr p left join cvp.atributos a on p.atributo = a.atributo
          WHERE producto = mProductos.producto AND a.tipodato = 'N';
        IF minorden = mProductos.orden AND cuantosPrincipales = 0 THEN
          UPDATE cvp.prodatr SET esprincipal = 'S' 
            WHERE producto = mProductos.producto AND atributo = mProductos.atributo;
        END IF;
      END IF;
    END IF;
  END LOOP;
END;
$function$;
