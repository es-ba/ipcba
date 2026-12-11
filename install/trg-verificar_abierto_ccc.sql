set search_path = ccc;

CREATE OR REPLACE FUNCTION ccc.verificar_abierto_ccc()
    RETURNS trigger
    LANGUAGE 'plpgsql'
AS $BODY$
DECLARE
    vabierto_ccc varchar(1);
    vPeriodo varchar(20);
    vtabla      varchar(100);
BEGIN
    vtabla= TG_TABLE_NAME;
    IF TG_OP='DELETE' THEN
       vPeriodo:=OLD.Periodo;
    ELSE
       vPeriodo:=NEW.Periodo;
    END IF;
    SELECT abierto_ccc INTO vabierto_ccc
      FROM cvp.calculos c 
      JOIN cvp.calculos_def cd ON c.calculo = cd.calculo
      WHERE c.periodo = vPeriodo and principal;
    IF vabierto_ccc = 'N' then
        RAISE EXCEPTION 'Calculo de Canasta Cerrado. Actualizacion no permitida en tabla %',vtabla;
        RETURN NULL;
    END IF;    
    if TG_OP='DELETE' then
       RETURN OLD;
    ELSE   
       RETURN NEW;
    END IF;
END;
$BODY$;

CREATE OR REPLACE TRIGGER novservdom_abi_trg
    BEFORE INSERT OR DELETE OR UPDATE 
    ON ccc.novservdom
    FOR EACH ROW
    EXECUTE FUNCTION ccc.verificar_abierto_ccc();

set search_path = cvp, public;
