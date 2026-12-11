-- otros disparadores de producción que no estaban en install/ (tomado de la estructura de producción)

CREATE OR REPLACE FUNCTION ccc.verificar_usa_propiedad()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'ccc'
AS $function$
DECLARE
  v_parprod record;
  v_new_json jsonb;
  v_meta_json jsonb;
  v_columna_config text;
  v_valor_config text;
  v_propiedad_real text;
  v_errores text[] := '{}';
BEGIN
  -- 1. Obtener la fila de configuración
  SELECT * INTO v_parprod 
  FROM parametros_propiedades 
  WHERE nombreparametro = NEW.nombreparametro;

  -- 2. Convertir registros a JSONB
  v_new_json := to_jsonb(NEW);
  v_meta_json := to_jsonb(v_parprod);

  -- 3. Recorrer DINÁMICAMENTE todas las columnas de la tabla de configuración
  -- key (v_columna_config) será el nombre del campo, value (v_valor_config) su valor
  FOR v_columna_config, v_valor_config IN SELECT * FROM jsonb_each_text(v_meta_json)
  LOOP
    -- Filtramos: ¿La columna empieza con 'usa_'?
    IF v_columna_config LIKE 'usa_%' THEN
      -- Extraemos el nombre de la propiedad real (quitando el 'usa_')
      -- Ejemplo: 'usa_perfil_edad' -> 'perfil_edad'
      v_propiedad_real := substr(v_columna_config, 5);
      -- verificamos la integridad
      IF v_valor_config = 'true' THEN
        IF (v_new_json->>v_propiedad_real) IS NULL THEN
            v_errores := array_append(v_errores, format('La propiedad "%s" es obligatoria', v_propiedad_real));
        END IF;
      ELSIF v_valor_config = 'false' THEN
        IF (v_new_json->>v_propiedad_real) IS NOT NULL THEN
            v_errores := array_append(v_errores, format('La propiedad "%s" debe ser nula porque no está habilitada', v_propiedad_real));
        END IF;
      END IF;
    END IF;
  END LOOP;

  -- 4. Lanzar reporte de errores si existen
  IF array_length(v_errores, 1) > 0 THEN
    RAISE EXCEPTION 'Errores de integridad para el parámetro "%": %', 
      NEW.nombreparametro, 
      array_to_string(v_errores, ' | ');
  END IF;

  RETURN NEW;
END;
$function$;

CREATE OR REPLACE TRIGGER verificar_usa_propiedad BEFORE INSERT OR UPDATE ON ccc.parametros_ccc FOR EACH ROW EXECUTE FUNCTION ccc.verificar_usa_propiedad();

CREATE OR REPLACE FUNCTION cvp.actualizar_enc_trg()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
DECLARE
vencuestador character varying(10);
BEGIN
if TG_OP='UPDATE' then
  vencuestador := old.encuestador;
else
  vencuestador := null;
end if;
if vencuestador is distinct from new.encuestador then
   UPDATE cvp.relvis set encuestador = new.encuestador WHERE periodo = new.periodo and panel = new.panel and tarea = new.tarea;
end if;
RETURN NEW;
END;
$function$;

CREATE OR REPLACE TRIGGER actualizar_enc BEFORE INSERT OR UPDATE ON cvp.relenc FOR EACH ROW EXECUTE FUNCTION cvp.actualizar_enc_trg();

CREATE OR REPLACE FUNCTION cvp.actualizar_nombrecalle_informante_trg()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
DECLARE
BEGIN
  IF NEW.nombrecalle IS DISTINCT FROM OLD.nombrecalle THEN
    UPDATE cvp.informantes i 
      SET nombrecalle = NEW.nombrecalle
    WHERE i.calle = new.calle;
  END IF;
RETURN NEW;
END;
$function$;

CREATE OR REPLACE TRIGGER calles_actualizar_nombrecalle_informante_trg AFTER UPDATE ON cvp.calles FOR EACH ROW EXECUTE FUNCTION cvp.actualizar_nombrecalle_informante_trg();

CREATE OR REPLACE FUNCTION cvp.calcular_vigencia_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE 
vespositivo text;
vatributo integer;
vdiadelasemana text;
vvalornuevo text;

