set search_path = cvp;

CREATE OR REPLACE FUNCTION verificar_lanzamiento_calculo_ccc()
    RETURNS trigger
    LANGUAGE 'plpgsql'
    SECURITY DEFINER
AS $BODY$
DECLARE
  dummy text;
BEGIN
  if TG_OP='UPDATE' then
    if OLD.fechacalculo_ccc is null and NEW.fechacalculo_ccc is not null
       or OLD.fechacalculo_ccc<>NEW.fechacalculo_ccc
    then
       dummy:=ccc.CalcularCCCUnPeriodo(new.periodo,new.calculo); 
    end if;
  end if;
  RETURN NEW;
END;
$BODY$;

CREATE OR REPLACE TRIGGER calculos_ccc_lan_trg
    BEFORE INSERT OR UPDATE 
    ON calculos
    FOR EACH ROW
    EXECUTE FUNCTION verificar_lanzamiento_calculo_ccc();
