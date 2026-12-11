CREATE OR REPLACE FUNCTION cvp.tmp_validar_abrir_cerrar_calculo_trg(pesquema text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
BEGIN
EXECUTE
REPLACE($ESTA_FUNCION$
CREATE OR REPLACE FUNCTION validar_abrir_cerrar_calculo_trg()
  RETURNS trigger AS
$BODY$
DECLARE
  vPeriodo_1  text;  
  vCalculo_1  integer;
  vAbierto_1  character varying(1);
  vIngresando character varying(1); 
  vrecsig     record;
BEGIN
IF OLD.abierto IS DISTINCT FROM NEW.abierto AND NEW.abierto='N' THEN 
  SELECT periodoanterior, calculoanterior INTO vPeriodo_1, vCalculo_1
    FROM $TG_TABLE_SCHEMA.Calculos
    WHERE periodo=NEW.periodo AND calculo=NEW.calculo ;
  IF (vPeriodo_1 IS NULL AND vCalculo_1 IS NULL) OR (vPeriodo_1=NEW.periodo AND vCalculo_1=NEW.calculo) THEN -- periodo inicial
    vAbierto_1='N';
  ELSE 
    SELECT abierto INTO vAbierto_1
      FROM $TG_TABLE_SCHEMA.Calculos
      WHERE periodo=vPeriodo_1 AND calculo=vCalculo_1;
  END IF;
  SELECT ingresando INTO vIngresando
    FROM $TG_TABLE_SCHEMA.Periodos
    WHERE periodo=NEW.Periodo ;
  
--Si vAbierto_1 ='N' AND vIngresando='N' seria correcto permitir cerrar calculo
  IF vAbierto_1 ='S' OR vIngresando='S'  THEN
    RAISE EXCEPTION 'ERROR no se puede cerrar un calculo si no esta cerrado el anterior';
  END IF;
  
END IF;
--Si vAbiertosig ='S' seria correcto abrir calculo
IF OLD.abierto IS DISTINCT FROM NEW.abierto AND NEW.abierto='S' THEN 
  FOR vrecsig in
    SELECT periodo, calculo, abierto 
      FROM $TG_TABLE_SCHEMA.Calculos
      WHERE periodoanterior=NEW.Periodo AND calculoanterior=NEW.Calculo 
        AND (periodoanterior<>Periodo OR calculoanterior<>Calculo)
  LOOP
      IF vrecsig.abierto='N' THEN
        RAISE EXCEPTION 'ERROR no se puede reabrir porque el siguiente periodo "%" esta cerrado', vrecsig.periodo;
      END IF;
  END LOOP;   
END IF;
RETURN NEW;
END;$BODY$
  LANGUAGE 'plpgsql' VOLATILE SECURITY DEFINER;
ALTER FUNCTION  validar_abrir_cerrar_calculo_trg() OWNER TO cvpowner;
$ESTA_FUNCION$,'$TG_TABLE_SCHEMA',pEsquema);
-- Ejecución partida
EXECUTE
REPLACE($ESTA_FUNCION$
DROP TRIGGER IF EXISTS  calculos_controlar_abrir_cerrar_calculo_trg ON $TG_TABLE_SCHEMA.Calculos;
CREATE TRIGGER calculos_controlar_abrir_cerrar_calculo_trg
  BEFORE UPDATE
  ON $TG_TABLE_SCHEMA.Calculos
  FOR EACH ROW
  EXECUTE PROCEDURE validar_abrir_cerrar_calculo_trg();
$ESTA_FUNCION$,'$TG_TABLE_SCHEMA',pEsquema);

END;
$function$;