BEGIN
 SELECT espositivo INTO vespositivo
   FROM cvp.tipopre
   WHERE tipoprecio=NEW.tipoprecio;

 SELECT atributo INTO vatributo
   FROM prodatr pa left join atributos a using (atributo)
   WHERE pa.producto=NEW.producto and es_vigencia;
  
 SELECT valor INTO vdiadelasemana
   FROM cvp.relatr
   WHERE periodo=NEW.periodo AND 
        producto=NEW.producto AND
        observacion=NEW.observacion AND 
        informante=NEW.informante AND
        visita=NEW.visita AND
        atributo=196;
      
 IF vdiadelasemana is not null THEN
   vvalornuevo = comun.cuantos_dias_mes(new.periodo, vdiadelasemana);
 ELSE
   vvalornuevo = date_part('day', ((((substr(cvp.moverperiodos(new.periodo, 1), 2, 4) || '-') || substr(cvp.moverperiodos(new.periodo, 1), 7, 2)) || '-01')::date) - '1 day'::interval)::text;
 END IF;
 
 IF coalesce(vespositivo, 'N') = 'S' THEN
    UPDATE cvp.relatr 
      SET valor=vvalornuevo
    WHERE periodo=NEW.periodo AND 
          producto=NEW.producto AND
          observacion=NEW.observacion AND 
          informante=NEW.informante AND
          visita=NEW.visita AND
          atributo=vatributo AND
          valor IS DISTINCT FROM vvalornuevo;
 END IF;
 RETURN NEW;
 
END;
$function$;

CREATE OR REPLACE TRIGGER relpre_calcula_vigencia_trg AFTER UPDATE OF tipoprecio ON cvp.relpre FOR EACH ROW EXECUTE FUNCTION cvp.calcular_vigencia_trg();

CREATE OR REPLACE FUNCTION cvp.informantes_validacion_trg()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
  IF new.tipoinformante = 'S' AND new.cadena is null THEN
    RAISE EXCEPTION 'Tipo informante S, debe completar cadena';
    RETURN NULL;
  END IF;
  RETURN NEW;
END;
$function$;

CREATE OR REPLACE TRIGGER informantes_valida_trg BEFORE INSERT OR UPDATE ON cvp.informantes FOR EACH ROW EXECUTE FUNCTION cvp.informantes_validacion_trg();

CREATE OR REPLACE FUNCTION cvp.restaurar_atributos_blanqueados_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vatributosblanqueados RECORD;
  vblanqueonew               cvp.tipopre.registrablanqueo%type;
  vblanqueoold               cvp.tipopre.registrablanqueo%type;
BEGIN
  SELECT registrablanqueo INTO vblanqueonew
    FROM  cvp.tipopre
    WHERE tipoprecio=NEW.tipoprecio;
  SELECT registrablanqueo INTO vblanqueoold
    FROM  cvp.tipopre
    WHERE tipoprecio=OLD.tipoprecio;
  --
  IF vblanqueoold AND NOT vblanqueonew THEN
    --INSERT INTO cvp.relpresemaforo (periodo,informante,visita,producto,observacion)
    --  VALUES(NEW.periodo,NEW.informante,NEW.visita,NEW.producto, NEW.observacion);
    FOR vatributosblanqueados IN 
      SELECT b.atributo, b.valor as valorblanqueado
      FROM cvp.blaatr b
            WHERE b.periodo=NEW.periodo AND 
                  b.producto=NEW.producto AND
                  b.observacion=NEW.observacion AND 
                  b.informante=NEW.informante AND
                  b.visita=NEW.visita 
   	
    LOOP
        UPDATE cvp.relatr 
          SET valor=vatributosblanqueados.valorblanqueado
          WHERE periodo=NEW.periodo AND 
                producto=NEW.producto AND
                observacion=NEW.observacion AND 
                informante=NEW.informante AND
                visita=NEW.visita AND
                atributo=vatributosblanqueados.atributo AND 
				valor IS DISTINCT FROM vatributosblanqueados.valorblanqueado;
    END LOOP;
	--Borrado en blapre y blaatr
	DELETE FROM cvp.blaatr 
    WHERE periodo=NEW.periodo AND 
          producto=NEW.producto AND
          observacion=NEW.observacion AND 
          informante=NEW.informante AND
          visita=NEW.visita;
    DELETE FROM cvp.blapre
    WHERE periodo=NEW.periodo AND 
          producto=NEW.producto AND
          observacion=NEW.observacion AND 
          informante=NEW.informante AND
          visita=NEW.visita;
  END IF;
  --
 RETURN NEW; 
END;
$function$;

CREATE OR REPLACE TRIGGER relpre_restaurar_atributos_blanqueados_trg AFTER UPDATE OF tipoprecio ON cvp.relpre FOR EACH ROW EXECUTE FUNCTION cvp.restaurar_atributos_blanqueados_trg();

CREATE OR REPLACE FUNCTION cvp.validar_divisionhibrido_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
vhay_ti INTEGER;
vhay_pd INTEGER;

