CREATE OR REPLACE FUNCTION cvp.voypor(p_mensaje text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  v_prefijos text:='';
BEGIN
  INSERT INTO cvp.bitacora (que) VALUES ('voy por: '|| v_prefijos || p_mensaje);
END;
$function$;