BEGIN
 IF new.divisionhibrido is not null THEN
   SELECT 1 INTO vhay_ti
      FROM cvp.tipoinf
      WHERE tipoinformante=new.divisionhibrido AND otrotipoinformante is not null;

   IF vhay_ti IS NULL THEN
     RAISE EXCEPTION 'Division para híbrido % no es una división valida ', new.divisionhibrido;
     RETURN NULL;
   END IF; 
   SELECT 1 INTO vhay_pd
      FROM cvp.proddiv
      WHERE producto=new.producto AND sindividir;

   IF vhay_pd = 1 THEN
     RAISE EXCEPTION 'El producto % es sin dividir, no puede asigarse una división ', new.producto;
     RETURN NULL;
   END IF; 
 END IF;
RETURN NEW;

END;
$function$;

CREATE OR REPLACE TRIGGER productos_divisionhibrido_trg BEFORE INSERT OR UPDATE ON cvp.productos FOR EACH ROW EXECUTE FUNCTION cvp.validar_divisionhibrido_trg();

CREATE OR REPLACE FUNCTION cvp.verificar_generar_ins_formulario()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  dummy text;
BEGIN
  IF NEW.preciosgenerados AND NEW.visita = 1 THEN
     NEW.fechageneracion:= current_timestamp(3);
     dummy:=cvp.generar_formulario(new.periodo,new.informante,new.formulario,new.fechageneracion); 
  END IF;
  UPDATE cvp.relvis SET preciosgenerados = false
  WHERE periodo = NEW.periodo AND informante = NEW.informante AND visita = NEW.visita AND formulario = NEW.formulario; 
  RETURN NEW;
END;
$function$;

CREATE OR REPLACE TRIGGER relvis_gen_ins_trg AFTER INSERT ON cvp.relvis FOR EACH ROW EXECUTE FUNCTION cvp.verificar_generar_ins_formulario();

CREATE OR REPLACE TRIGGER novpre_abi_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.novpre FOR EACH ROW EXECUTE FUNCTION cvp.verificar_ingresando();

CREATE OR REPLACE TRIGGER relpan_abi_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relpan FOR EACH ROW EXECUTE FUNCTION cvp.verificar_ingresando();

CREATE OR REPLACE TRIGGER relpre_abi_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relpre FOR EACH ROW EXECUTE FUNCTION cvp.verificar_ingresando();

CREATE OR REPLACE TRIGGER relvis_abi_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relvis FOR EACH ROW EXECUTE FUNCTION cvp.verificar_ingresando();

CREATE OR REPLACE FUNCTION cvp.verificar_procesado_lote_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$

DECLARE
 vprocesado timestamp:=null;
 vid_lote integer:= null;
BEGIN
IF TG_OP = 'DELETE' THEN
 vid_lote = OLD.id_lote;
ELSE
 vid_lote = NEW.id_lote;
END IF;
SELECT fechaprocesado INTO vprocesado 
FROM cvp.cambiopantar_lote 
WHERE id_lote = vid_lote;  
IF vprocesado IS NOT NULL THEN
   RAISE EXCEPTION 'El lote ya fue procesado, no puede cambiar el detalle';
   RETURN NULL;
END IF;
if TG_OP='DELETE' then
   RETURN OLD;
ELSE   
   RETURN NEW;
END IF;
END;
$function$;

CREATE OR REPLACE TRIGGER cambiopantar_det_abm_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.cambiopantar_det FOR EACH ROW EXECUTE FUNCTION cvp.verificar_procesado_lote_trg();

CREATE OR REPLACE FUNCTION cvp.verificar_procesar_lote_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
 vC record;
 vhabilitado boolean;
 vconflicto boolean;
 cParaRecorrerCambios cursor for
   SELECT d.periodo, d.informante, i.visita, d.panel, d.tarea, d.panel_nuevo, d.tarea_nueva
     FROM cvp.cambiopantar_det d 
     JOIN cvp.relpantarinf i ON d.periodo = i.periodo and d.informante = i.informante and d.panel = i.panel and d.tarea = i.tarea
     WHERE id_lote = NEW.id_lote;
BEGIN
  if TG_OP='UPDATE' then
    if OLD.fechaprocesado is null and NEW.fechaprocesado is not null
    then
      --activar la tarea, si no está activa    
      UPDATE cvp.tareas t SET activa = 'S' 
      FROM (SELECT distinct tarea_nueva FROM cvp.cambiopantar_det WHERE id_lote = NEW.id_lote) r
              WHERE t.tarea = r.tarea_nueva AND COALESCE(t.activa, 'N') = 'N';
      --activar la pantar, si no está activa
      UPDATE cvp.pantar pt SET activa = 'S' 
      FROM (SELECT distinct panel_nuevo, tarea_nueva FROM cvp.cambiopantar_det WHERE id_lote = NEW.id_lote) r
              WHERE pt.panel = r.panel_nuevo and pt.tarea = r.tarea_nueva AND COALESCE(pt.activa, 'N') = 'N';
      --agregar a pantar como activa, si no está
      INSERT INTO cvp.pantar (panel, tarea, activa) 
        (SELECT DISTINCT panel_nuevo, tarea_nueva, 'S' as activa 
           FROM cvp.cambiopantar_det r 
           JOIN cvp.tareas t ON r.tarea = t.tarea
           LEFT JOIN cvp.pantar pt ON r.panel_nuevo = pt.panel AND r.tarea_nueva = pt.tarea 
           WHERE t.activa = 'S' AND pt.panel is null AND id_lote = NEW.id_lote);
      --cambiar el panel, tarea en relvis
      UPDATE cvp.relvis r SET panel = panel_nuevo, tarea= tarea_nueva 
        FROM cvp.cambiopantar_det pt 
        WHERE id_lote = NEW.id_lote AND r.periodo = pt.periodo AND r.informante = pt.informante AND r.panel = pt.panel AND r.tarea = pt.tarea
         AND CASE WHEN NEW.formulario IS NOT NULL THEN r.formulario = NEW.formulario ELSE TRUE END;

      --cambiar el panel, tarea en relpantarinf
      FOR vC in cParaRecorrerCambios LOOP
        SELECT 
              b.periodo IS NOT NULL AND 
                 (b.observaciones       IS NOT NULL AND a.observaciones       <> b.observaciones       OR 
                  b.fechasalidadesde    IS NOT NULL AND a.fechasalidadesde    <> b.fechasalidadesde    OR 
                  b.fechasalidahasta    IS NOT NULL AND a.fechasalidahasta    <> b.fechasalidahasta    OR 
                  b.observaciones_campo IS NOT NULL AND a.observaciones_campo <> b.observaciones_campo OR
                  b.codobservaciones    IS NOT NULL AND a.codobservaciones    <> b.codobservaciones    OR 
                  b.recuperos           IS NOT NULL AND a.recuperos           <> b.recuperos) --está la fila con el panel nuevo-tarea nueva y hay conflicto entre lo comentado
              INTO vconflicto 
        FROM 
         (SELECT * FROM cvp.relpantarinf WHERE periodo = vC.periodo AND informante = vC.informante AND visita = vC.visita AND panel = vC.panel       AND tarea = vC.tarea      ) a
         LEFT JOIN
         (SELECT * FROM cvp.relpantarinf WHERE periodo = vC.periodo AND informante = vC.informante AND visita = vC.visita AND panel = vC.panel_nuevo AND tarea = vC.tarea_nueva) b
         ON a.periodo = b.periodo and a.informante = b.informante and a.visita = b.visita;
        IF vconflicto THEN
          --RAISE CON MENSAJE
          RAISE EXCEPTION 'Para periodo %, informante %, visita % Hay conflicto, dejar lo comentado el panel: %, tarea % (origen)',vC.periodo, vC.informante, vC.visita, vC.panel, vc.tarea;
          RETURN NULL;
        ELSE
          --BORRAR
          DELETE FROM cvp.relpantarinf WHERE periodo = vC.periodo AND informante = vC.informante AND visita = vC.visita AND panel = vC.panel_nuevo AND tarea = vC.tarea_nueva;
          --UPDATEAR
          UPDATE cvp.relpantarinf SET panel = vC.panel_nuevo, tarea = vC.tarea_nueva 
          WHERE periodo = vC.periodo AND informante = vC.informante AND visita = vC.visita AND panel = vC.panel AND tarea = vC.tarea;
        END IF;
      END LOOP;
      -- FIN cambiar el panel, tarea en relpantarinf

      --agreagar a reltar
      INSERT INTO cvp.reltar (periodo,panel,tarea,encuestador) 
        (SELECT DISTINCT v.periodo, v.panel, v.tarea, t.encuestador 
           FROM cvp.cambiopantar_det cpt
           JOIN cvp.relvis v ON cpt.periodo = v.periodo AND cpt.informante = v.informante and cpt.panel_nuevo = v.panel and cpt.tarea_nueva = v.tarea
           JOIN cvp.tareas t ON v.tarea = t.tarea
           JOIN cvp.pantar pt ON cpt.panel_nuevo = pt.panel AND cpt.tarea_nueva = pt.tarea      
           LEFT JOIN cvp.reltar rt ON v.periodo = rt.periodo and v.panel = rt.panel and v.tarea = rt.tarea  
           WHERE t.activa = 'S' AND pt.activa = 'S' and rt.periodo is null and id_lote = NEW.id_lote);
    end if;
  end if;
  RETURN NEW;
END;
$function$;

CREATE OR REPLACE TRIGGER cambiopantar_lote_proc_trg BEFORE INSERT OR UPDATE ON cvp.cambiopantar_lote FOR EACH ROW EXECUTE FUNCTION cvp.verificar_procesar_lote_trg();
