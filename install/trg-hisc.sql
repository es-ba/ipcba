-- historial en his.his_campos_* (tomado de la estructura de producción)

CREATE OR REPLACE FUNCTION cvp.hisc_agrupaciones_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','agrupaciones','agrupacion','I',new.agrupacion,new.agrupacion,'I:'||comun.a_texto(new.agrupacion),new.agrupacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','agrupaciones','nombreagrupacion','I',new.agrupacion,new.agrupacion,'I:'||comun.a_texto(new.nombreagrupacion),new.nombreagrupacion);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.agrupacion IS DISTINCT FROM old.agrupacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','agrupaciones','agrupacion','U',new.agrupacion,new.agrupacion,comun.A_TEXTO(old.agrupacion)||'->'||comun.a_texto(new.agrupacion),old.agrupacion,new.agrupacion);
            END IF;    
            IF new.nombreagrupacion IS DISTINCT FROM old.nombreagrupacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','agrupaciones','nombreagrupacion','U',new.agrupacion,new.agrupacion,comun.A_TEXTO(old.nombreagrupacion)||'->'||comun.a_texto(new.nombreagrupacion),old.nombreagrupacion,new.nombreagrupacion);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','agrupaciones','agrupacion','D',old.agrupacion,old.agrupacion,'D:'||comun.a_texto(old.agrupacion),old.agrupacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','agrupaciones','nombreagrupacion','D',old.agrupacion,old.agrupacion,'D:'||comun.a_texto(old.nombreagrupacion),old.nombreagrupacion);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.agrupaciones FOR EACH ROW EXECUTE FUNCTION cvp.hisc_agrupaciones_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_atributos_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$

  DECLARE
    v_operacion text:=substr(TG_OP,1,1);
  BEGIN
    
  IF v_operacion='I' THEN
    
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
             VALUES ('cvp','atributos','atributo','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.atributo),new.atributo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
             VALUES ('cvp','atributos','nombreatributo','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.nombreatributo),new.nombreatributo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
             VALUES ('cvp','atributos','tipodato','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.tipodato),new.tipodato);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
             VALUES ('cvp','atributos','abratributo','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.abratributo),new.abratributo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
             VALUES ('cvp','atributos','escantidad','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.escantidad),new.escantidad);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
             VALUES ('cvp','atributos','unidaddemedida','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.unidaddemedida),new.unidaddemedida);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_bool)
             VALUES ('cvp','atributos','es_vigencia','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.es_vigencia),new.es_vigencia);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
             VALUES ('cvp','atributos','valorinicial','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.valorinicial),new.valorinicial);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
             VALUES ('cvp','atributos','visible','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.visible),new.visible);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
             VALUES ('cvp','atributos','separador','I',new.atributo,new.atributo,'I:'||comun.a_texto(new.separador),new.separador);

  END IF;
  IF v_operacion='U' THEN
        
        IF new.atributo IS DISTINCT FROM old.atributo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                 VALUES ('cvp','atributos','atributo','U',new.atributo,new.atributo,comun.A_TEXTO(old.atributo)||'->'||comun.a_texto(new.atributo),old.atributo,new.atributo);
        END IF;    
        IF new.nombreatributo IS DISTINCT FROM old.nombreatributo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                 VALUES ('cvp','atributos','nombreatributo','U',new.atributo,new.atributo,comun.A_TEXTO(old.nombreatributo)||'->'||comun.a_texto(new.nombreatributo),old.nombreatributo,new.nombreatributo);
        END IF;    
        IF new.tipodato IS DISTINCT FROM old.tipodato THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                 VALUES ('cvp','atributos','tipodato','U',new.atributo,new.atributo,comun.A_TEXTO(old.tipodato)||'->'||comun.a_texto(new.tipodato),old.tipodato,new.tipodato);
        END IF;    
        IF new.abratributo IS DISTINCT FROM old.abratributo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                 VALUES ('cvp','atributos','abratributo','U',new.atributo,new.atributo,comun.A_TEXTO(old.abratributo)||'->'||comun.a_texto(new.abratributo),old.abratributo,new.abratributo);
        END IF;    
        IF new.escantidad IS DISTINCT FROM old.escantidad THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                 VALUES ('cvp','atributos','escantidad','U',new.atributo,new.atributo,comun.A_TEXTO(old.escantidad)||'->'||comun.a_texto(new.escantidad),old.escantidad,new.escantidad);
        END IF;    
        IF new.unidaddemedida IS DISTINCT FROM old.unidaddemedida THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                 VALUES ('cvp','atributos','unidaddemedida','U',new.atributo,new.atributo,comun.A_TEXTO(old.unidaddemedida)||'->'||comun.a_texto(new.unidaddemedida),old.unidaddemedida,new.unidaddemedida);
        END IF;
        IF new.es_vigencia IS DISTINCT FROM old.es_vigencia THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_bool,new_bool)
                 VALUES ('cvp','atributos','es_vigencia','U',new.atributo,new.atributo,comun.A_TEXTO(old.es_vigencia)||'->'||comun.a_texto(new.es_vigencia),old.es_vigencia,new.es_vigencia);
        END IF;
        IF new.valorinicial IS DISTINCT FROM old.valorinicial THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                 VALUES ('cvp','atributos','valorinicial','U',new.atributo,new.atributo,comun.A_TEXTO(old.valorinicial)||'->'||comun.a_texto(new.valorinicial),old.valorinicial,new.valorinicial);
        END IF;    
        IF new.visible IS DISTINCT FROM old.visible THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                 VALUES ('cvp','atributos','visible','U',new.atributo,new.atributo,comun.A_TEXTO(old.visible)||'->'||comun.a_texto(new.visible),old.visible,new.visible);
        END IF;    
        IF new.separador IS DISTINCT FROM old.separador THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                 VALUES ('cvp','atributos','separador','U',new.atributo,new.atributo,comun.A_TEXTO(old.separador)||'->'||comun.a_texto(new.separador),old.separador,new.separador);
        END IF;    

  END IF;
  IF v_operacion='D' THEN
    
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
             VALUES ('cvp','atributos','atributo','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.atributo),old.atributo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
             VALUES ('cvp','atributos','nombreatributo','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.nombreatributo),old.nombreatributo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
             VALUES ('cvp','atributos','tipodato','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.tipodato),old.tipodato);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
             VALUES ('cvp','atributos','abratributo','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.abratributo),old.abratributo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
             VALUES ('cvp','atributos','escantidad','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.escantidad),old.escantidad);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
             VALUES ('cvp','atributos','unidaddemedida','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.unidaddemedida),old.unidaddemedida);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
             VALUES ('cvp','atributos','es_vigencia','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.es_vigencia),old.es_vigencia);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
             VALUES ('cvp','atributos','valorinicial','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.valorinicial),old.valorinicial);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
             VALUES ('cvp','atributos','visible','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.visible),old.visible);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
             VALUES ('cvp','atributos','separador','D',old.atributo,old.atributo,'D:'||comun.a_texto(old.separador),old.separador);
  END IF;
  
  IF v_operacion<>'D' THEN
      RETURN new;
  ELSE
      RETURN old;  
  END IF;
  END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.atributos FOR EACH ROW EXECUTE FUNCTION cvp.hisc_atributos_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_calculos_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','periodo','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','calculos','calculo','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.calculo),new.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','esperiodobase','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.esperiodobase),new.esperiodobase);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','periodoanterior','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.periodoanterior),new.periodoanterior);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','calculos','fechacalculo','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.fechacalculo),new.fechacalculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','calculos','calculoanterior','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.calculoanterior),new.calculoanterior);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','abierto','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.abierto),new.abierto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','modi_usu','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','calculos','modi_fec','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','modi_ope','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','agrupacionprincipal','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.agrupacionprincipal),new.agrupacionprincipal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','valido','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.valido),new.valido);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','calculos','pb_calculobase','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.pb_calculobase),new.pb_calculobase);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','motivocopia','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.motivocopia),new.motivocopia);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','calculos','fechageneracionexternos','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.fechageneracionexternos),new.fechageneracionexternos);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','calculos','estimacion','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.estimacion),new.estimacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','transmitir_canastas','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.transmitir_canastas),new.transmitir_canastas);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','calculos','fechatransmitircanastas','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.fechatransmitircanastas),new.fechatransmitircanastas);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','denominadordefinitivosegimp','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.denominadordefinitivosegimp),new.denominadordefinitivosegimp);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','calculos','descartedefinitivosegimp','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.descartedefinitivosegimp),new.descartedefinitivosegimp);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','calculos','hasta_panel','I',new.periodo||'|'||new.calculo,new.periodo,new.calculo,'I:'||comun.a_texto(new.hasta_panel),new.hasta_panel);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','periodo','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.calculo IS DISTINCT FROM old.calculo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','calculos','calculo','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.calculo)||'->'||comun.a_texto(new.calculo),old.calculo,new.calculo);
            END IF;    
            IF new.esperiodobase IS DISTINCT FROM old.esperiodobase THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','esperiodobase','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.esperiodobase)||'->'||comun.a_texto(new.esperiodobase),old.esperiodobase,new.esperiodobase);
            END IF;    
            IF new.periodoanterior IS DISTINCT FROM old.periodoanterior THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','periodoanterior','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.periodoanterior)||'->'||comun.a_texto(new.periodoanterior),old.periodoanterior,new.periodoanterior);
            END IF;    
            IF new.fechacalculo IS DISTINCT FROM old.fechacalculo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','calculos','fechacalculo','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.fechacalculo)||'->'||comun.a_texto(new.fechacalculo),old.fechacalculo,new.fechacalculo);
            END IF;    
            IF new.calculoanterior IS DISTINCT FROM old.calculoanterior THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','calculos','calculoanterior','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.calculoanterior)||'->'||comun.a_texto(new.calculoanterior),old.calculoanterior,new.calculoanterior);
            END IF;    
            IF new.abierto IS DISTINCT FROM old.abierto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','abierto','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.abierto)||'->'||comun.a_texto(new.abierto),old.abierto,new.abierto);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','modi_usu','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','calculos','modi_fec','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','modi_ope','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
            IF new.agrupacionprincipal IS DISTINCT FROM old.agrupacionprincipal THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','agrupacionprincipal','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.agrupacionprincipal)||'->'||comun.a_texto(new.agrupacionprincipal),old.agrupacionprincipal,new.agrupacionprincipal);
            END IF;    
            IF new.valido IS DISTINCT FROM old.valido THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','valido','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.valido)||'->'||comun.a_texto(new.valido),old.valido,new.valido);
            END IF;    
            IF new.pb_calculobase IS DISTINCT FROM old.pb_calculobase THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','calculos','pb_calculobase','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.pb_calculobase)||'->'||comun.a_texto(new.pb_calculobase),old.pb_calculobase,new.pb_calculobase);
            END IF;    
            IF new.motivocopia IS DISTINCT FROM old.motivocopia THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','motivocopia','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.motivocopia)||'->'||comun.a_texto(new.motivocopia),old.motivocopia,new.motivocopia);
            END IF;    
            IF new.fechageneracionexternos IS DISTINCT FROM old.fechageneracionexternos THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','fechageneracionexternos','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.fechageneracionexternos)||'->'||comun.a_texto(new.fechageneracionexternos),old.fechageneracionexternos,new.fechageneracionexternos);
            END IF;
            IF new.estimacion IS DISTINCT FROM old.estimacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','calculos','estimacion','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.estimacion)||'->'||comun.a_texto(new.estimacion),old.estimacion,new.estimacion);
            END IF;    
            IF new.transmitir_canastas IS DISTINCT FROM old.transmitir_canastas THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','transmitir_canastas','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.transmitir_canastas)||'->'||comun.a_texto(new.transmitir_canastas),old.transmitir_canastas,new.transmitir_canastas);
            END IF;    
            IF new.fechatransmitircanastas IS DISTINCT FROM old.fechatransmitircanastas THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','fechatransmitircanastas','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.fechatransmitircanastas)||'->'||comun.a_texto(new.fechatransmitircanastas),old.fechatransmitircanastas,new.fechatransmitircanastas);
            END IF;
            IF new.denominadordefinitivosegimp IS DISTINCT FROM old.denominadordefinitivosegimp THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','denominadordefinitivosegimp','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.denominadordefinitivosegimp)||'->'||comun.a_texto(new.denominadordefinitivosegimp),old.denominadordefinitivosegimp,new.denominadordefinitivosegimp);
            END IF;    
            IF new.descartedefinitivosegimp IS DISTINCT FROM old.descartedefinitivosegimp THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','calculos','descartedefinitivosegimp','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.descartedefinitivosegimp)||'->'||comun.a_texto(new.descartedefinitivosegimp),old.descartedefinitivosegimp,new.descartedefinitivosegimp);
            END IF;    
            IF new.hasta_panel IS DISTINCT FROM old.hasta_panel THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','calculos','hasta_panel','U',new.periodo||'|'||new.calculo,new.periodo,new.calculo,comun.A_TEXTO(old.hasta_panel)||'->'||comun.a_texto(new.hasta_panel),old.hasta_panel,new.hasta_panel);
            END IF;    
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','periodo','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','calculos','calculo','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.calculo),old.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','esperiodobase','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.esperiodobase),old.esperiodobase);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','periodoanterior','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.periodoanterior),old.periodoanterior);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','calculos','fechacalculo','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.fechacalculo),old.fechacalculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','calculos','calculoanterior','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.calculoanterior),old.calculoanterior);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','abierto','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.abierto),old.abierto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','modi_usu','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','calculos','modi_fec','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','modi_ope','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','agrupacionprincipal','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.agrupacionprincipal),old.agrupacionprincipal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','valido','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.valido),old.valido);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','calculos','pb_calculobase','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.pb_calculobase),old.pb_calculobase);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','motivocopia','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.motivocopia),old.motivocopia);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','calculos','fechageneracionexternos','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.fechageneracionexternos),old.fechageneracionexternos);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','calculos','estimacion','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.estimacion),old.estimacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','transmitir_canastas','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.transmitir_canastas),old.transmitir_canastas);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','calculos','fechatransmitircanastas','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.fechatransmitircanastas),old.fechatransmitircanastas);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','denominadordefinitivosegimp','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.denominadordefinitivosegimp),old.denominadordefinitivosegimp);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','calculos','descartedefinitivosegimp','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.descartedefinitivosegimp),old.descartedefinitivosegimp);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','calculos','hasta_panel','D',old.periodo||'|'||old.calculo,old.periodo,old.calculo,'D:'||comun.a_texto(old.hasta_panel),old.hasta_panel);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.calculos FOR EACH ROW EXECUTE FUNCTION cvp.hisc_calculos_trg();
ALTER TABLE cvp.calculos DISABLE TRIGGER hisc_trg;

CREATE OR REPLACE FUNCTION cvp.hisc_calles_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  v_operacion text:=substr(TG_OP,1,1);
BEGIN
  IF v_operacion='I' THEN
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
      VALUES ('cvp','calles','calle','I',new.calle,new.calle,'I:'||comun.a_texto(new.calle),new.calle);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
      VALUES ('cvp','calles','nombrecalle','I',new.calle,new.calle,'I:'||comun.a_texto(new.nombrecalle),new.nombrecalle);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
      VALUES ('cvp','calles','modi_usu','I',new.calle,new.calle,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_datetime)
      VALUES ('cvp','calles','modi_fec','I',new.calle,new.calle,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
      VALUES ('cvp','calles','modi_ope','I',new.calle,new.calle,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
      VALUES ('cvp','calles','alturadesde','I',new.calle,new.calle,'I:'||comun.a_texto(new.alturadesde),new.alturadesde);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
      VALUES ('cvp','calles','alturahasta','I',new.calle,new.calle,'I:'||comun.a_texto(new.alturahasta),new.alturahasta);
  END IF;
  IF v_operacion='U' THEN
    IF new.calle IS DISTINCT FROM old.calle THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
        VALUES ('cvp','calles','calle','U',new.calle,new.calle,comun.A_TEXTO(old.calle)||'->'||comun.a_texto(new.calle),old.calle,new.calle);
    END IF;
    IF new.nombrecalle IS DISTINCT FROM old.nombrecalle THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
        VALUES ('cvp','calles','nombrecalle','U',new.calle,new.calle,comun.A_TEXTO(old.nombrecalle)||'->'||comun.a_texto(new.nombrecalle),old.nombrecalle,new.nombrecalle);
    END IF;
    IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
        VALUES ('cvp','calles','modi_usu','U',new.calle,new.calle,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
    END IF;
    IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_datetime,new_datetime)
        VALUES ('cvp','calles','modi_fec','U',new.calle,new.calle,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
    END IF;
    IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
        VALUES ('cvp','calles','modi_ope','U',new.calle,new.calle,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
    END IF;
    IF new.alturadesde IS DISTINCT FROM old.alturadesde THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
        VALUES ('cvp','calles','alturadesde','U',new.calle,new.calle,comun.A_TEXTO(old.alturadesde)||'->'||comun.a_texto(new.alturadesde),old.alturadesde,new.alturadesde);
    END IF;
    IF new.alturahasta IS DISTINCT FROM old.alturahasta THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
        VALUES ('cvp','calles','alturahasta','U',new.calle,new.calle,comun.A_TEXTO(old.alturahasta)||'->'||comun.a_texto(new.alturahasta),old.alturahasta,new.alturahasta);
    END IF;
  END IF;
  IF v_operacion='D' THEN
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
      VALUES ('cvp','calles','calle','D',old.calle,old.calle,'D:'||comun.a_texto(old.calle),old.calle);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
      VALUES ('cvp','calles','nombrecalle','D',old.nombrecalle,old.nombrecalle,'D:'||comun.a_texto(old.nombrecalle),old.nombrecalle);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
      VALUES ('cvp','calles','modi_usu','D',old.calle,old.calle,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_datetime)
      VALUES ('cvp','calles','modi_fec','D',old.calle,old.calle,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
      VALUES ('cvp','calles','modi_ope','D',old.calle,old.calle,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
      VALUES ('cvp','calles','alturadesde','D',old.calle,old.calle,'D:'||comun.a_texto(old.alturadesde),old.alturadesde);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
      VALUES ('cvp','calles','alturahasta','D',old.calle,old.calle,'D:'||comun.a_texto(old.alturahasta),old.alturahasta);
  END IF;
  IF v_operacion<>'D' THEN
    RETURN new;
  ELSE
    RETURN old;
  END IF;
END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.calles FOR EACH ROW EXECUTE FUNCTION cvp.hisc_calles_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_conjuntomuestral_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','conjuntomuestral','conjuntomuestral','I',new.conjuntomuestral,new.conjuntomuestral,'I:'||comun.a_texto(new.conjuntomuestral),new.conjuntomuestral);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','conjuntomuestral','panel','I',new.conjuntomuestral,new.conjuntomuestral,'I:'||comun.a_texto(new.panel),new.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','conjuntomuestral','encuestador','I',new.conjuntomuestral,new.conjuntomuestral,'I:'||comun.a_texto(new.encuestador),new.encuestador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','conjuntomuestral','tiponegociomuestra','I',new.conjuntomuestral,new.conjuntomuestral,'I:'||comun.a_texto(new.tiponegociomuestra),new.tiponegociomuestra);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.conjuntomuestral IS DISTINCT FROM old.conjuntomuestral THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','conjuntomuestral','conjuntomuestral','U',new.conjuntomuestral,new.conjuntomuestral,comun.A_TEXTO(old.conjuntomuestral)||'->'||comun.a_texto(new.conjuntomuestral),old.conjuntomuestral,new.conjuntomuestral);
            END IF;    
            IF new.panel IS DISTINCT FROM old.panel THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','conjuntomuestral','panel','U',new.conjuntomuestral,new.conjuntomuestral,comun.A_TEXTO(old.panel)||'->'||comun.a_texto(new.panel),old.panel,new.panel);
            END IF;    
            IF new.encuestador IS DISTINCT FROM old.encuestador THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','conjuntomuestral','encuestador','U',new.conjuntomuestral,new.conjuntomuestral,comun.A_TEXTO(old.encuestador)||'->'||comun.a_texto(new.encuestador),old.encuestador,new.encuestador);
            END IF;    
            IF new.tiponegociomuestra IS DISTINCT FROM old.tiponegociomuestra THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','conjuntomuestral','tiponegociomuestra','U',new.conjuntomuestral,new.conjuntomuestral,comun.A_TEXTO(old.tiponegociomuestra)||'->'||comun.a_texto(new.tiponegociomuestra),old.tiponegociomuestra,new.tiponegociomuestra);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','conjuntomuestral','conjuntomuestral','D',old.conjuntomuestral,old.conjuntomuestral,'D:'||comun.a_texto(old.conjuntomuestral),old.conjuntomuestral);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','conjuntomuestral','panel','D',old.conjuntomuestral,old.conjuntomuestral,'D:'||comun.a_texto(old.panel),old.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','conjuntomuestral','encuestador','D',old.conjuntomuestral,old.conjuntomuestral,'D:'||comun.a_texto(old.encuestador),old.encuestador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','conjuntomuestral','tiponegociomuestra','D',old.conjuntomuestral,old.conjuntomuestral,'D:'||comun.a_texto(old.tiponegociomuestra),old.tiponegociomuestra);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.conjuntomuestral FOR EACH ROW EXECUTE FUNCTION cvp.hisc_conjuntomuestral_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_contactos_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_number)
                     VALUES ('cvp','contactos','informante','I',new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.informante),new.informante);			 
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','contactos','contacto','I'  ,new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.contacto),new.contacto);	 
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','contactos','tipo','I',new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.tipo),new.tipo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','contactos','referente','I',new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.referente),new.referente);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_datetime)
                     VALUES ('cvp','contactos','fechaalta','I',new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.fechaalta),new.fechaalta);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_datetime)
                     VALUES ('cvp','contactos','fechabaja','I',new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.fechabaja),new.fechabaja);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','contactos','visibleparaencuestador','I'  ,new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.visibleparaencuestador),new.visibleparaencuestador);	 
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','cotactos','modi_usu','I',new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_datetime)
                     VALUES ('cvp','cotactos','modi_fec','I',new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','cotactos','modi_ope','I',new.informante||'|'||new.contacto,new.informante, new.contacto,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.informante IS DISTINCT FROM old.informante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_number,new_number)
                     VALUES ('cvp','contactos','informante','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
            END IF;    
            IF new.contacto IS DISTINCT FROM old.contacto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','contactos','contacto','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.contacto)||'->'||comun.a_texto(new.contacto),old.contacto,new.contacto);
            END IF;    
            IF new.tipo IS DISTINCT FROM old.tipo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','contactos','tipo','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.tipo)||'->'||comun.a_texto(new.tipo),old.tipo,new.tipo);
            END IF;
            IF new.referente IS DISTINCT FROM old.referente THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','contactos','referente','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.referente)||'->'||comun.a_texto(new.referente),old.referente,new.referente);
            END IF;    
            IF new.fechaalta IS DISTINCT FROM old.fechaalta THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','contactos','fechaalta','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.fechaalta)||'->'||comun.a_texto(new.fechaalta),old.fechaalta,new.fechaalta);
            END IF;    
            IF new.fechabaja IS DISTINCT FROM old.fechabaja THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','contactos','fechabaja','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.fechabaja)||'->'||comun.a_texto(new.fechabaja),old.fechabaja,new.fechabaja);
            END IF;    
            IF new.visibleparaencuestador IS DISTINCT FROM old.visibleparaencuestador THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','contactos','visibleparaencuestador','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.visibleparaencuestador)||'->'||comun.a_texto(new.visibleparaencuestador),old.visibleparaencuestador,new.visibleparaencuestador);
            END IF;        
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','contactos','modi_usu','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','contactos','modi_fec','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','contactos','modi_ope','U',new.informante||'|'||new.contacto,new.informante, new.contacto,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_number)
                     VALUES ('cvp','contactos','informante','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.informante),old.informante);			 
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','contactos','contacto','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.contacto),old.contacto);			 
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','contactos','tipo','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.tipo),old.tipo);					 
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','contactos','referente','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.referente),old.referente);					 
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_datetime)
                     VALUES ('cvp','contactos','fechaalta','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.fechaalta),old.fechaalta);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_datetime)
                     VALUES ('cvp','contactos','fechabaja','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.fechabaja),old.fechabaja);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','contactos','visibleparaencuestador','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.visibleparaencuestador),old.visibleparaencuestador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','contactos','modi_usu','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_datetime)
                     VALUES ('cvp','contactos','modi_fec','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','cotactos','modi_ope','D',old.informante||'|'||old.contacto,old.informante, old.contacto,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.contactos FOR EACH ROW EXECUTE FUNCTION cvp.hisc_contactos_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_especificaciones_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','especificaciones','producto','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','especificaciones','especificacion','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.especificacion),new.especificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','especificaciones','nombreespecificacion','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.nombreespecificacion),new.nombreespecificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','especificaciones','tamannonormal','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.tamannonormal),new.tamannonormal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','especificaciones','ponderadoresp','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.ponderadoresp),new.ponderadoresp);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','especificaciones','modi_usu','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','especificaciones','modi_fec','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','especificaciones','modi_ope','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','especificaciones','envase','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.envase),new.envase);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','especificaciones','excluir','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.excluir),new.excluir);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','especificaciones','unidaddemedida','I',new.producto||'|'||new.especificacion,new.producto,new.especificacion,'I:'||comun.a_texto(new.unidaddemedida),new.unidaddemedida);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','especificaciones','producto','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.especificacion IS DISTINCT FROM old.especificacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','especificaciones','especificacion','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.especificacion)||'->'||comun.a_texto(new.especificacion),old.especificacion,new.especificacion);
            END IF;    
            IF new.nombreespecificacion IS DISTINCT FROM old.nombreespecificacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','especificaciones','nombreespecificacion','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.nombreespecificacion)||'->'||comun.a_texto(new.nombreespecificacion),old.nombreespecificacion,new.nombreespecificacion);
            END IF;    
            IF new.tamannonormal IS DISTINCT FROM old.tamannonormal THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','especificaciones','tamannonormal','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.tamannonormal)||'->'||comun.a_texto(new.tamannonormal),old.tamannonormal,new.tamannonormal);
            END IF;    
            IF new.ponderadoresp IS DISTINCT FROM old.ponderadoresp THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','especificaciones','ponderadoresp','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.ponderadoresp)||'->'||comun.a_texto(new.ponderadoresp),old.ponderadoresp,new.ponderadoresp);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','especificaciones','modi_usu','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','especificaciones','modi_fec','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','especificaciones','modi_ope','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;    
            IF new.envase IS DISTINCT FROM old.envase THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','especificaciones','envase','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.envase)||'->'||comun.a_texto(new.envase),old.envase,new.envase);
            END IF;    
            IF new.excluir IS DISTINCT FROM old.excluir THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','especificaciones','excluir','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.excluir)||'->'||comun.a_texto(new.excluir),old.excluir,new.excluir);
            END IF;    
            IF new.unidaddemedida IS DISTINCT FROM old.unidaddemedida THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','especificaciones','unidaddemedida','U',new.producto||'|'||new.especificacion,new.producto,new.especificacion,comun.A_TEXTO(old.unidaddemedida)||'->'||comun.a_texto(new.unidaddemedida),old.unidaddemedida,new.unidaddemedida);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','especificaciones','producto','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','especificaciones','especificacion','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.especificacion),old.especificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','especificaciones','nombreespecificacion','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.nombreespecificacion),old.nombreespecificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','especificaciones','tamannonormal','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.tamannonormal),old.tamannonormal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','especificaciones','ponderadoresp','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.ponderadoresp),old.ponderadoresp);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','especificaciones','modi_usu','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','especificaciones','modi_fec','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','especificaciones','modi_ope','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','especificaciones','envase','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.envase),old.envase);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','especificaciones','excluir','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.excluir),old.excluir);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','especificaciones','unidaddemedida','D',old.producto||'|'||old.especificacion,old.producto,old.especificacion,'D:'||comun.a_texto(old.unidaddemedida),old.unidaddemedida);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.especificaciones FOR EACH ROW EXECUTE FUNCTION cvp.hisc_especificaciones_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_fechas_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
   DECLARE
     v_operacion text:=substr(TG_OP,1,1);
   BEGIN
        
      IF v_operacion='I' THEN
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
               VALUES ('cvp','fechas','fecha','I',new.fecha,new.fecha,'I:'||comun.a_texto(new.fecha),new.fecha);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
               VALUES ('cvp','fechas','visible_planificacion','I',new.fecha,new.fecha,'I:'||comun.a_texto(new.visible_planificacion),new.visible_planificacion);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
               VALUES ('cvp','fechas','seleccionada_planificacion','I',new.fecha,new.fecha,'I:'||comun.a_texto(new.seleccionada_planificacion),new.seleccionada_planificacion);
      END IF;
      IF v_operacion='U' THEN
          IF new.fecha IS DISTINCT FROM old.fecha THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                   VALUES ('cvp','fechas','fecha','U',new.fecha,new.fecha,comun.A_TEXTO(old.fecha)||'->'||comun.a_texto(new.fecha),old.fecha,new.fecha);
          END IF;    
          IF new.visible_planificacion IS DISTINCT FROM old.visible_planificacion THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                   VALUES ('cvp','fechas','visible_planificacion','U',new.fecha,new.fecha,comun.A_TEXTO(old.visible_planificacion)||'->'||comun.a_texto(new.visible_planificacion),old.visible_planificacion,new.visible_planificacion);
          END IF;    
          IF new.seleccionada_planificacion IS DISTINCT FROM old.seleccionada_planificacion THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                   VALUES ('cvp','fechas','seleccionada_planificacion','U',new.fecha,new.fecha,comun.A_TEXTO(old.seleccionada_planificacion)||'->'||comun.a_texto(new.seleccionada_planificacion),old.seleccionada_planificacion,new.seleccionada_planificacion);
          END IF;    
      END IF;
      IF v_operacion='D' THEN
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
               VALUES ('cvp','fechas','fecha','D',old.fecha,old.fecha,'D:'||comun.a_texto(old.fecha),old.fecha);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
               VALUES ('cvp','fechas','visible_planificacion','D',old.fecha,old.fecha,'D:'||comun.a_texto(old.visible_planificacion),old.visible_planificacion);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
               VALUES ('cvp','fechas','seleccionada_planificacion','D',old.fecha,old.fecha,'D:'||comun.a_texto(old.seleccionada_planificacion),old.seleccionada_planificacion);
      END IF;
      IF v_operacion<>'D' THEN
        RETURN new;
      ELSE
        RETURN old;  
      END IF;
   END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.fechas FOR EACH ROW EXECUTE FUNCTION cvp.hisc_fechas_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_forinf_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','forinf','formulario','I',new.formulario||'|'||new.informante,new.formulario,new.informante,'I:'||comun.a_texto(new.formulario),new.formulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','forinf','informante','I',new.formulario||'|'||new.informante,new.formulario,new.informante,'I:'||comun.a_texto(new.informante),new.informante);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.formulario IS DISTINCT FROM old.formulario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','forinf','formulario','U',new.formulario||'|'||new.informante,new.formulario,new.informante,comun.A_TEXTO(old.formulario)||'->'||comun.a_texto(new.formulario),old.formulario,new.formulario);
            END IF;    
            IF new.informante IS DISTINCT FROM old.informante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','forinf','informante','U',new.formulario||'|'||new.informante,new.formulario,new.informante,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','forinf','formulario','D',old.formulario||'|'||old.informante,old.formulario,old.informante,'D:'||comun.a_texto(old.formulario),old.formulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','forinf','informante','D',old.formulario||'|'||old.informante,old.formulario,old.informante,'D:'||comun.a_texto(old.informante),old.informante);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.forinf FOR EACH ROW EXECUTE FUNCTION cvp.hisc_forinf_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_formularios_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','formularios','formulario','I',new.formulario,new.formulario,'I:'||comun.a_texto(new.formulario),new.formulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','formularios','nombreformulario','I',new.formulario,new.formulario,'I:'||comun.a_texto(new.nombreformulario),new.nombreformulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','formularios','soloparatipo','I',new.formulario,new.formulario,'I:'||comun.a_texto(new.soloparatipo),new.soloparatipo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','formularios','operativo','I',new.formulario,new.formulario,'I:'||comun.a_texto(new.operativo),new.operativo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','formularios','activo','I',new.formulario,new.formulario,'I:'||comun.a_texto(new.activo),new.activo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','formularios','despacho','I',new.formulario,new.formulario,'I:'||comun.a_texto(new.despacho),new.despacho);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.formulario IS DISTINCT FROM old.formulario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','formularios','formulario','U',new.formulario,new.formulario,comun.A_TEXTO(old.formulario)||'->'||comun.a_texto(new.formulario),old.formulario,new.formulario);
            END IF;    
            IF new.nombreformulario IS DISTINCT FROM old.nombreformulario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','formularios','nombreformulario','U',new.formulario,new.formulario,comun.A_TEXTO(old.nombreformulario)||'->'||comun.a_texto(new.nombreformulario),old.nombreformulario,new.nombreformulario);
            END IF;    
            IF new.soloparatipo IS DISTINCT FROM old.soloparatipo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','formularios','soloparatipo','U',new.formulario,new.formulario,comun.A_TEXTO(old.soloparatipo)||'->'||comun.a_texto(new.soloparatipo),old.soloparatipo,new.soloparatipo);
            END IF;    
            IF new.operativo IS DISTINCT FROM old.operativo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','formularios','operativo','U',new.formulario,new.formulario,comun.A_TEXTO(old.operativo)||'->'||comun.a_texto(new.operativo),old.operativo,new.operativo);
            END IF;    
            IF new.activo IS DISTINCT FROM old.activo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','formularios','activo','U',new.formulario,new.formulario,comun.A_TEXTO(old.activo)||'->'||comun.a_texto(new.activo),old.activo,new.activo);
            END IF;    
            IF new.despacho IS DISTINCT FROM old.despacho THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','formularios','despacho','U',new.formulario,new.formulario,comun.A_TEXTO(old.despacho)||'->'||comun.a_texto(new.despacho),old.despacho,new.despacho);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','formularios','formulario','D',old.formulario,old.formulario,'D:'||comun.a_texto(old.formulario),old.formulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','formularios','nombreformulario','D',old.formulario,old.formulario,'D:'||comun.a_texto(old.nombreformulario),old.nombreformulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','formularios','soloparatipo','D',old.formulario,old.formulario,'D:'||comun.a_texto(old.soloparatipo),old.soloparatipo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','formularios','operativo','D',old.formulario,old.formulario,'D:'||comun.a_texto(old.operativo),old.operativo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','formularios','activo','D',old.formulario,old.formulario,'D:'||comun.a_texto(old.activo),old.activo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','formularios','despacho','D',old.formulario,old.formulario,'D:'||comun.a_texto(old.despacho),old.despacho);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.formularios FOR EACH ROW EXECUTE FUNCTION cvp.hisc_formularios_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_grupos_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
  DECLARE
    v_operacion text:=substr(TG_OP,1,1);
  BEGIN
    
  IF v_operacion='I' THEN  
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','agrupacion','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.agrupacion),new.agrupacion);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','grupo','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.grupo),new.grupo);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','nombregrupo','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.nombregrupo),new.nombregrupo);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','grupopadre','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.grupopadre),new.grupopadre);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_number)
                 VALUES ('cvp','grupos','ponderador','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.ponderador),new.ponderador);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_number)
                 VALUES ('cvp','grupos','nivel','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.nivel),new.nivel);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','esproducto','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.esproducto),new.esproducto);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','modi_usu','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_datetime)
                 VALUES ('cvp','grupos','modi_fec','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','modi_ope','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','nombrecanasta','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.nombrecanasta),new.nombrecanasta);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','agrupacionorigen','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.agrupacionorigen),new.agrupacionorigen);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','detallarcanasta','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.detallarcanasta),new.detallarcanasta);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','explicaciongrupo','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.explicaciongrupo),new.explicaciongrupo);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                 VALUES ('cvp','grupos','responsable','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new.responsable),new.responsable);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_number)
                 VALUES ('cvp','grupos','cluster','I',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,'I:'||comun.a_texto(new."cluster"),new."cluster");
  END IF;
  IF v_operacion='U' THEN     
        IF new.agrupacion IS DISTINCT FROM old.agrupacion THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','agrupacion','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.agrupacion)||'->'||comun.a_texto(new.agrupacion),old.agrupacion,new.agrupacion);
        END IF;    
        IF new.grupo IS DISTINCT FROM old.grupo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','grupo','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.grupo)||'->'||comun.a_texto(new.grupo),old.grupo,new.grupo);
        END IF;    
        IF new.nombregrupo IS DISTINCT FROM old.nombregrupo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','nombregrupo','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.nombregrupo)||'->'||comun.a_texto(new.nombregrupo),old.nombregrupo,new.nombregrupo);
        END IF;    
        IF new.grupopadre IS DISTINCT FROM old.grupopadre THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','grupopadre','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.grupopadre)||'->'||comun.a_texto(new.grupopadre),old.grupopadre,new.grupopadre);
        END IF;    
        IF new.ponderador IS DISTINCT FROM old.ponderador THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_number,new_number)
                 VALUES ('cvp','grupos','ponderador','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.ponderador)||'->'||comun.a_texto(new.ponderador),old.ponderador,new.ponderador);
        END IF;    
        IF new.nivel IS DISTINCT FROM old.nivel THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_number,new_number)
                 VALUES ('cvp','grupos','nivel','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.nivel)||'->'||comun.a_texto(new.nivel),old.nivel,new.nivel);
        END IF;    
        IF new.esproducto IS DISTINCT FROM old.esproducto THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','esproducto','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.esproducto)||'->'||comun.a_texto(new.esproducto),old.esproducto,new.esproducto);
        END IF;    
        IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','modi_usu','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
        END IF;    
        IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','grupos','modi_fec','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
        END IF;    
        IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','modi_ope','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
        END IF;
        IF new.nombrecanasta IS DISTINCT FROM old.nombrecanasta THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','nombrecanasta','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.nombrecanasta)||'->'||comun.a_texto(new.nombrecanasta),old.nombrecanasta,new.nombrecanasta);
        END IF;
        IF new.agrupacionorigen IS DISTINCT FROM old.agrupacionorigen THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','agrupacionorigen','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.agrupacionorigen)||'->'||comun.a_texto(new.agrupacionorigen),old.agrupacionorigen,new.agrupacionorigen);
        END IF;    
        IF new.detallarcanasta IS DISTINCT FROM old.detallarcanasta THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','detallarcanasta','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.detallarcanasta)||'->'||comun.a_texto(new.detallarcanasta),old.detallarcanasta,new.detallarcanasta);
        END IF;    
        IF new.explicaciongrupo IS DISTINCT FROM old.explicaciongrupo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','explicaciongrupo','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.explicaciongrupo)||'->'||comun.a_texto(new.explicaciongrupo),old.explicaciongrupo,new.explicaciongrupo);
        END IF;    
        IF new.responsable IS DISTINCT FROM old.responsable THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                 VALUES ('cvp','grupos','responsable','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old.responsable)||'->'||comun.a_texto(new.responsable),old.responsable,new.responsable);
        END IF;    
        IF new."cluster" IS DISTINCT FROM old."cluster" THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_number,new_number)
                 VALUES ('cvp','grupos','cluster','U',new.agrupacion||'|'||new.grupo,new.agrupacion,new.grupo,comun.A_TEXTO(old."cluster")||'->'||comun.a_texto(new."cluster"),old."cluster",new."cluster");
        END IF;    
  END IF;
  IF v_operacion='D' THEN 
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','agrupacion','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.agrupacion),old.agrupacion);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','grupo','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.grupo),old.grupo);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','nombregrupo','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.nombregrupo),old.nombregrupo);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','grupopadre','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.grupopadre),old.grupopadre);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_number)
                 VALUES ('cvp','grupos','ponderador','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.ponderador),old.ponderador);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_number)
                 VALUES ('cvp','grupos','nivel','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.nivel),old.nivel);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','esproducto','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.esproducto),old.esproducto);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','modi_usu','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_datetime)
                 VALUES ('cvp','grupos','modi_fec','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','modi_ope','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','nombrecanasta','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.nombrecanasta),old.nombrecanasta);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','agrupacionorigen','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.agrupacionorigen),old.agrupacionorigen);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','detallarcanasta','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.detallarcanasta),old.detallarcanasta);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','explicaciongrupo','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.explicaciongrupo),old.explicaciongrupo);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                 VALUES ('cvp','grupos','responsable','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old.responsable),old.responsable);
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_number)
                 VALUES ('cvp','grupos','cluster','D',old.agrupacion||'|'||old.grupo,old.agrupacion,old.grupo,'D:'||comun.a_texto(old."cluster"),old."cluster");
  END IF;
  
    IF v_operacion<>'D' THEN
      RETURN new;
    ELSE
      RETURN old;  
    END IF;
  END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.grupos FOR EACH ROW EXECUTE FUNCTION cvp.hisc_grupos_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_informantes_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN

      IF v_operacion='I' THEN

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','informante','I',new.informante,new.informante,'I:'||comun.a_texto(new.informante),new.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','nombreinformante','I',new.informante,new.informante,'I:'||comun.a_texto(new.nombreinformante),new.nombreinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','nombrecalle','I',new.informante,new.informante,'I:'||comun.a_texto(new.nombrecalle),new.nombrecalle);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','tipoinformante','I',new.informante,new.informante,'I:'||comun.a_texto(new.tipoinformante),new.tipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','rubroclanae','I',new.informante,new.informante,'I:'||comun.a_texto(new.rubroclanae),new.rubroclanae);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','cadena','I',new.informante,new.informante,'I:'||comun.a_texto(new.cadena),new.cadena);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','direccion','I',new.informante,new.informante,'I:'||comun.a_texto(new.direccion),new.direccion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','modi_usu','I',new.informante,new.informante,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_datetime)
                     VALUES ('cvp','informantes','modi_fec','I',new.informante,new.informante,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','modi_ope','I',new.informante,new.informante,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','altamanualperiodo','I',new.informante,new.informante,'I:'||comun.a_texto(new.altamanualperiodo),new.altamanualperiodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','altamanualpanel','I',new.informante,new.informante,'I:'||comun.a_texto(new.altamanualpanel),new.altamanualpanel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','altamanualtarea','I',new.informante,new.informante,'I:'||comun.a_texto(new.altamanualtarea),new.altamanualtarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_datetime)
                     VALUES ('cvp','informantes','altamanualconfirmar','I',new.informante,new.informante,'I:'||comun.a_texto(new.altamanualconfirmar),new.altamanualconfirmar);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','razonsocial','I',new.informante,new.informante,'I:'||comun.a_texto(new.razonsocial),new.razonsocial);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','altura','I',new.informante,new.informante,'I:'||comun.a_texto(new.altura),new.altura);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','piso','I',new.informante,new.informante,'I:'||comun.a_texto(new.piso),new.piso);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','departamento','I',new.informante,new.informante,'I:'||comun.a_texto(new.departamento),new.departamento);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','cuit','I',new.informante,new.informante,'I:'||comun.a_texto(new.cuit),new.cuit);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','naecba','I',new.informante,new.informante,'I:'||comun.a_texto(new.naecba),new.naecba);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','totalpers','I',new.informante,new.informante,'I:'||comun.a_texto(new.totalpers),new.totalpers);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','cp','I',new.informante,new.informante,'I:'||comun.a_texto(new.cp),new.cp);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','distrito','I',new.informante,new.informante,'I:'||comun.a_texto(new.distrito),new.distrito);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','fraccion_ant','I',new.informante,new.informante,'I:'||comun.a_texto(new.fraccion_ant),new.fraccion_ant);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','radio_ant','I',new.informante,new.informante,'I:'||comun.a_texto(new.radio_ant),new.radio_ant);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','manzana_ant','I',new.informante,new.informante,'I:'||comun.a_texto(new.manzana_ant),new.manzana_ant);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','lado','I',new.informante,new.informante,'I:'||comun.a_texto(new.lado),new.lado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','obs_listador','I',new.informante,new.informante,'I:'||comun.a_texto(new.obs_listador),new.obs_listador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','nr_listador','I',new.informante,new.informante,'I:'||comun.a_texto(new.nr_listador),new.nr_listador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_datetime)
                     VALUES ('cvp','informantes','fecha_listado','I',new.informante,new.informante,'I:'||comun.a_texto(new.fecha_listado),new.fecha_listado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','grupo_listado','I',new.informante,new.informante,'I:'||comun.a_texto(new.grupo_listado),new.grupo_listado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','conjuntomuestral','I',new.informante,new.informante,'I:'||comun.a_texto(new.conjuntomuestral),new.conjuntomuestral);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','rubro','I',new.informante,new.informante,'I:'||comun.a_texto(new.rubro),new.rubro);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','ordenhdr','I',new.informante,new.informante,'I:'||comun.a_texto(new.ordenhdr),new.ordenhdr);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','cue','I',new.informante,new.informante,'I:'||comun.a_texto(new.cue),new.cue);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','idlocal','I',new.informante,new.informante,'I:'||comun.a_texto(new.idlocal),new.idlocal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','muestra','I',new.informante,new.informante,'I:'||comun.a_texto(new.muestra),new.muestra);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','contacto','I',new.informante,new.informante,'I:'||comun.a_texto(new.contacto),new.contacto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','telcontacto','I',new.informante,new.informante,'I:'||comun.a_texto(new.telcontacto),new.telcontacto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','barrio','I',new.informante,new.informante,'I:'||comun.a_texto(new.barrio),new.barrio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','comuna','I',new.informante,new.informante,'I:'||comun.a_texto(new.comuna),new.comuna);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','fraccion','I',new.informante,new.informante,'I:'||comun.a_texto(new.fraccion),new.fraccion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','radio','I',new.informante,new.informante,'I:'||comun.a_texto(new.radio),new.radio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','manzana','I',new.informante,new.informante,'I:'||comun.a_texto(new.manzana),new.manzana);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','depto','I',new.informante,new.informante,'I:'||comun.a_texto(new.depto),new.depto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','pc_anio','I',new.informante,new.informante,'I:'||comun.a_texto(new.pc_anio),new.pc_anio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','web','I',new.informante,new.informante,'I:'||comun.a_texto(new.web),new.web);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','email','I',new.informante,new.informante,'I:'||comun.a_texto(new.email),new.email);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_bool)
                     VALUES ('cvp','informantes','habilitar_prioritario','I',new.informante,new.informante,'I:'||comun.a_texto(new.habilitar_prioritario),new.habilitar_prioritario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','grupo_prioridad','I',new.informante,new.informante,'I:'||comun.a_texto(new.grupo_prioridad),new.grupo_prioridad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','cluster','I',new.informante,new.informante,'I:'||comun.a_texto(new."cluster"),new."cluster");
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','calle','I',new.informante,new.informante,'I:'||comun.a_texto(new."calle"),new."calle");
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','informantes','provincia','I',new.informante,new.informante,'I:'||comun.a_texto(new."provincia"),new."provincia");
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','circunselectoral','I',new.informante,new.informante,'I:'||comun.a_texto(new."circunselectoral"),new."circunselectoral");
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','longitud','I',new.informante,new.informante,'I:'||comun.a_texto(new.longitud),new.longitud);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','informantes','latitud','I',new.informante,new.informante,'I:'||comun.a_texto(new.latitud),new.latitud);
      END IF;
      IF v_operacion='U' THEN

            IF new.informante IS DISTINCT FROM old.informante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','informante','U',new.informante,new.informante,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
            END IF;
            IF new.nombreinformante IS DISTINCT FROM old.nombreinformante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','nombreinformante','U',new.informante,new.informante,comun.A_TEXTO(old.nombreinformante)||'->'||comun.a_texto(new.nombreinformante),old.nombreinformante,new.nombreinformante);
            END IF;
            IF new.nombrecalle IS DISTINCT FROM old.nombrecalle THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','nombrecalle','U',new.informante,new.informante,comun.A_TEXTO(old.nombrecalle)||'->'||comun.a_texto(new.nombrecalle),old.nombrecalle,new.nombrecalle);
            END IF;
            IF new.tipoinformante IS DISTINCT FROM old.tipoinformante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','tipoinformante','U',new.informante,new.informante,comun.A_TEXTO(old.tipoinformante)||'->'||comun.a_texto(new.tipoinformante),old.tipoinformante,new.tipoinformante);
            END IF;
            IF new.rubroclanae IS DISTINCT FROM old.rubroclanae THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','rubroclanae','U',new.informante,new.informante,comun.A_TEXTO(old.rubroclanae)||'->'||comun.a_texto(new.rubroclanae),old.rubroclanae,new.rubroclanae);
            END IF;
            IF new.cadena IS DISTINCT FROM old.cadena THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','cadena','U',new.informante,new.informante,comun.A_TEXTO(old.cadena)||'->'||comun.a_texto(new.cadena),old.cadena,new.cadena);
            END IF;
            IF new.direccion IS DISTINCT FROM old.direccion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','direccion','U',new.informante,new.informante,comun.A_TEXTO(old.direccion)||'->'||comun.a_texto(new.direccion),old.direccion,new.direccion);
            END IF;
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','modi_usu','U',new.informante,new.informante,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','informantes','modi_fec','U',new.informante,new.informante,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','modi_ope','U',new.informante,new.informante,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
            IF new.altamanualperiodo IS DISTINCT FROM old.altamanualperiodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','altamanualperiodo','U',new.informante,new.informante,comun.A_TEXTO(old.altamanualperiodo)||'->'||comun.a_texto(new.altamanualperiodo),old.altamanualperiodo,new.altamanualperiodo);
            END IF;
            IF new.altamanualpanel IS DISTINCT FROM old.altamanualpanel THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','altamanualpanel','U',new.informante,new.informante,comun.A_TEXTO(old.altamanualpanel)||'->'||comun.a_texto(new.altamanualpanel),old.altamanualpanel,new.altamanualpanel);
            END IF;
            IF new.altamanualtarea IS DISTINCT FROM old.altamanualtarea THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','altamanualtarea','U',new.informante,new.informante,comun.A_TEXTO(old.altamanualtarea)||'->'||comun.a_texto(new.altamanualtarea),old.altamanualtarea,new.altamanualtarea);
            END IF;
            IF new.altamanualconfirmar IS DISTINCT FROM old.altamanualconfirmar THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','informantes','altamanualconfirmar','U',new.informante,new.informante,comun.A_TEXTO(old.altamanualconfirmar)||'->'||comun.a_texto(new.altamanualconfirmar),old.altamanualconfirmar,new.altamanualconfirmar);
            END IF;
            IF new.razonsocial IS DISTINCT FROM old.razonsocial THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','razonsocial','U',new.informante,new.informante,comun.A_TEXTO(old.razonsocial)||'->'||comun.a_texto(new.razonsocial),old.razonsocial,new.razonsocial);
            END IF;
            IF new.altura IS DISTINCT FROM old.altura THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','altura','U',new.informante,new.informante,comun.A_TEXTO(old.altura)||'->'||comun.a_texto(new.altura),old.altura,new.altura);
            END IF;
            IF new.piso IS DISTINCT FROM old.piso THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','piso','U',new.informante,new.informante,comun.A_TEXTO(old.piso)||'->'||comun.a_texto(new.piso),old.piso,new.piso);
            END IF;
            IF new.departamento IS DISTINCT FROM old.departamento THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','departamento','U',new.informante,new.informante,comun.A_TEXTO(old.departamento)||'->'||comun.a_texto(new.departamento),old.departamento,new.departamento);
            END IF;
            IF new.cuit IS DISTINCT FROM old.cuit THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','cuit','U',new.informante,new.informante,comun.A_TEXTO(old.cuit)||'->'||comun.a_texto(new.cuit),old.cuit,new.cuit);
            END IF;
            IF new.naecba IS DISTINCT FROM old.naecba THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','naecba','U',new.informante,new.informante,comun.A_TEXTO(old.naecba)||'->'||comun.a_texto(new.naecba),old.naecba,new.naecba);
            END IF;
            IF new.totalpers IS DISTINCT FROM old.totalpers THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','totalpers','U',new.informante,new.informante,comun.A_TEXTO(old.totalpers)||'->'||comun.a_texto(new.totalpers),old.totalpers,new.totalpers);
            END IF;

            IF new.cp IS DISTINCT FROM old.cp THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','cp','U',new.informante,new.informante,comun.A_TEXTO(old.cp)||'->'||comun.a_texto(new.cp),old.cp,new.cp);
            END IF;
            IF new.distrito IS DISTINCT FROM old.distrito THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','distrito','U',new.informante,new.informante,comun.A_TEXTO(old.distrito)||'->'||comun.a_texto(new.distrito),old.distrito,new.distrito);
            END IF;
            IF new.fraccion_ant IS DISTINCT FROM old.fraccion_ant THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','fraccion_ant','U',new.informante,new.informante,comun.A_TEXTO(old.fraccion_ant)||'->'||comun.a_texto(new.fraccion_ant),old.fraccion_ant,new.fraccion_ant);
            END IF;
            IF new.radio_ant IS DISTINCT FROM old.radio_ant THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','radio_ant','U',new.informante,new.informante,comun.A_TEXTO(old.radio_ant)||'->'||comun.a_texto(new.radio_ant),old.radio_ant,new.radio_ant);
            END IF;
            IF new.manzana_ant IS DISTINCT FROM old.manzana_ant THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','manzana_ant','U',new.informante,new.informante,comun.A_TEXTO(old.manzana_ant)||'->'||comun.a_texto(new.manzana_ant),old.manzana_ant,new.manzana_ant);
            END IF;
            IF new.lado IS DISTINCT FROM old.lado THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','lado','U',new.informante,new.informante,comun.A_TEXTO(old.lado)||'->'||comun.a_texto(new.lado),old.lado,new.lado);
            END IF;
            IF new.obs_listador IS DISTINCT FROM old.obs_listador THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','obs_listador','U',new.informante,new.informante,comun.A_TEXTO(old.obs_listador)||'->'||comun.a_texto(new.obs_listador),old.obs_listador,new.obs_listador);
            END IF;
            IF new.nr_listador IS DISTINCT FROM old.nr_listador THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','nr_listador','U',new.informante,new.informante,comun.A_TEXTO(old.nr_listador)||'->'||comun.a_texto(new.nr_listador),old.nr_listador,new.nr_listador);
            END IF;
            IF new.fecha_listado IS DISTINCT FROM old.fecha_listado THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','informantes','fecha_listado','U',new.informante,new.informante,comun.A_TEXTO(old.fecha_listado)||'->'||comun.a_texto(new.fecha_listado),old.fecha_listado,new.fecha_listado);
            END IF;
            IF new.grupo_listado IS DISTINCT FROM old.grupo_listado THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','grupo_listado','U',new.informante,new.informante,comun.A_TEXTO(old.grupo_listado)||'->'||comun.a_texto(new.grupo_listado),old.grupo_listado,new.grupo_listado);
            END IF;
            IF new.conjuntomuestral IS DISTINCT FROM old.conjuntomuestral THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','conjuntomuestral','U',new.informante,new.informante,comun.A_TEXTO(old.conjuntomuestral)||'->'||comun.a_texto(new.conjuntomuestral),old.conjuntomuestral,new.conjuntomuestral);
            END IF;
            IF new.rubro IS DISTINCT FROM old.rubro THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','rubro','U',new.informante,new.informante,comun.A_TEXTO(old.rubro)||'->'||comun.a_texto(new.rubro),old.rubro,new.rubro);
            END IF;
            IF new.ordenhdr IS DISTINCT FROM old.ordenhdr THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','ordenhdr','U',new.informante,new.informante,comun.A_TEXTO(old.ordenhdr)||'->'||comun.a_texto(new.ordenhdr),old.ordenhdr,new.ordenhdr);
            END IF;
            IF new.cue IS DISTINCT FROM old.cue THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','cue','U',new.informante,new.informante,comun.A_TEXTO(old.cue)||'->'||comun.a_texto(new.cue),old.cue,new.cue);
            END IF;
            IF new.idlocal IS DISTINCT FROM old.idlocal THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','idlocal','U',new.informante,new.informante,comun.A_TEXTO(old.idlocal)||'->'||comun.a_texto(new.idlocal),old.idlocal,new.idlocal);
            END IF;
            IF new.muestra IS DISTINCT FROM old.muestra THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','muestra','U',new.informante,new.informante,comun.A_TEXTO(old.muestra)||'->'||comun.a_texto(new.muestra),old.muestra,new.muestra);
            END IF;
            IF new.contacto IS DISTINCT FROM old.contacto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','contacto','U',new.informante,new.informante,comun.A_TEXTO(old.contacto)||'->'||comun.a_texto(new.contacto),old.contacto,new.contacto);
            END IF;
            IF new.telcontacto IS DISTINCT FROM old.telcontacto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','telcontacto','U',new.informante,new.informante,comun.A_TEXTO(old.telcontacto)||'->'||comun.a_texto(new.telcontacto),old.telcontacto,new.telcontacto);
            END IF;
            IF new.barrio IS DISTINCT FROM old.barrio THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','barrio','U',new.informante,new.informante,comun.A_TEXTO(old.barrio)||'->'||comun.a_texto(new.barrio),old.barrio,new.barrio);
            END IF;
            IF new.comuna IS DISTINCT FROM old.comuna THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','comuna','U',new.informante,new.informante,comun.A_TEXTO(old.comuna)||'->'||comun.a_texto(new.comuna),old.comuna,new.comuna);
            END IF;
            IF new.fraccion IS DISTINCT FROM old.fraccion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','fraccion','U',new.informante,new.informante,comun.A_TEXTO(old.fraccion)||'->'||comun.a_texto(new.fraccion),old.fraccion,new.fraccion);
            END IF;
            IF new.radio IS DISTINCT FROM old.radio THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','radio','U',new.informante,new.informante,comun.A_TEXTO(old.radio)||'->'||comun.a_texto(new.radio),old.radio,new.radio);
            END IF;
            IF new.manzana IS DISTINCT FROM old.manzana THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','manzana','U',new.informante,new.informante,comun.A_TEXTO(old.manzana)||'->'||comun.a_texto(new.manzana),old.manzana,new.manzana);
            END IF;
            IF new.depto IS DISTINCT FROM old.depto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','depto','U',new.informante,new.informante,comun.A_TEXTO(old.depto)||'->'||comun.a_texto(new.depto),old.depto,new.depto);
            END IF;
            IF new.pc_anio IS DISTINCT FROM old.pc_anio THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','pc_anio','U',new.informante,new.informante,comun.A_TEXTO(old.pc_anio)||'->'||comun.a_texto(new.pc_anio),old.pc_anio,new.pc_anio);
            END IF;
            IF new.web IS DISTINCT FROM old.web THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','web','U',new.informante,new.informante,comun.A_TEXTO(old.web)||'->'||comun.a_texto(new.web),old.web,new.web);
            END IF;
            IF new.email IS DISTINCT FROM old.email THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','email','U',new.informante,new.informante,comun.A_TEXTO(old.email)||'->'||comun.a_texto(new.email),old.email,new.email);
            END IF;
            IF new.habilitar_prioritario IS DISTINCT FROM old.habilitar_prioritario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_bool,new_bool)
                     VALUES ('cvp','informantes','habilitar_prioritario','U',new.informante,new.informante,comun.A_TEXTO(old.habilitar_prioritario)||'->'||comun.a_texto(new.habilitar_prioritario),old.habilitar_prioritario,new.habilitar_prioritario);
            END IF;
            IF new.grupo_prioridad IS DISTINCT FROM old.grupo_prioridad THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','grupo_prioridad','U',new.informante,new.informante,comun.A_TEXTO(old.grupo_prioridad)||'->'||comun.a_texto(new.grupo_prioridad),old.grupo_prioridad,new.grupo_prioridad);
            END IF;
            IF new."cluster" IS DISTINCT FROM old."cluster" THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','cluster','U',new.informante,new.informante,comun.A_TEXTO(old."cluster")||'->'||comun.a_texto(new."cluster"),old."cluster",new."cluster");
            END IF;
            IF new.calle IS DISTINCT FROM old.calle THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','calle','U',new.informante,new.informante,comun.A_TEXTO(old.calle)||'->'||comun.a_texto(new.calle),old.calle,new.calle);
            END IF;
            IF new.provincia IS DISTINCT FROM old.provincia THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','informantes','provincia','U',new.informante,new.informante,comun.A_TEXTO(old.provincia)||'->'||comun.a_texto(new.provincia),old.provincia,new.provincia);
            END IF;
            IF new.circunselectoral IS DISTINCT FROM old.circunselectoral THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','circunselectoral','U',new.informante,new.informante,comun.A_TEXTO(old.circunselectoral)||'->'||comun.a_texto(new.circunselectoral),old.circunselectoral,new.circunselectoral);
            END IF;
            IF new.longitud IS DISTINCT FROM old.longitud THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','longitud','U',new.informante,new.informante,comun.A_TEXTO(old.longitud)||'->'||comun.a_texto(new.longitud),old.longitud,new.longitud);
            END IF;
            IF new.latitud IS DISTINCT FROM old.latitud THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','informantes','latitud','U',new.informante,new.informante,comun.A_TEXTO(old.latitud)||'->'||comun.a_texto(new.latitud),old.latitud,new.latitud);
            END IF;
      END IF;
      IF v_operacion='D' THEN

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','informante','D',old.informante,old.informante,'D:'||comun.a_texto(old.informante),old.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','nombreinformante','D',old.informante,old.informante,'D:'||comun.a_texto(old.nombreinformante),old.nombreinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','nombrecalle','D',old.informante,old.informante,'D:'||comun.a_texto(old.nombrecalle),old.nombrecalle);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','tipoinformante','D',old.informante,old.informante,'D:'||comun.a_texto(old.tipoinformante),old.tipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','rubroclanae','D',old.informante,old.informante,'D:'||comun.a_texto(old.rubroclanae),old.rubroclanae);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','cadena','D',old.informante,old.informante,'D:'||comun.a_texto(old.cadena),old.cadena);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','direccion','D',old.informante,old.informante,'D:'||comun.a_texto(old.direccion),old.direccion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','modi_usu','D',old.informante,old.informante,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_datetime)
                     VALUES ('cvp','informantes','modi_fec','D',old.informante,old.informante,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','modi_ope','D',old.informante,old.informante,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','altamanualperiodo','D',old.informante,old.informante,'D:'||comun.a_texto(old.altamanualperiodo),old.altamanualperiodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','altamanualpanel','D',old.informante,old.informante,'D:'||comun.a_texto(old.altamanualpanel),old.altamanualpanel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','altamanualtarea','D',old.informante,old.informante,'D:'||comun.a_texto(old.altamanualtarea),old.altamanualtarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_datetime)
                     VALUES ('cvp','informantes','altamanualconfirmar','D',old.informante,old.informante,'D:'||comun.a_texto(old.altamanualconfirmar),old.altamanualconfirmar);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','razonsocial','D',old.informante,old.informante,'D:'||comun.a_texto(old.razonsocial),old.razonsocial);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','altura','D',old.informante,old.informante,'D:'||comun.a_texto(old.altura),old.altura);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','piso','D',old.informante,old.informante,'D:'||comun.a_texto(old.piso),old.piso);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','departamento','D',old.informante,old.informante,'D:'||comun.a_texto(old.departamento),old.departamento);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','cuit','D',old.informante,old.informante,'D:'||comun.a_texto(old.cuit),old.cuit);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','naecba','D',old.informante,old.informante,'D:'||comun.a_texto(old.naecba),old.naecba);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','totalpers','D',old.informante,old.informante,'D:'||comun.a_texto(old.totalpers),old.totalpers);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','cp','D',old.informante,old.informante,'D:'||comun.a_texto(old.cp),old.cp);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','distrito','D',old.informante,old.informante,'D:'||comun.a_texto(old.distrito),old.distrito);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','fraccion_ant','D',old.informante,old.informante,'D:'||comun.a_texto(old.fraccion_ant),old.fraccion_ant);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','radio_ant','D',old.informante,old.informante,'D:'||comun.a_texto(old.radio_ant),old.radio_ant);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','manzana_ant','D',old.informante,old.informante,'D:'||comun.a_texto(old.manzana_ant),old.manzana_ant);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','lado','D',old.informante,old.informante,'D:'||comun.a_texto(old.lado),old.lado);
               INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','obs_listador','D',old.informante,old.informante,'D:'||comun.a_texto(old.obs_listador),old.obs_listador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','nr_listador','D',old.informante,old.informante,'D:'||comun.a_texto(old.nr_listador),old.nr_listador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_datetime)
                     VALUES ('cvp','informantes','fecha_listado','D',old.informante,old.informante,'D:'||comun.a_texto(old.fecha_listado),old.fecha_listado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','grupo_listado','D',old.informante,old.informante,'D:'||comun.a_texto(old.grupo_listado),old.grupo_listado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','conjuntomuestral','D',old.informante,old.informante,'D:'||comun.a_texto(old.conjuntomuestral),old.conjuntomuestral);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','rubro','D',old.informante,old.informante,'D:'||comun.a_texto(old.rubro),old.rubro);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','ordenhdr','D',old.informante,old.informante,'D:'||comun.a_texto(old.ordenhdr),old.ordenhdr);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','cue','D',old.informante,old.informante,'D:'||comun.a_texto(old.cue),old.cue);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','idlocal','D',old.informante,old.informante,'D:'||comun.a_texto(old.idlocal),old.idlocal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','muestra','D',old.informante,old.informante,'D:'||comun.a_texto(old.muestra),old.muestra);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','contacto','D',old.informante,old.informante,'D:'||comun.a_texto(old.contacto),old.contacto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','telcontacto','D',old.informante,old.informante,'D:'||comun.a_texto(old.telcontacto),old.telcontacto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','barrio','D',old.informante,old.informante,'D:'||comun.a_texto(old.barrio),old.barrio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','comuna','D',old.informante,old.informante,'D:'||comun.a_texto(old.comuna),old.comuna);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','fraccion','D',old.informante,old.informante,'D:'||comun.a_texto(old.fraccion),old.fraccion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','radio','D',old.informante,old.informante,'D:'||comun.a_texto(old.radio),old.radio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','manzana','D',old.informante,old.informante,'D:'||comun.a_texto(old.manzana),old.manzana);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','depto','D',old.informante,old.informante,'D:'||comun.a_texto(old.depto),old.depto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','pc_anio','D',old.informante,old.informante,'D:'||comun.a_texto(old.pc_anio),old.pc_anio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','web','D',old.informante,old.informante,'D:'||comun.a_texto(old.web),old.web);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','email','D',old.informante,old.informante,'D:'||comun.a_texto(old.email),old.email);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_bool)
                     VALUES ('cvp','informantes','habilitar_prioritario','D',old.informante,old.informante,'D:'||comun.a_texto(old.habilitar_prioritario),old.habilitar_prioritario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','grupo_prioridad','D',old.informante,old.informante,'D:'||comun.a_texto(old.grupo_prioridad),old.grupo_prioridad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','cluster','D',old.informante,old.informante,'D:'||comun.a_texto(old."cluster"),old."cluster");
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','calle','D',old.informante,old.informante,'D:'||comun.a_texto(old."calle"),old."calle");
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','informantes','provincia','D',old.informante,old.informante,'D:'||comun.a_texto(old."provincia"),old."provincia");
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','circunselectoral','D',old.informante,old.informante,'D:'||comun.a_texto(old."circunselectoral"),old."circunselectoral");
                insert INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','longitud','D',old.informante,old.informante,'D:'||comun.a_texto(old.longitud),old.longitud);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','informantes','latitud','D',old.informante,old.informante,'D:'||comun.a_texto(old.latitud),old.latitud);
      END IF;

        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;
        END IF;
      END;

$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.informantes FOR EACH ROW EXECUTE FUNCTION cvp.hisc_informantes_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_licencias_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
   DECLARE
     v_operacion text:=substr(TG_OP,1,1);
   BEGIN
        
      IF v_operacion='I' THEN
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,new_text)
               VALUES ('cvp','licencias','persona','I',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,'I:'||comun.a_texto(new.persona),new.persona);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,new_text)
               VALUES ('cvp','licencias','fechadesde','I',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,'I:'||comun.a_texto(new.fechadesde),new.fechadesde);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,new_text)
               VALUES ('cvp','licencias','fechahasta','I',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,'I:'||comun.a_texto(new.fechahasta),new.fechahasta);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,new_text)
               VALUES ('cvp','licencias','motivo','I',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,'I:'||comun.a_texto(new.motivo),new.motivo);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,new_text)
               VALUES ('cvp','licencias','modi_usu','I',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,new_datetime)
               VALUES ('cvp','licencias','modi_fec','I',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,new_text)
               VALUES ('cvp','licencias','modi_ope','I',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
      END IF;
      IF v_operacion='U' THEN
          IF new.persona IS DISTINCT FROM old.persona THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text,new_text)
                   VALUES ('cvp','licencias','persona','U',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,comun.A_TEXTO(old.persona)||'->'||comun.a_texto(new.persona),old.persona,new.persona);
          END IF;
          IF new.fechadesde IS DISTINCT FROM old.fechadesde THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text,new_text)
                   VALUES ('cvp','licencias','fechadesde','U',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,comun.A_TEXTO(old.fechadesde)||'->'||comun.a_texto(new.fechadesde),old.fechadesde,new.fechadesde);
          END IF;
          IF new.fechahasta IS DISTINCT FROM old.fechahasta THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text,new_text)
                   VALUES ('cvp','licencias','fechahasta','U',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,comun.A_TEXTO(old.fechahasta)||'->'||comun.a_texto(new.fechahasta),old.fechahasta,new.fechahasta);
          END IF;
          IF new.motivo IS DISTINCT FROM old.motivo THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text,new_text)
                   VALUES ('cvp','licencias','motivo','U',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,comun.A_TEXTO(old.motivo)||'->'||comun.a_texto(new.motivo),old.motivo,new.motivo);
          END IF;
          IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text,new_text)
                   VALUES ('cvp','licencias','modi_usu','U',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
          END IF;    
          IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text,new_datetime)
                   VALUES ('cvp','licencias','modi_fec','U',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
          END IF;    
          IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
              INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text,new_text)
                   VALUES ('cvp','licencias','modi_ope','U',new.persona||new.fechadesde||new.fechahasta,new.persona,new.fechadesde,new.fechahasta,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
          END IF;    
      END IF;
      IF v_operacion='D' THEN
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text)
               VALUES ('cvp','licencias','persona','D',old.persona||old.fechadesde||old.fechahasta,old.persona,old.fechadesde,old.fechahasta,'D:'||comun.a_texto(old.persona),old.persona);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text)
               VALUES ('cvp','licencias','fechadesde','D',old.persona||old.fechadesde||old.fechahasta,old.persona,old.fechadesde,old.fechahasta,'D:'||comun.a_texto(old.fechadesde),old.fechadesde);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text)
               VALUES ('cvp','licencias','fechahasta','D',old.persona||old.fechadesde||old.fechahasta,old.persona,old.fechadesde,old.fechahasta,'D:'||comun.a_texto(old.fechahasta),old.fechahasta);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text)
               VALUES ('cvp','licencias','motivo','D',old.persona||old.fechadesde||old.fechahasta,old.persona,old.fechadesde,old.fechahasta,'D:'||comun.a_texto(old.motivo),old.motivo);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text)
               VALUES ('cvp','licencias','modi_usu','D',old.persona||old.fechadesde||old.fechahasta,old.persona,old.fechadesde,old.fechahasta,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_datetime)
               VALUES ('cvp','licencias','modi_fec','D',old.persona||old.fechadesde||old.fechahasta,old.persona,old.fechadesde,old.fechahasta,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
          INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_text_3,change_value,old_text)
               VALUES ('cvp','licencias','modi_ope','D',old.persona||old.fechadesde||old.fechahasta,old.persona,old.fechadesde,old.fechahasta,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
      END IF;
      IF v_operacion<>'D' THEN
        RETURN new;
      ELSE
        RETURN old;  
      END IF;
   END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.licencias FOR EACH ROW EXECUTE FUNCTION cvp.hisc_licencias_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_novobs_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novobs','periodo','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_number)
                     VALUES ('cvp','novobs','calculo','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.calculo),new.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novobs','producto','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_number)
                     VALUES ('cvp','novobs','informante','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.informante),new.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_number)
                     VALUES ('cvp','novobs','observacion','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.observacion),new.observacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novobs','estado','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.estado),new.estado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novobs','modi_usu','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_datetime)
                     VALUES ('cvp','novobs','modi_fec','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novobs','modi_ope','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novobs','usuario','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.usuario),new.usuario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novobs','revisar_recep','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.revisar_recep),new.revisar_recep);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novobs','comentarios','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.comentarios),new.comentarios);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novobs','comentarios_recep','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.comentarios_recep),new.comentarios_recep);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novobs','periodo','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.calculo IS DISTINCT FROM old.calculo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                     VALUES ('cvp','novobs','calculo','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.calculo)||'->'||comun.a_texto(new.calculo),old.calculo,new.calculo);
            END IF;    
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novobs','producto','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.informante IS DISTINCT FROM old.informante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                     VALUES ('cvp','novobs','informante','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
            END IF;    
            IF new.observacion IS DISTINCT FROM old.observacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                     VALUES ('cvp','novobs','observacion','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.observacion)||'->'||comun.a_texto(new.observacion),old.observacion,new.observacion);
            END IF;    
            IF new.estado IS DISTINCT FROM old.estado THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novobs','estado','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.estado)||'->'||comun.a_texto(new.estado),old.estado,new.estado);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novobs','modi_usu','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','novobs','modi_fec','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novobs','modi_ope','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
            IF new.usuario IS DISTINCT FROM old.usuario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novobs','usuario','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.usuario)||'->'||comun.a_texto(new.usuario),old.usuario,new.usuario);
            END IF;    
            IF new.revisar_recep IS DISTINCT FROM old.revisar_recep THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novobs','revisar_recep','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.revisar_recep)||'->'||comun.a_texto(new.revisar_recep),old.revisar_recep,new.revisar_recep);
            END IF;    
            IF new.comentarios IS DISTINCT FROM old.comentarios THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novobs','comentarios','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.comentarios)||'->'||comun.a_texto(new.comentarios),old.comentarios,new.comentarios);
            END IF;    
            IF new.comentarios_recep IS DISTINCT FROM old.comentarios_recep THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novobs','comentarios_recep','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.calculo,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.comentarios_recep)||'->'||comun.a_texto(new.comentarios_recep),old.comentarios_recep,new.comentarios_recep);
            END IF;    
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novobs','periodo','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number)
                     VALUES ('cvp','novobs','calculo','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.calculo),old.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novobs','producto','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number)
                     VALUES ('cvp','novobs','informante','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.informante),old.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number)
                     VALUES ('cvp','novobs','observacion','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.observacion),old.observacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novobs','estado','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.estado),old.estado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novobs','modi_usu','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_datetime)
                     VALUES ('cvp','novobs','modi_fec','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novobs','modi_ope','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novobs','usuario','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.usuario),old.usuario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novobs','revisar_recep','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.revisar_recep),old.revisar_recep);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novobs','comentarios','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.comentarios),old.comentarios);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novobs','comentarios_recep','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.calculo,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.comentarios_recep),old.comentarios_recep);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.novobs FOR EACH ROW EXECUTE FUNCTION cvp.hisc_novobs_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_novpre_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','NovPre','periodo','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_number)
                     VALUES ('cvp','NovPre','visita','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.visita),new.visita);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','NovPre','producto','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_number)
                     VALUES ('cvp','NovPre','informante','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.informante),new.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_number)
                     VALUES ('cvp','NovPre','observacion','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.observacion),new.observacion);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','NovPre','confirma','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.confirma),new.confirma);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','NovPre','modi_usu','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_datetime)
                     VALUES ('cvp','NovPre','modi_fec','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','NovPre','modi_ope','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','NovPre','comentarios','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.comentarios),new.comentarios);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','NovPre','usuario','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.usuario),new.usuario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','NovPre','revisar_recep','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.revisar_recep),new.revisar_recep);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','NovPre','comentarios_recep','I',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,'I:'||comun.a_texto(new.comentarios_recep),new.comentarios_recep);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','NovPre','periodo','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.visita IS DISTINCT FROM old.visita THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                     VALUES ('cvp','NovPre','visita','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.visita)||'->'||comun.a_texto(new.visita),old.visita,new.visita);
            END IF;    
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','NovPre','producto','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.informante IS DISTINCT FROM old.informante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                     VALUES ('cvp','NovPre','informante','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
            END IF;    
            IF new.observacion IS DISTINCT FROM old.observacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                     VALUES ('cvp','NovPre','observacion','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.observacion)||'->'||comun.a_texto(new.observacion),old.observacion,new.observacion);
            END IF;    

            IF new.confirma IS DISTINCT FROM old.confirma THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','NovPre','confirma','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.confirma)||'->'||comun.a_texto(new.confirma),old.confirma,new.confirma);
            END IF;    

            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','NovPre','modi_usu','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','NovPre','modi_fec','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','NovPre','modi_ope','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
            IF new.comentarios IS DISTINCT FROM old.comentarios THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','NovPre','comentarios','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.comentarios)||'->'||comun.a_texto(new.comentarios),old.comentarios,new.comentarios);
            END IF;    
            IF new.usuario IS DISTINCT FROM old.usuario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','NovPre','usuario','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.usuario)||'->'||comun.a_texto(new.usuario),old.usuario,new.usuario);
            END IF;    
            IF new.revisar_recep IS DISTINCT FROM old.revisar_recep THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','NovPre','revisar_recep','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.revisar_recep)||'->'||comun.a_texto(new.revisar_recep),old.revisar_recep,new.revisar_recep);
            END IF;    
            IF new.comentarios_recep IS DISTINCT FROM old.comentarios_recep THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','NovPre','comentarios_recep','U',new.periodo||'|'||new.visita||'|'||new.producto||'|'||new.informante||'|'||new.observacion,new.periodo,new.visita,new.producto,new.informante,new.observacion,comun.A_TEXTO(old.comentarios_recep)||'->'||comun.a_texto(new.comentarios_recep),old.comentarios_recep,new.comentarios_recep);
            END IF;    
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','NovPre','periodo','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number)
                     VALUES ('cvp','NovPre','visita','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.visita),old.visita);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','NovPre','producto','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number)
                     VALUES ('cvp','NovPre','informante','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.informante),old.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number)
                     VALUES ('cvp','NovPre','observacion','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.observacion),old.observacion);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','NovPre','confirma','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.confirma),old.confirma);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','NovPre','modi_usu','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_datetime)
                     VALUES ('cvp','NovPre','modi_fec','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','NovPre','modi_ope','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','NovPre','comentarios','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.comentarios),old.comentarios);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','NovPre','usuario','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.usuario),old.usuario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','NovPre','revisar_recep','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.revisar_recep),old.revisar_recep);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','NovPre','comentarios_recep','D',old.periodo||'|'||old.visita||'|'||old.producto||'|'||old.informante||'|'||old.observacion,old.periodo,old.visita,old.producto,old.informante,old.observacion,'D:'||comun.a_texto(old.comentarios_recep),old.comentarios_recep);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.novpre FOR EACH ROW EXECUTE FUNCTION cvp.hisc_novpre_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_novprod_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','NovProd','periodo','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','NovProd','calculo','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.calculo),new.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','NovProd','producto','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','NovProd','promedioext','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.promedioext),new.promedioext);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','NovProd','modi_usu','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
                     VALUES ('cvp','NovProd','modi_fec','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','NovProd','modi_ope','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','NovProd','variacion','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.variacion),new.variacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','NovProd','tipoexterno','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.tipoexterno),new.tipoexterno);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','NovProd','periodo','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.calculo IS DISTINCT FROM old.calculo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','NovProd','calculo','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.calculo)||'->'||comun.a_texto(new.calculo),old.calculo,new.calculo);
            END IF;    
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','NovProd','producto','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.promedioext IS DISTINCT FROM old.promedioext THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','NovProd','promedioext','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.promedioext)||'->'||comun.a_texto(new.promedioext),old.promedioext,new.promedioext);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','NovProd','modi_usu','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','NovProd','modi_fec','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','NovProd','modi_ope','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
            IF new.variacion IS DISTINCT FROM old.variacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','NovProd','variacion','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.variacion)||'->'||comun.a_texto(new.variacion),old.variacion,new.variacion);
            END IF;    
            IF new.tipoexterno IS DISTINCT FROM old.tipoexterno THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','NovProd','tipoexterno','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.tipoexterno)||'->'||comun.a_texto(new.tipoexterno),old.tipoexterno,new.tipoexterno);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','NovProd','periodo','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','NovProd','calculo','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.calculo),old.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','NovProd','producto','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','NovProd','promedioext','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.promedioext),old.promedioext);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','NovProd','modi_usu','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
                     VALUES ('cvp','NovProd','modi_fec','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','NovProd','modi_ope','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','NovProd','variacion','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.variacion),old.variacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','NovProd','tipoexterno','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.tipoexterno),old.tipoexterno);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.novprod FOR EACH ROW EXECUTE FUNCTION cvp.hisc_novprod_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_pantar_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','pantar','panel','I',new.panel||'|'||new.tarea,new.panel,new.tarea,'I:'||comun.a_texto(new.panel),new.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','pantar','tarea','I',new.panel||'|'||new.tarea,new.panel,new.tarea,'I:'||comun.a_texto(new.tarea),new.tarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','pantar','grupozonal','I',new.panel||'|'||new.tarea,new.panel,new.tarea,'I:'||comun.a_texto(new.grupozonal),new.grupozonal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','pantar','panel2009','I',new.panel||'|'||new.tarea,new.panel,new.tarea,'I:'||comun.a_texto(new.panel2009),new.panel2009);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','pantar','tamannosupervision','I',new.panel||'|'||new.tarea,new.panel,new.tarea,'I:'||comun.a_texto(new.tamannosupervision),new.tamannosupervision);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','pantar','activa','I',new.panel||'|'||new.tarea,new.panel,new.tarea,'I:'||comun.a_texto(new.activa),new.activa);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.panel IS DISTINCT FROM old.panel THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','pantar','panel','U',new.panel||'|'||new.tarea,new.panel,new.tarea,comun.A_TEXTO(old.panel)||'->'||comun.a_texto(new.panel),old.panel,new.panel);
            END IF;    
            IF new.tarea IS DISTINCT FROM old.tarea THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','pantar','tarea','U',new.panel||'|'||new.tarea,new.panel,new.tarea,comun.A_TEXTO(old.tarea)||'->'||comun.a_texto(new.tarea),old.tarea,new.tarea);
            END IF;    
            IF new.grupozonal IS DISTINCT FROM old.grupozonal THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','pantar','grupozonal','U',new.panel||'|'||new.tarea,new.panel,new.tarea,comun.A_TEXTO(old.grupozonal)||'->'||comun.a_texto(new.grupozonal),old.grupozonal,new.grupozonal);
            END IF;    
            IF new.panel2009 IS DISTINCT FROM old.panel2009 THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','pantar','panel2009','U',new.panel||'|'||new.tarea,new.panel,new.tarea,comun.A_TEXTO(old.panel2009)||'->'||comun.a_texto(new.panel2009),old.panel2009,new.panel2009);
            END IF;
            IF new.tamannosupervision IS DISTINCT FROM old.tamannosupervision THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','pantar','tamannosupervision','U',new.panel||'|'||new.tarea,new.panel,new.tarea,comun.A_TEXTO(old.tamannosupervision)||'->'||comun.a_texto(new.tamannosupervision),old.tamannosupervision,new.tamannosupervision);
            END IF;
            IF new.activa IS DISTINCT FROM old.activa THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','pantar','activa','U',new.panel||'|'||new.tarea,new.panel,new.tarea,comun.A_TEXTO(old.activa)||'->'||comun.a_texto(new.activa),old.activa,new.activa);
            END IF;    
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','pantar','panel','D',old.panel||'|'||old.tarea,old.panel,old.tarea,'D:'||comun.a_texto(old.panel),old.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','pantar','tarea','D',old.panel||'|'||old.tarea,old.panel,old.tarea,'D:'||comun.a_texto(old.tarea),old.tarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','pantar','grupozonal','D',old.panel||'|'||old.tarea,old.panel,old.tarea,'D:'||comun.a_texto(old.grupozonal),old.grupozonal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','pantar','panel2009','D',old.panel||'|'||old.tarea,old.panel,old.tarea,'D:'||comun.a_texto(old.panel2009),old.panel2009);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','pantar','tamannosupervision','D',old.panel||'|'||old.tarea,old.panel,old.tarea,'D:'||comun.a_texto(old.tamannosupervision),old.tamannosupervision);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','pantar','activa','D',old.panel||'|'||old.tarea,old.panel,old.tarea,'D:'||comun.a_texto(old.activa),old.activa);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.pantar FOR EACH ROW EXECUTE FUNCTION cvp.hisc_pantar_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_periodos_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','periodos','periodo','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_number)
                     VALUES ('cvp','periodos','ano','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.ano),new.ano);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_number)
                     VALUES ('cvp','periodos','mes','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.mes),new.mes);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_number)
                     VALUES ('cvp','periodos','visita','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.visita),new.visita);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','periodos','ingresando','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.ingresando),new.ingresando);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','periodos','periodoanterior','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.periodoanterior),new.periodoanterior);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_datetime)
                     VALUES ('cvp','periodos','fechageneracionperiodo','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.fechageneracionperiodo),new.fechageneracionperiodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','periodos','comentariosper','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.comentariosper),new.comentariosper);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_datetime)
                     VALUES ('cvp','periodos','fechacalculoprereplote1','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.fechacalculoprereplote1),new.fechacalculoprereplote1);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_datetime)
                     VALUES ('cvp','periodos','fechacalculoprereplote2','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.fechacalculoprereplote2),new.fechacalculoprereplote2);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','periodos','habilitado','I',new.periodo,new.periodo,'I:'||comun.a_texto(new.habilitado),new.habilitado);
	  END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','periodos','periodo','U',new.periodo,new.periodo,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.ano IS DISTINCT FROM old.ano THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number,new_number)
                     VALUES ('cvp','periodos','ano','U',new.periodo,new.periodo,comun.A_TEXTO(old.ano)||'->'||comun.a_texto(new.ano),old.ano,new.ano);
            END IF;    
            IF new.mes IS DISTINCT FROM old.mes THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number,new_number)
                     VALUES ('cvp','periodos','mes','U',new.periodo,new.periodo,comun.A_TEXTO(old.mes)||'->'||comun.a_texto(new.mes),old.mes,new.mes);
            END IF;    
            IF new.visita IS DISTINCT FROM old.visita THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number,new_number)
                     VALUES ('cvp','periodos','visita','U',new.periodo,new.periodo,comun.A_TEXTO(old.visita)||'->'||comun.a_texto(new.visita),old.visita,new.visita);
            END IF;    
            IF new.ingresando IS DISTINCT FROM old.ingresando THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','periodos','ingresando','U',new.periodo,new.periodo,comun.A_TEXTO(old.ingresando)||'->'||comun.a_texto(new.ingresando),old.ingresando,new.ingresando);
            END IF;    
            IF new.periodoanterior IS DISTINCT FROM old.periodoanterior THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','periodos','periodoanterior','U',new.periodo,new.periodo,comun.A_TEXTO(old.periodoanterior)||'->'||comun.a_texto(new.periodoanterior),old.periodoanterior,new.periodoanterior);
            END IF;    
            IF new.fechageneracionperiodo IS DISTINCT FROM old.fechageneracionperiodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','periodos','fechageneracionperiodo','U',new.periodo,new.periodo,comun.A_TEXTO(old.fechageneracionperiodo)||'->'||comun.a_texto(new.fechageneracionperiodo),old.fechageneracionperiodo,new.fechageneracionperiodo);
            END IF;    
            IF new.comentariosper IS DISTINCT FROM old.comentariosper THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','periodos','comentariosper','U',new.periodo,new.periodo,comun.A_TEXTO(old.comentariosper)||'->'||comun.a_texto(new.comentariosper),old.comentariosper,new.comentariosper);
            END IF;
            IF new.fechacalculoprereplote1 IS DISTINCT FROM old.fechacalculoprereplote1 THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','periodos','fechacalculoprereplote1','U',new.periodo,new.periodo,comun.A_TEXTO(old.fechacalculoprereplote1)||'->'||comun.a_texto(new.fechacalculoprereplote1),old.fechacalculoprereplote1,new.fechacalculoprereplote1);
            END IF;    
            IF new.fechacalculoprereplote2 IS DISTINCT FROM old.fechacalculoprereplote2 THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','periodos','fechacalculoprereplote2','U',new.periodo,new.periodo,comun.A_TEXTO(old.fechacalculoprereplote2)||'->'||comun.a_texto(new.fechacalculoprereplote2),old.fechacalculoprereplote2,new.fechacalculoprereplote2);
            END IF;    
            IF new.habilitado IS DISTINCT FROM old.habilitado THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','periodos','habilitado','U',new.periodo,new.periodo,comun.A_TEXTO(old.habilitado)||'->'||comun.a_texto(new.habilitado),old.habilitado,new.habilitado);
            END IF;    
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','periodos','periodo','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number)
                     VALUES ('cvp','periodos','ano','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.ano),old.ano);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number)
                     VALUES ('cvp','periodos','mes','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.mes),old.mes);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number)
                     VALUES ('cvp','periodos','visita','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.visita),old.visita);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','periodos','ingresando','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.ingresando),old.ingresando);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','periodos','periodoanterior','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.periodoanterior),old.periodoanterior);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_datetime)
                     VALUES ('cvp','periodos','fechageneracionperiodo','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.fechageneracionperiodo),old.fechageneracionperiodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','periodos','comentariosper','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.comentariosper),old.comentariosper);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_datetime)
                     VALUES ('cvp','periodos','fechacalculoprereplote1','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.fechacalculoprereplote1),old.fechacalculoprereplote1);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_datetime)
                     VALUES ('cvp','periodos','fechacalculoprereplote2','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.fechacalculoprereplote2),old.fechacalculoprereplote2);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','periodos','habilitado','D',old.periodo,old.periodo,'D:'||comun.a_texto(old.habilitado),old.habilitado);
	  END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.periodos FOR EACH ROW EXECUTE FUNCTION cvp.hisc_periodos_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_personal_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','personal','persona','I',new.persona,new.persona,'I:'||comun.a_texto(new.persona),new.persona);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','personal','labor','I',new.persona,new.persona,'I:'||comun.a_texto(new.labor),new.labor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','personal','nombre','I',new.persona,new.persona,'I:'||comun.a_texto(new.nombre),new.nombre);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','personal','apellido','I',new.persona,new.persona,'I:'||comun.a_texto(new.apellido),new.apellido);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','personal','username','I',new.persona,new.persona,'I:'||comun.a_texto(new.username),new.username);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','personal','activo','I',new.persona,new.persona,'I:'||comun.a_texto(new.activo),new.activo);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.persona IS DISTINCT FROM old.persona THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','personal','persona','U',new.persona,new.persona,comun.A_TEXTO(old.persona)||'->'||comun.a_texto(new.persona),old.persona,new.persona);
            END IF;    
            IF new.labor IS DISTINCT FROM old.labor THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','personal','labor','U',new.persona,new.persona,comun.A_TEXTO(old.labor)||'->'||comun.a_texto(new.labor),old.labor,new.labor);
            END IF;    
            IF new.nombre IS DISTINCT FROM old.nombre THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','personal','nombre','U',new.persona,new.persona,comun.A_TEXTO(old.nombre)||'->'||comun.a_texto(new.nombre),old.nombre,new.nombre);
            END IF;    
            IF new.apellido IS DISTINCT FROM old.apellido THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','personal','apellido','U',new.persona,new.persona,comun.A_TEXTO(old.apellido)||'->'||comun.a_texto(new.apellido),old.apellido,new.apellido);
            END IF;    
            IF new.username IS DISTINCT FROM old.username THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','personal','username','U',new.persona,new.persona,comun.A_TEXTO(old.username)||'->'||comun.a_texto(new.username),old.username,new.username);
            END IF;    
            IF new.activo IS DISTINCT FROM old.activo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','personal','activo','U',new.persona,new.persona,comun.A_TEXTO(old.activo)||'->'||comun.a_texto(new.activo),old.activo,new.activo);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','personal','persona','D',old.persona,old.persona,'D:'||comun.a_texto(old.persona),old.persona);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','personal','labor','D',old.persona,old.persona,'D:'||comun.a_texto(old.labor),old.labor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','personal','nombre','D',old.persona,old.persona,'D:'||comun.a_texto(old.nombre),old.nombre);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','personal','apellido','D',old.persona,old.persona,'D:'||comun.a_texto(old.apellido),old.apellido);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','personal','username','D',old.persona,old.persona,'D:'||comun.a_texto(old.username),old.username);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','personal','activo','D',old.persona,old.persona,'D:'||comun.a_texto(old.activo),old.activo);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.personal FOR EACH ROW EXECUTE FUNCTION cvp.hisc_personal_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_prerep_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,new_text)
                     VALUES ('cvp','PreRep','periodo','I',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,'I:'||new.periodo,new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,new_text)
                     VALUES ('cvp','PreRep','producto','I',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,'I:'||new.producto,new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,new_number)
                     VALUES ('cvp','PreRep','informante','I',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,'I:'||comun.a_texto(new.informante),new.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,new_text)
                     VALUES('cvp','PreRep','modi_usu','I',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,new_datetime)
                     VALUES('cvp','PreRep','modi_fec','I',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,new_text)
                     VALUES('cvp','PreRep','modi_ope','I',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);     
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','PreRep','periodo','U',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,comun.A_TEXTO(old.periodo)||'->'||
                     comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','PreRep','producto','U',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,comun.A_TEXTO(old.producto)||'->'||
                     comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.informante IS DISTINCT FROM old.informante THEN
                 INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_number,new_number)
                     VALUES ('cvp','PreRep','informante','U',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,comun.A_TEXTO(old.informante)||'->'||
                     comun.a_texto(new.informante),old.informante,new.informante);
            END IF;    
               
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                 INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','PreRep','modi_usu','U',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,comun.A_TEXTO(old.modi_usu)||'->'||
                     comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                  INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','PreRep','modi_fec','U',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,comun.A_TEXTO(old.modi_fec)||'->'||
                     comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                 INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','PreRep','modi_ope','U',new.periodo||'|'||new.producto||'|'||new.informante,new.periodo,new.producto,new.informante,comun.A_TEXTO(old.modi_ope)||'->'||
                     comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','PreRep','periodo','D',old.periodo||'|'||old.producto||'|'||old.informante,old.periodo,old.producto,old.informante,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','PreRep','producto','D',old.periodo||'|'||old.producto||'|'||old.informante,old.periodo,old.producto,old.informante,'D:'||comun.a_texto(old.producto),old.producto);  
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_number)
                     VALUES ('cvp','PreRep','informante','D',old.periodo||'|'||old.producto||'|'||old.informante,old.periodo,old.producto,old.informante,'D:'||comun.a_texto(old.informante),old.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','PreRep','modi_usu','D',old.periodo||'|'||old.producto||'|'||old.informante,old.periodo,old.producto,old.informante,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_datetime)
                     VALUES ('cvp','PreRep','modi_fec','D',old.periodo||'|'||old.producto||'|'||old.informante,old.periodo,old.producto,old.informante,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','PreRep','modi_ope','D',old.periodo||'|'||old.producto||'|'||old.informante,old.periodo,old.producto,old.informante,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);        
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.prerep FOR EACH ROW EXECUTE FUNCTION cvp.hisc_prerep_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_prodatr_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','producto','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','prodatr','atributo','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.atributo),new.atributo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','prodatr','valornormal','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.valornormal),new.valornormal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','prodatr','orden','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.orden),new.orden);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','normalizable','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.normalizable),new.normalizable);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','tiponormalizacion','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.tiponormalizacion),new.tiponormalizacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','alterable','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.alterable),new.alterable);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','prodatr','prioridad','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.prioridad),new.prioridad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','operacion','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.operacion),new.operacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','prodatr','rangodesde','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.rangodesde),new.rangodesde);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','prodatr','rangohasta','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.rangohasta),new.rangohasta);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','modi_usu','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','prodatr','modi_fec','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','modi_ope','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','prodatr','orden_calculo_especial','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.orden_calculo_especial),new.orden_calculo_especial);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','tipo_promedio','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.tipo_promedio),new.tipo_promedio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','esprincipal','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.esprincipal),new.esprincipal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','visiblenombreatributo','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.visiblenombreatributo),new.visiblenombreatributo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','otraunidaddemedida','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.otraunidaddemedida),new.otraunidaddemedida);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','opciones','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.opciones),new.opciones);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','validaropciones','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.validaropciones),new.validaropciones);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','prodatr','visible','I',new.producto||'|'||new.atributo,new.producto,new.atributo,'I:'||comun.a_texto(new.visible),new.visible);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','producto','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.atributo IS DISTINCT FROM old.atributo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','prodatr','atributo','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.atributo)||'->'||comun.a_texto(new.atributo),old.atributo,new.atributo);
            END IF;    
            IF new.valornormal IS DISTINCT FROM old.valornormal THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','prodatr','valornormal','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.valornormal)||'->'||comun.a_texto(new.valornormal),old.valornormal,new.valornormal);
            END IF;    
            IF new.orden IS DISTINCT FROM old.orden THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','prodatr','orden','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.orden)||'->'||comun.a_texto(new.orden),old.orden,new.orden);
            END IF;    
            IF new.normalizable IS DISTINCT FROM old.normalizable THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','normalizable','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.normalizable)||'->'||comun.a_texto(new.normalizable),old.normalizable,new.normalizable);
            END IF;    
            IF new.tiponormalizacion IS DISTINCT FROM old.tiponormalizacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','tiponormalizacion','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.tiponormalizacion)||'->'||comun.a_texto(new.tiponormalizacion),old.tiponormalizacion,new.tiponormalizacion);
            END IF;    
            IF new.alterable IS DISTINCT FROM old.alterable THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','alterable','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.alterable)||'->'||comun.a_texto(new.alterable),old.alterable,new.alterable);
            END IF;    
            IF new.prioridad IS DISTINCT FROM old.prioridad THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','prodatr','prioridad','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.prioridad)||'->'||comun.a_texto(new.prioridad),old.prioridad,new.prioridad);
            END IF;    
            IF new.operacion IS DISTINCT FROM old.operacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','operacion','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.operacion)||'->'||comun.a_texto(new.operacion),old.operacion,new.operacion);
            END IF;    
            IF new.rangodesde IS DISTINCT FROM old.rangodesde THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','prodatr','rangodesde','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.rangodesde)||'->'||comun.a_texto(new.rangodesde),old.rangodesde,new.rangodesde);
            END IF;    
            IF new.rangohasta IS DISTINCT FROM old.rangohasta THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','prodatr','rangohasta','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.rangohasta)||'->'||comun.a_texto(new.rangohasta),old.rangohasta,new.rangohasta);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','modi_usu','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','prodatr','modi_fec','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','modi_ope','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;            
            IF new.orden_calculo_especial IS DISTINCT FROM old.orden_calculo_especial THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','prodatr','orden_calculo_especial','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.orden_calculo_especial)||'->'||comun.a_texto(new.orden_calculo_especial),old.orden_calculo_especial,new.orden_calculo_especial);
            END IF;
            IF new.tipo_promedio IS DISTINCT FROM old.tipo_promedio THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','tipo_promedio','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.tipo_promedio)||'->'||comun.a_texto(new.tipo_promedio),old.tipo_promedio,new.tipo_promedio);
            END IF;
            IF new.esprincipal IS DISTINCT FROM old.esprincipal THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','esprincipal','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.esprincipal)||'->'||comun.a_texto(new.esprincipal),old.esprincipal,new.esprincipal);
            END IF;    
            IF new.visiblenombreatributo IS DISTINCT FROM old.visiblenombreatributo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','visiblenombreatributo','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.visiblenombreatributo)||'->'||comun.a_texto(new.visiblenombreatributo),old.visiblenombreatributo,new.visiblenombreatributo);
            END IF;    
            IF new.otraunidaddemedida IS DISTINCT FROM old.otraunidaddemedida THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','otraunidaddemedida','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.otraunidaddemedida)||'->'||comun.a_texto(new.otraunidaddemedida),old.otraunidaddemedida,new.otraunidaddemedida);
            END IF;    
            IF new.opciones IS DISTINCT FROM old.opciones THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','opciones','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.opciones)||'->'||comun.a_texto(new.opciones),old.opciones,new.opciones);
            END IF;    
            IF new.validaropciones IS DISTINCT FROM old.validaropciones THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','validaropciones','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.validaropciones)||'->'||comun.a_texto(new.validaropciones),old.validaropciones,new.validaropciones);
            END IF;    
            IF new.visible IS DISTINCT FROM old.visible THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodatr','visible','U',new.producto||'|'||new.atributo,new.producto,new.atributo,comun.A_TEXTO(old.visible)||'->'||comun.a_texto(new.visible),old.visible,new.visible);
            END IF;    
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','producto','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','prodatr','atributo','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.atributo),old.atributo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','prodatr','valornormal','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.valornormal),old.valornormal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','prodatr','orden','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.orden),old.orden);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','normalizable','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.normalizable),old.normalizable);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','tiponormalizacion','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.tiponormalizacion),old.tiponormalizacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','alterable','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.alterable),old.alterable);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','prodatr','prioridad','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.prioridad),old.prioridad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','operacion','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.operacion),old.operacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','prodatr','rangodesde','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.rangodesde),old.rangodesde);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','prodatr','rangohasta','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.rangohasta),old.rangohasta);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','modi_usu','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','prodatr','modi_fec','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','modi_ope','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','prodatr','orden_calculo_especial','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.orden_calculo_especial),old.orden_calculo_especial);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','tipo_promedio','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.tipo_promedio),old.tipo_promedio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','esprincipal','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.esprincipal),old.esprincipal);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','visiblenombreatributo','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.visiblenombreatributo),old.visiblenombreatributo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','otraunidaddemedida','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.otraunidaddemedida),old.otraunidaddemedida);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','opciones','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.opciones),old.opciones);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','validaropciones','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.validaropciones),old.validaropciones);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','prodatr','visible','D',old.producto||'|'||old.atributo,old.producto,old.atributo,'D:'||comun.a_texto(old.visible),old.visible);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.prodatr FOR EACH ROW EXECUTE FUNCTION cvp.hisc_prodatr_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_prodatrval_edit_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
      v_operacion text:=substr(TG_OP,1,1);
BEGIN
      IF v_operacion='I' THEN
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
              VALUES ('cvp','prodatrval_edit','producto','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.producto),new.producto);
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
              VALUES ('cvp','prodatrval_edit','atributo','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.atributo),new.atributo);
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
              VALUES ('cvp','prodatrval_edit','valor','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.valor),new.valor);
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
              VALUES ('cvp','prodatrval_edit','orden','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.orden),new.orden);
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
              VALUES ('cvp','prodatrval_edit','atributo_2','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.atributo_2),new.atributo_2);
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
              VALUES ('cvp','prodatrval_edit','valor_2','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.valor_2),new.valor_2);
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
              VALUES ('cvp','prodatrval_edit','modi_usu','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
              VALUES ('cvp','prodatrval_edit','modi_fec','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
              VALUES ('cvp','prodatrval_edit','modi_ope','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
         INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_bool)
              VALUES ('cvp','prodatrval_edit','activo','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.activo),new.activo);
      END IF;
      IF v_operacion='U' THEN
        IF new.producto IS DISTINCT FROM old.producto THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                 VALUES ('cvp','prodatrval_edit','producto','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
        END IF;
        IF new.atributo IS DISTINCT FROM old.atributo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                 VALUES ('cvp','prodatrval_edit','atributo','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.atributo)||'->'||comun.a_texto(new.atributo),old.atributo,new.atributo);
        END IF;
        IF new.valor IS DISTINCT FROM old.valor THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                 VALUES ('cvp','prodatrval_edit','valor','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.valor)||'->'||comun.a_texto(new.valor),old.valor,new.valor);
        END IF;
        IF new.orden IS DISTINCT FROM old.orden THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                 VALUES ('cvp','prodatrval_edit','orden','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.orden)||'->'||comun.a_texto(new.orden),old.orden,new.orden);
        END IF;
        IF new.atributo_2 IS DISTINCT FROM old.atributo_2 THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                 VALUES ('cvp','prodatrval_edit','atributo_2','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.atributo_2)||'->'||comun.a_texto(new.atributo_2),old.atributo_2,new.atributo_2);
        END IF;
        IF new.valor_2 IS DISTINCT FROM old.valor_2 THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                 VALUES ('cvp','prodatrval_edit','valor_2','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.valor_2)||'->'||comun.a_texto(new.valor_2),old.valor_2,new.valor_2);
        END IF;
        IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                 VALUES ('cvp','prodatrval_edit','modi_usu','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
        END IF;
        IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','prodatrval_edit','modi_fec','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
        END IF;
        IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                 VALUES ('cvp','prodatrval_edit','modi_ope','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
        END IF;
        IF new.activo IS DISTINCT FROM old.activo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_bool,new_bool)
                 VALUES ('cvp','prodatrval_edit','activo','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.activo)||'->'||comun.a_texto(new.activo),old.activo,new.activo);
        END IF;
      END IF;
      IF v_operacion='D' THEN
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
             VALUES ('cvp','prodatrval_edit','producto','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.producto),old.producto);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
             VALUES ('cvp','prodatrval_edit','atributo','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.atributo),old.atributo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
             VALUES ('cvp','prodatrval_edit','valor','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.valor),old.valor);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
             VALUES ('cvp','prodatrval_edit','orden','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.orden),old.orden);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
             VALUES ('cvp','prodatrval_edit','atributo_2','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.atributo_2),old.atributo_2);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
             VALUES ('cvp','prodatrval_edit','valor_2','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.valor_2),old.valor_2);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
             VALUES ('cvp','prodatrval_edit','modi_usu','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
             VALUES ('cvp','prodatrval_edit','modi_fec','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
             VALUES ('cvp','prodatrval_edit','modi_ope','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_bool)
             VALUES ('cvp','prodatrval_edit','activo','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.activo),old.activo);
      END IF;
      IF v_operacion<>'D' THEN
        RETURN new;
      ELSE
        RETURN old;
      END IF;
END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.prodatrval_edit FOR EACH ROW EXECUTE FUNCTION cvp.hisc_prodatrval_edit_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_productos_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','producto','I',new.producto,new.producto,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','nombreproducto','I',new.producto,new.producto,'I:'||comun.a_texto(new.nombreproducto),new.nombreproducto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','formula','I',new.producto,new.producto,'I:'||comun.a_texto(new.formula),new.formula);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','estacional','I',new.producto,new.producto,'I:'||comun.a_texto(new.estacional),new.estacional);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','imputacon','I',new.producto,new.producto,'I:'||comun.a_texto(new.imputacon),new.imputacon);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','cantperaltaauto','I',new.producto,new.producto,'I:'||comun.a_texto(new.cantperaltaauto),new.cantperaltaauto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','cantperbajaauto','I',new.producto,new.producto,'I:'||comun.a_texto(new.cantperbajaauto),new.cantperbajaauto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','unidadmedidaporunidcons','I',new.producto,new.producto,'I:'||comun.a_texto(new.unidadmedidaporunidcons),new.unidadmedidaporunidcons);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','esexternohabitual','I',new.producto,new.producto,'I:'||comun.a_texto(new.esexternohabitual),new.esexternohabitual);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','tipocalculo','I',new.producto,new.producto,'I:'||comun.a_texto(new.tipocalculo),new.tipocalculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_number)
                     VALUES ('cvp','productos','cantobs','I',new.producto,new.producto,'I:'||comun.a_texto(new.cantobs),new.cantobs);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','unidadmedidaabreviada','I',new.producto,new.producto,'I:'||comun.a_texto(new.unidadmedidaabreviada),new.unidadmedidaabreviada);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','codigo_ccba','I',new.producto,new.producto,'I:'||comun.a_texto(new.codigo_ccba),new.codigo_ccba);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_number)
                     VALUES ('cvp','productos','porc_adv_inf','I',new.producto,new.producto,'I:'||comun.a_texto(new.porc_adv_inf),new.porc_adv_inf);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_number)
                     VALUES ('cvp','productos','porc_adv_sup','I',new.producto,new.producto,'I:'||comun.a_texto(new.porc_adv_sup),new.porc_adv_sup);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','tipoexterno','I',new.producto,new.producto,'I:'||comun.a_texto(new.tipoexterno),new.tipoexterno);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','nombreparaformulario','I',new.producto,new.producto,'I:'||comun.a_texto(new.nombreparaformulario),new.nombreparaformulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_bool)
                     VALUES ('cvp','productos','serepregunta','I',new.producto,new.producto,'I:'||comun.a_texto(new.serepregunta),new.serepregunta);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','nombreparapublicar','I',new.producto,new.producto,'I:'||comun.a_texto(new.nombreparapublicar),new.nombreparapublicar);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','calculo_desvios','I',new.producto,new.producto,'I:'||comun.a_texto(new.calculo_desvios),new.calculo_desvios);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_bool)
                     VALUES ('cvp','productos','excluir_control_precios_maxmin','I',new.producto,new.producto,'I:'||comun.a_texto(new.excluir_control_precios_maxmin),new.excluir_control_precios_maxmin);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_bool)
                     VALUES ('cvp','productos','controlar_precios_sin_normalizar','I',new.producto,new.producto,'I:'||comun.a_texto(new.controlar_precios_sin_normalizar),new.controlar_precios_sin_normalizar);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_number)
                     VALUES ('cvp','productos','prioritario','I',new.producto,new.producto,'I:'||comun.a_texto(new.prioritario),new.prioritario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_number)
                     VALUES ('cvp','productos','cluster','I',new.producto,new.producto,'I:'||comun.a_texto(new."cluster"),new."cluster");
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','productos','divisionhibrido','I',new.producto,new.producto,'I:'||comun.a_texto(new.divisionhibrido),new.divisionhibrido);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_number)
                     VALUES ('cvp','productos','coefajuste','I',new.producto,new.producto,'I:'||comun.a_texto(new.coefajuste),new.coefajuste);
	  END IF;
      IF v_operacion='U' THEN
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','producto','U',new.producto,new.producto,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.nombreproducto IS DISTINCT FROM old.nombreproducto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','nombreproducto','U',new.producto,new.producto,comun.A_TEXTO(old.nombreproducto)||'->'||comun.a_texto(new.nombreproducto),old.nombreproducto,new.nombreproducto);
            END IF;    
            IF new.formula IS DISTINCT FROM old.formula THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','formula','U',new.producto,new.producto,comun.A_TEXTO(old.formula)||'->'||comun.a_texto(new.formula),old.formula,new.formula);
            END IF;    
            IF new.estacional IS DISTINCT FROM old.estacional THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','estacional','U',new.producto,new.producto,comun.A_TEXTO(old.estacional)||'->'||comun.a_texto(new.estacional),old.estacional,new.estacional);
            END IF;    
            IF new.imputacon IS DISTINCT FROM old.imputacon THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','imputacon','U',new.producto,new.producto,comun.A_TEXTO(old.imputacon)||'->'||comun.a_texto(new.imputacon),old.imputacon,new.imputacon);
            END IF;
            IF new.cantperaltaauto IS DISTINCT FROM old.cantperaltaauto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','cantperaltaauto','U',new.producto,new.producto,comun.A_TEXTO(old.cantperaltaauto)||'->'||comun.a_texto(new.cantperaltaauto),old.cantperaltaauto,new.cantperaltaauto);
            END IF;
            IF new.cantperbajaauto IS DISTINCT FROM old.cantperbajaauto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','cantperbajaauto','U',new.producto,new.producto,comun.A_TEXTO(old.cantperbajaauto)||'->'||comun.a_texto(new.cantperbajaauto),old.cantperbajaauto,new.cantperbajaauto);
            END IF;
            IF new.unidadmedidaporunidcons IS DISTINCT FROM old.unidadmedidaporunidcons THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','unidadmedidaporunidcons','U',new.producto,new.producto,comun.A_TEXTO(old.unidadmedidaporunidcons)||'->'||comun.a_texto(new.unidadmedidaporunidcons),old.unidadmedidaporunidcons,new.unidadmedidaporunidcons);
            END IF;
            IF new.esexternohabitual IS DISTINCT FROM old.esexternohabitual THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','esexternohabitual','U',new.producto,new.producto,comun.A_TEXTO(old.esexternohabitual)||'->'||comun.a_texto(new.esexternohabitual),old.esexternohabitual,new.esexternohabitual);
            END IF;
            IF new.tipocalculo IS DISTINCT FROM old.tipocalculo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','tipocalculo','U',new.producto,new.producto,comun.A_TEXTO(old.tipocalculo)||'->'||comun.a_texto(new.tipocalculo),old.tipocalculo,new.tipocalculo);
            END IF;
            IF new.cantobs IS DISTINCT FROM old.cantobs THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number,new_number)
                     VALUES ('cvp','productos','cantobs','U',new.producto,new.producto,comun.A_TEXTO(old.cantobs)||'->'||comun.a_texto(new.cantobs),old.cantobs,new.cantobs);
            END IF;
            IF new.unidadmedidaabreviada IS DISTINCT FROM old.unidadmedidaabreviada THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','unidadmedidaabreviada','U',new.producto,new.producto,comun.A_TEXTO(old.unidadmedidaabreviada)||'->'||comun.a_texto(new.unidadmedidaabreviada),old.unidadmedidaabreviada,new.unidadmedidaabreviada);
            END IF;
            IF new.codigo_ccba IS DISTINCT FROM old.codigo_ccba THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','codigo_ccba','U',new.producto,new.producto,comun.A_TEXTO(old.codigo_ccba)||'->'||comun.a_texto(new.codigo_ccba),old.codigo_ccba,new.codigo_ccba);
            END IF;
            IF new.porc_adv_inf IS DISTINCT FROM old.porc_adv_inf THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number,new_number)
                     VALUES ('cvp','productos','porc_adv_inf','U',new.producto,new.producto,comun.A_TEXTO(old.porc_adv_inf)||'->'||comun.a_texto(new.porc_adv_inf),old.porc_adv_inf,new.porc_adv_inf);
            END IF;
            IF new.porc_adv_sup IS DISTINCT FROM old.porc_adv_sup THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number,new_number)
                     VALUES ('cvp','productos','porc_adv_sup','U',new.producto,new.producto,comun.A_TEXTO(old.porc_adv_sup)||'->'||comun.a_texto(new.porc_adv_sup),old.porc_adv_sup,new.porc_adv_sup);
            END IF;
            IF new.tipoexterno IS DISTINCT FROM old.tipoexterno THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','tipoexterno','U',new.producto,new.producto,comun.A_TEXTO(old.tipoexterno)||'->'||comun.a_texto(new.tipoexterno),old.tipoexterno,new.tipoexterno);
            END IF;
            IF new.nombreparaformulario IS DISTINCT FROM old.nombreparaformulario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','nombreparaformulario','U',new.producto,new.producto,comun.A_TEXTO(old.nombreparaformulario)||'->'||comun.a_texto(new.nombreparaformulario),old.nombreparaformulario,new.nombreparaformulario);
            END IF;
            IF new.serepregunta IS DISTINCT FROM old.serepregunta THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_bool,new_bool)
                     VALUES ('cvp','productos','serepregunta','U',new.producto,new.producto,comun.A_TEXTO(old.serepregunta)||'->'||comun.a_texto(new.serepregunta),old.serepregunta,new.serepregunta);
            END IF;
            IF new.nombreparapublicar IS DISTINCT FROM old.nombreparapublicar THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','nombreparapublicar','U',new.producto,new.producto,comun.A_TEXTO(old.nombreparapublicar)||'->'||comun.a_texto(new.nombreparapublicar),old.nombreparapublicar,new.nombreparapublicar);
            END IF;
            IF new.calculo_desvios IS DISTINCT FROM old.calculo_desvios THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','calculo_desvios','U',new.producto,new.producto,comun.A_TEXTO(old.calculo_desvios)||'->'||comun.a_texto(new.calculo_desvios),old.calculo_desvios,new.calculo_desvios);
            END IF;
            IF new.excluir_control_precios_maxmin IS DISTINCT FROM old.excluir_control_precios_maxmin THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_bool,new_bool)
                     VALUES ('cvp','productos','excluir_control_precios_maxmin','U',new.producto,new.producto,comun.A_TEXTO(old.excluir_control_precios_maxmin)||'->'||comun.a_texto(new.excluir_control_precios_maxmin),old.excluir_control_precios_maxmin,new.excluir_control_precios_maxmin);
            END IF;
            IF new.controlar_precios_sin_normalizar IS DISTINCT FROM old.controlar_precios_sin_normalizar THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_bool,new_bool)
                     VALUES ('cvp','productos','controlar_precios_sin_normalizar','U',new.producto,new.producto,comun.A_TEXTO(old.controlar_precios_sin_normalizar)||'->'||comun.a_texto(new.controlar_precios_sin_normalizar),old.controlar_precios_sin_normalizar,new.controlar_precios_sin_normalizar);
            END IF;
            IF new.prioritario IS DISTINCT FROM old.prioritario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number,new_number)
                     VALUES ('cvp','productos','prioritario','U',new.producto,new.producto,comun.A_TEXTO(old.prioritario)||'->'||comun.a_texto(new.prioritario),old.prioritario,new.prioritario);
            END IF;
            IF new."cluster" IS DISTINCT FROM old."cluster" THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number,new_number)
                     VALUES ('cvp','productos','cluster','U',new.producto,new.producto,comun.A_TEXTO(old."cluster")||'->'||comun.a_texto(new."cluster"),old."cluster",new."cluster");
            END IF;
            IF new.divisionhibrido IS DISTINCT FROM old.divisionhibrido THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','productos','divisionhibrido','U',new.producto,new.producto,comun.A_TEXTO(old.divisionhibrido)||'->'||comun.a_texto(new.divisionhibrido),old.divisionhibrido,new.divisionhibrido);
            END IF;
            IF new.coefajuste IS DISTINCT FROM old.coefajuste THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number,new_number)
                     VALUES ('cvp','productos','coefajuste','U',new.producto,new.producto,comun.A_TEXTO(old.coefajuste)||'->'||comun.a_texto(new.coefajuste),old.coefajuste,new.coefajuste);
            END IF;
      END IF;
      IF v_operacion='D' THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','producto','D',old.producto,old.producto,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','nombreproducto','D',old.producto,old.producto,'D:'||comun.a_texto(old.nombreproducto),old.nombreproducto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','formula','D',old.producto,old.producto,'D:'||comun.a_texto(old.formula),old.formula);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','estacional','D',old.producto,old.producto,'D:'||comun.a_texto(old.estacional),old.estacional);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','imputacon','D',old.producto,old.producto,'D:'||comun.a_texto(old.imputacon),old.imputacon);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','cantperaltaauto','D',old.producto,old.producto,'D:'||comun.a_texto(old.cantperaltaauto),old.cantperaltaauto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','cantperbajaauto','D',old.producto,old.producto,'D:'||comun.a_texto(old.cantperbajaauto),old.cantperbajaauto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','unidadmedidaporunidcons','D',old.producto,old.producto,'D:'||comun.a_texto(old.unidadmedidaporunidcons),old.unidadmedidaporunidcons);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','esexternohabitual','D',old.producto,old.producto,'D:'||comun.a_texto(old.esexternohabitual),old.esexternohabitual);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','tipocalculo','D',old.producto,old.producto,'D:'||comun.a_texto(old.tipocalculo),old.tipocalculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number)
                     VALUES ('cvp','productos','cantobs','D',old.producto,old.producto,'D:'||comun.a_texto(old.cantobs),old.cantobs);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','unidadmedidaabreviada','D',old.producto,old.producto,'D:'||comun.a_texto(old.unidadmedidaabreviada),old.unidadmedidaabreviada);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','codigo_ccba','D',old.producto,old.producto,'D:'||comun.a_texto(old.codigo_ccba),old.codigo_ccba);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number)
                     VALUES ('cvp','productos','porc_adv_inf','D',old.producto,old.producto,'D:'||comun.a_texto(old.porc_adv_inf),old.porc_adv_inf);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number)
                     VALUES ('cvp','productos','porc_adv_sup','D',old.producto,old.producto,'D:'||comun.a_texto(old.porc_adv_sup),old.porc_adv_sup);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','tipoexterno','D',old.producto,old.producto,'D:'||comun.a_texto(old.tipoexterno),old.tipoexterno);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','nombreparaformulario','D',old.producto,old.producto,'D:'||comun.a_texto(old.nombreparaformulario),old.nombreparaformulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_bool)
                     VALUES ('cvp','productos','serepregunta','D',old.producto,old.producto,'D:'||comun.a_texto(old.serepregunta),old.serepregunta);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','nombreparapublicar','D',old.producto,old.producto,'D:'||comun.a_texto(old.nombreparapublicar),old.nombreparapublicar);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','calculo_desvios','D',old.producto,old.producto,'D:'||comun.a_texto(old.calculo_desvios),old.calculo_desvios);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_bool)
                     VALUES ('cvp','productos','excluir_control_precios_maxmin','D',old.producto,old.producto,'D:'||comun.a_texto(old.excluir_control_precios_maxmin),old.excluir_control_precios_maxmin);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_bool)
                     VALUES ('cvp','productos','controlar_precios_sin_normalizar','D',old.producto,old.producto,'D:'||comun.a_texto(old.controlar_precios_sin_normalizar),old.controlar_precios_sin_normalizar);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number)
                     VALUES ('cvp','productos','prioritario','D',old.producto,old.producto,'D:'||comun.a_texto(old.prioritario),old.prioritario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number)
                     VALUES ('cvp','cluster','prioritario','D',old.producto,old.producto,'D:'||comun.a_texto(old."cluster"),old."cluster");
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','productos','divisionhibrido','D',old.producto,old.producto,'D:'||comun.a_texto(old.divisionhibrido),old.divisionhibrido);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_number)
                     VALUES ('cvp','productos','coefajuste','D',old.producto,old.producto,'D:'||comun.a_texto(old.coefajuste),old.coefajuste);
        END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.productos FOR EACH ROW EXECUTE FUNCTION cvp.hisc_productos_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_provincias_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','provincias','provincia','I',new.provincia,new.provincia,'I:'||comun.a_texto(new.provincia),new.provincia);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','provincias','nombreprovincia','I',new.provincia,new.provincia,'I:'||comun.a_texto(new.nombreprovincia),new.nombreprovincia);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','provincias','modi_usu','I',new.provincia,new.provincia,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_datetime)
                     VALUES ('cvp','provincias','modi_fec','I',new.provincia,new.provincia,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','provincias','modi_ope','I',new.provincia,new.provincia,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                
      END IF;
      IF v_operacion='U' THEN
            
            IF new.provincia IS DISTINCT FROM old.provincia THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','provincias','provincia','U',new.provincia,new.provincia,comun.A_TEXTO(old.provincia)||'->'||comun.a_texto(new.provincia),old.provincia,new.provincia);
            END IF;    
            IF new.nombreprovincia IS DISTINCT FROM old.nombreprovincia THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','provincias','nombreprovincia','U',new.provincia,new.provincia,comun.A_TEXTO(old.nombreprovincia)||'->'||comun.a_texto(new.nombreprovincia),old.nombreprovincia,new.nombreprovincia);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','provincias','modi_usu','U',new.provincia,new.provincia,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','provincias','modi_fec','U',new.provincia,new.provincia,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','provincias','modi_ope','U',new.provincia,new.provincia,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;          
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','provincias','provincia','D',old.provincia,old.provincia,'D:'||comun.a_texto(old.provincia),old.provincia);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','provincias','nombreprovincia','D',old.nombreprovincia,old.nombreprovincia,'D:'||comun.a_texto(old.nombreprovincia),old.nombreprovincia);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','provincias','modi_usu','D',old.provincia,old.provincia,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_datetime)
                     VALUES ('cvp','provincias','modi_fec','D',old.provincia,old.provincia,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','provincias','modi_ope','D',old.provincia,old.provincia,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.provincias FOR EACH ROW EXECUTE FUNCTION cvp.hisc_provincias_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_razones_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','razones','razon','I',new.razon,new.razon,'I:'||comun.a_texto(new.razon),new.razon);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','razones','nombrerazon','I',new.razon,new.razon,'I:'||comun.a_texto(new.nombrerazon),new.nombrerazon);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','razones','espositivoinformante','I',new.razon,new.razon,'I:'||comun.a_texto(new.espositivoinformante),new.espositivoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','razones','espositivoformulario','I',new.razon,new.razon,'I:'||comun.a_texto(new.espositivoformulario),new.espositivoformulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','razones','escierredefinitivoinf','I',new.razon,new.razon,'I:'||comun.a_texto(new.escierredefinitivoinf),new.escierredefinitivoinf);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','razones','escierredefinitivofor','I',new.razon,new.razon,'I:'||comun.a_texto(new.escierredefinitivofor),new.escierredefinitivofor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','razones','visibleparaencuestador','I',new.razon,new.razon,'I:'||comun.a_texto(new.visibleparaencuestador),new.visibleparaencuestador);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.razon IS DISTINCT FROM old.razon THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','razones','razon','U',new.razon,new.razon,comun.A_TEXTO(old.razon)||'->'||comun.a_texto(new.razon),old.razon,new.razon);
            END IF;    
            IF new.nombrerazon IS DISTINCT FROM old.nombrerazon THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','razones','nombrerazon','U',new.razon,new.razon,comun.A_TEXTO(old.nombrerazon)||'->'||comun.a_texto(new.nombrerazon),old.nombrerazon,new.nombrerazon);
            END IF;    
            IF new.espositivoinformante IS DISTINCT FROM old.espositivoinformante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','razones','espositivoinformante','U',new.razon,new.razon,comun.A_TEXTO(old.espositivoinformante)||'->'||comun.a_texto(new.espositivoinformante),old.espositivoinformante,new.espositivoinformante);
            END IF;    
            IF new.espositivoformulario IS DISTINCT FROM old.espositivoformulario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','razones','espositivoformulario','U',new.razon,new.razon,comun.A_TEXTO(old.espositivoformulario)||'->'||comun.a_texto(new.espositivoformulario),old.espositivoformulario,new.espositivoformulario);
            END IF;    
            IF new.escierredefinitivoinf IS DISTINCT FROM old.escierredefinitivoinf THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','razones','escierredefinitivoinf','U',new.razon,new.razon,comun.A_TEXTO(old.escierredefinitivoinf)||'->'||comun.a_texto(new.escierredefinitivoinf),old.escierredefinitivoinf,new.escierredefinitivoinf);
            END IF;    
            IF new.escierredefinitivofor IS DISTINCT FROM old.escierredefinitivofor THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','razones','escierredefinitivofor','U',new.razon,new.razon,comun.A_TEXTO(old.escierredefinitivofor)||'->'||comun.a_texto(new.escierredefinitivofor),old.escierredefinitivofor,new.escierredefinitivofor);
            END IF;    
            IF new.visibleparaencuestador IS DISTINCT FROM old.visibleparaencuestador THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','razones','visibleparaencuestador','U',new.razon,new.razon,comun.A_TEXTO(old.visibleparaencuestador)||'->'||comun.a_texto(new.visibleparaencuestador),old.visibleparaencuestador,new.visibleparaencuestador);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','razones','razon','D',old.razon,old.razon,'D:'||comun.a_texto(old.razon),old.razon);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','razones','nombrerazon','D',old.razon,old.razon,'D:'||comun.a_texto(old.nombrerazon),old.nombrerazon);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','razones','espositivoinformante','D',old.razon,old.razon,'D:'||comun.a_texto(old.espositivoinformante),old.espositivoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','razones','espositivoformulario','D',old.razon,old.razon,'D:'||comun.a_texto(old.espositivoformulario),old.espositivoformulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','razones','escierredefinitivoinf','D',old.razon,old.razon,'D:'||comun.a_texto(old.escierredefinitivoinf),old.escierredefinitivoinf);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','razones','escierredefinitivofor','D',old.razon,old.razon,'D:'||comun.a_texto(old.escierredefinitivofor),old.escierredefinitivofor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','razones','visibleparaencuestador','D',old.razon,old.razon,'D:'||comun.a_texto(old.visibleparaencuestador),old.visibleparaencuestador);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.razones FOR EACH ROW EXECUTE FUNCTION cvp.hisc_razones_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_relatr_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_text)
                     VALUES ('cvp','relatr','periodo','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_text)
                     VALUES ('cvp','relatr','producto','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_number)
                     VALUES ('cvp','relatr','observacion','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.observacion),new.observacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_number)
                     VALUES ('cvp','relatr','informante','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.informante),new.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_number)
                     VALUES ('cvp','relatr','atributo','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.atributo),new.atributo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_text)
                     VALUES ('cvp','relatr','valor','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.valor),new.valor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_number)
                     VALUES ('cvp','relatr','visita','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.visita),new.visita);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_text)
                     VALUES ('cvp','relatr','modi_usu','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_datetime)
                     VALUES ('cvp','relatr','modi_fec','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_text)
                     VALUES ('cvp','relatr','modi_ope','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,new_bool)
                     VALUES ('cvp','relatr','validar_con_ValValAtr','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,'I:'||comun.a_texto(new.validar_con_ValValAtr),new.validar_con_ValValAtr);

      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text,new_text)
                     VALUES ('cvp','relatr','periodo','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text,new_text)
                     VALUES ('cvp','relatr','producto','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.observacion IS DISTINCT FROM old.observacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_number,new_number)
                     VALUES ('cvp','relatr','observacion','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.observacion)||'->'||comun.a_texto(new.observacion),old.observacion,new.observacion);
            END IF;    
            IF new.informante IS DISTINCT FROM old.informante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_number,new_number)
                     VALUES ('cvp','relatr','informante','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
            END IF;    
            IF new.atributo IS DISTINCT FROM old.atributo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_number,new_number)
                     VALUES ('cvp','relatr','atributo','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.atributo)||'->'||comun.a_texto(new.atributo),old.atributo,new.atributo);
            END IF;    
            IF new.valor IS DISTINCT FROM old.valor THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text,new_text)
                     VALUES ('cvp','relatr','valor','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.valor)||'->'||comun.a_texto(new.valor),old.valor,new.valor);
            END IF;    
            IF new.visita IS DISTINCT FROM old.visita THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_number,new_number)
                     VALUES ('cvp','relatr','visita','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.visita)||'->'||comun.a_texto(new.visita),old.visita,new.visita);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text,new_text)
                     VALUES ('cvp','relatr','modi_usu','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','relatr','modi_fec','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text,new_text)
                     VALUES ('cvp','relatr','modi_ope','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
            IF new.validar_con_ValValAtr IS DISTINCT FROM old.validar_con_ValValAtr THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_bool,new_bool)
                     VALUES ('cvp','relatr','validar_con_ValValAtr','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita||'|'||new.atributo,new.periodo,new.producto,new.observacion,new.informante,new.visita,new.atributo,comun.A_TEXTO(old.validar_con_ValValAtr)||'->'||comun.a_texto(new.validar_con_ValValAtr),old.validar_con_ValValAtr,new.validar_con_ValValAtr);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text)
                     VALUES ('cvp','relatr','periodo','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text)
                     VALUES ('cvp','relatr','producto','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_number)
                     VALUES ('cvp','relatr','observacion','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.observacion),old.observacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_number)
                     VALUES ('cvp','relatr','informante','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.informante),old.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_number)
                     VALUES ('cvp','relatr','atributo','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.atributo),old.atributo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text)
                     VALUES ('cvp','relatr','valor','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.valor),old.valor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_number)
                     VALUES ('cvp','relatr','visita','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.visita),old.visita);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text)
                     VALUES ('cvp','relatr','modi_usu','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_datetime)
                     VALUES ('cvp','relatr','modi_fec','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_text)
                     VALUES ('cvp','relatr','modi_ope','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,pk_number_6,change_value,old_bool)
                     VALUES ('cvp','relatr','validar_con_ValValAtr','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita||'|'||old.atributo,old.periodo,old.producto,old.observacion,old.informante,old.visita,old.atributo,'D:'||comun.a_texto(old.validar_con_ValValAtr),old.validar_con_ValValAtr);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relatr FOR EACH ROW EXECUTE FUNCTION cvp.hisc_relatr_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_relenc_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
   DECLARE
     v_operacion text:=substr(TG_OP,1,1);
   BEGIN
        
    IF v_operacion='I' THEN
        
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','relenc','periodo','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
             'I:'|| comun.a_texto(new.periodo),new.periodo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_number)
             VALUES ('cvp','relenc','panel','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
             'I:'|| comun.a_texto(new.panel),new.panel);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_number)
             VALUES ('cvp','relenc','tarea','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
             'I:'|| comun.a_texto(new.tarea),new.tarea);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','relenc','encuestador','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
             'I:'|| comun.a_texto(new.encuestador),new.encuestador);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','relenc','modi_usu','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
             'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_datetime)
             VALUES ('cvp','relenc','modi_fec','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
             'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','relenc','modi_ope','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
             'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
     END IF;

     IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','relenc','periodo','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
                     comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.panel IS DISTINCT FROM old.panel THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number,new_number)
                     VALUES ('cvp','relenc','panel','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
                     comun.A_TEXTO(old.panel)||'->'||comun.a_texto(new.panel),old.panel,new.panel);
            END IF;
            IF new.tarea IS DISTINCT FROM old.tarea THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number,new_number)
                     VALUES ('cvp','relenc','tarea','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
                     comun.A_TEXTO(old.tarea)||'->'||comun.a_texto(new.tarea),old.tarea,new.tarea);
            END IF;
            IF new.encuestador IS DISTINCT FROM old.encuestador THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','relenc','encuestador','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
                     comun.A_TEXTO(old.encuestador)||'->'||comun.a_texto(new.encuestador),old.encuestador,new.encuestador);
            END IF;
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','relenc','modi_usu','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
                     comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','relenc','modi_fec','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
                     comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','relenc','modi_ope','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,
                     comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;    
            
    END IF;
    IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3, change_value,old_text)
                     VALUES ('cvp','relenc','periodo','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number)
                     VALUES('cvp','relenc','panel','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.panel),old.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number)
                     VALUES('cvp','relenc','tarea','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.tarea),old.tarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
                     VALUES('cvp','relenc','encuestador','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.encuestador),old.encuestador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','relenc','modi_usu','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea, 'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime)
                     VALUES('cvp','relenc','modi_fec','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea, 'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
                     VALUES('cvp','relenc','modi_ope','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea, 'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
    END IF;  
    IF v_operacion<>'D' THEN
        RETURN new;
      ELSE
        RETURN old;  
      END IF;
   END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relenc FOR EACH ROW EXECUTE FUNCTION cvp.hisc_relenc_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_relinf_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','RelInf','periodo','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||new.periodo,new.periodo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_number)
             VALUES ('cvp','RelInf','informante','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.informante),new.informante);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_number)
             VALUES ('cvp','RelInf','visita','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.visita),new.visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','RelInf','observaciones','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.observaciones),new.observaciones);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','RelInf','modi_usu','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_datetime)
             VALUES ('cvp','RelInf','modi_fec','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','RelInf','modi_ope','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_datetime)
             VALUES ('cvp','RelInf','fechasalidadesde','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.fechasalidadesde),new.fechasalidadesde);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_datetime)
             VALUES ('cvp','RelInf','fechasalidahasta','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.fechasalidahasta),new.fechasalidahasta);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','RelInf','observaciones_campo','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.observaciones_campo),new.observaciones_campo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','RelInf','codobservaciones','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.codobservaciones),new.codobservaciones);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
             VALUES ('cvp','RelInf','recuperos','I',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,'I:'||comun.a_texto(new.recuperos),new.recuperos);
      END IF;
      IF v_operacion='U' THEN          
        IF new.periodo IS DISTINCT FROM old.periodo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                 VALUES ('cvp','RelInf','periodo','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
        END IF;    
        IF new.informante IS DISTINCT FROM old.informante THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number,new_number)
                 VALUES ('cvp','RelInf','informante','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
        END IF;    
        IF new.visita IS DISTINCT FROM old.visita THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number,new_number)
                 VALUES ('cvp','RelInf','visita','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.visita)||'->'||comun.a_texto(new.visita),old.visita,new.visita);
        END IF;    
        IF new.observaciones IS DISTINCT FROM old.observaciones THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                 VALUES ('cvp','RelInf','observaciones','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,old.observaciones||'->'||new.observaciones,old.observaciones,new.observaciones);
        END IF;    
        IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                 VALUES ('cvp','RelInf','modi_usu','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
        END IF;    
        IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','RelInf','modi_fec','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
        END IF;    
        IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                 VALUES ('cvp','RelInf','modi_ope','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
        END IF;
        IF new.fechasalidadesde IS DISTINCT FROM old.fechasalidadesde THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','RelInf','fechasalidadesde','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.fechasalidadesde)||'->'||comun.a_texto(new.fechasalidadesde),old.fechasalidadesde,new.fechasalidadesde);
        END IF;    
        IF new.fechasalidahasta IS DISTINCT FROM old.fechasalidahasta THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','RelInf','fechasalidahasta','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.fechasalidahasta)||'->'||comun.a_texto(new.fechasalidahasta),old.fechasalidahasta,new.fechasalidahasta);
        END IF;    
        IF new.observaciones_campo IS DISTINCT FROM old.observaciones_campo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                 VALUES ('cvp','RelInf','observaciones_campo','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.observaciones_campo)||'->'||comun.a_texto(new.observaciones_campo),old.observaciones_campo,new.observaciones_campo);
        END IF;    
        IF new.codobservaciones IS DISTINCT FROM old.codobservaciones THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                 VALUES ('cvp','RelInf','codobservaciones','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.codobservaciones)||'->'||comun.a_texto(new.codobservaciones),old.codobservaciones,new.codobservaciones);
        END IF;    
        IF new.recuperos IS DISTINCT FROM old.recuperos THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                 VALUES ('cvp','RelInf','recuperos','U',new.periodo||'|'||new.informante||'|'||new.visita,new.periodo,new.informante,new.visita,comun.A_TEXTO(old.recuperos)||'->'||comun.a_texto(new.recuperos),old.recuperos,new.recuperos);
        END IF;    
      END IF;
      IF v_operacion='D' THEN        
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
             VALUES ('cvp','RelInf','periodo','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.periodo),old.periodo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
             VALUES ('cvp','RelInf','informante','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.informante),old.informante);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
             VALUES ('cvp','RelInf','visita','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.visita),old.visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
             VALUES ('cvp','RelInf','observaciones','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||old.observaciones,old.observaciones);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
             VALUES ('cvp','RelInf','modi_usu','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime)
             VALUES ('cvp','RelInf','modi_fec','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
             VALUES ('cvp','RelInf','modi_ope','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime)
             VALUES ('cvp','RelInf','fechasalidadesde','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.fechasalidadesde),old.fechasalidadesde);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime)
             VALUES ('cvp','RelInf','fechasalidahasta','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.fechasalidahasta),old.fechasalidahasta);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
             VALUES ('cvp','RelInf','observaciones_campo','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.observaciones_campo),old.observaciones_campo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
             VALUES ('cvp','RelInf','codobservaciones','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.codobservaciones),old.codobservaciones);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
             VALUES ('cvp','RelInf','recuperos','D',old.periodo||'|'||old.informante||'|'||old.visita,old.periodo,old.informante,old.visita,'D:'||comun.a_texto(old.recuperos),old.recuperos);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relinf FOR EACH ROW EXECUTE FUNCTION cvp.hisc_relinf_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_relmon_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','RelMon','periodo','I',new.periodo||'|'||new.moneda,new.periodo,new.moneda,'I:'||new.periodo,new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','RelMon','moneda','I',new.periodo||'|'||new.moneda,new.periodo,new.moneda,'I:'||new.moneda,new.moneda);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_number)
                     VALUES ('cvp','RelMon','valor_pesos','I',new.periodo||'|'||new.moneda,new.periodo,new.moneda,'I:'||comun.a_texto(new.valor_pesos),new.valor_pesos);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                     VALUES('cvp','RelMon','modi_usu','I',new.periodo||'|'||new.moneda,new.periodo,new.moneda,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_datetime)
                     VALUES('cvp','RelMon','modi_fec','I',new.periodo||'|'||new.moneda,new.periodo,new.moneda,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                     VALUES('cvp','RelMon','modi_ope','I',new.periodo||'|'||new.moneda,new.periodo,new.moneda,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);     
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','RelMon','periodo','U',new.periodo||'|'||new.moneda,new.periodo,new.moneda,comun.A_TEXTO(old.periodo)||'->'||
                     comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.moneda IS DISTINCT FROM old.moneda THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','RelMon','moneda','U',new.periodo||'|'||new.moneda,new.periodo,new.moneda,comun.A_TEXTO(old.moneda)||'->'||
                     comun.a_texto(new.moneda),old.moneda,new.moneda);
            END IF;    
            IF new.valor_pesos IS DISTINCT FROM old.valor_pesos THEN
                 INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','RelMon','valor_pesos','U',new.periodo||'|'||new.moneda,new.periodo,new.moneda,comun.A_TEXTO(old.valor_pesos)||'->'||
                     comun.a_texto(new.valor_pesos),old.valor_pesos,new.valor_pesos);
            END IF;    
               
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                 INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','RelMon','modi_usu','U',new.periodo||'|'||new.moneda,new.periodo,new.moneda,comun.A_TEXTO(old.modi_usu)||'->'||
                     comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                  INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','RelMon','modi_fec','U',new.periodo||'|'||new.moneda,new.periodo,new.moneda,comun.A_TEXTO(old.modi_fec)||'->'||
                     comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                 INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','RelMon','modi_ope','U',new.periodo||'|'||new.moneda,new.periodo,new.moneda,comun.A_TEXTO(old.modi_ope)||'->'||
                     comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','RelMon','periodo','D',old.periodo||'|'||old.moneda,old.periodo,old.moneda,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','RelMon','moneda','D',old.periodo||'|'||old.moneda,old.periodo,old.moneda,'D:'||comun.a_texto(old.moneda),old.moneda);  
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_number)
                     VALUES ('cvp','RelMon','valor_pesos','D',old.periodo||'|'||old.moneda,old.periodo,old.moneda,'D:'||comun.a_texto(old.valor_pesos),
                     old.valor_pesos);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','RelMon','modi_usu','D',old.periodo||'|'||old.moneda,old.periodo,old.moneda,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_datetime)
                     VALUES ('cvp','RelMon','modi_fec','D',old.periodo||'|'||old.moneda,old.periodo,old.moneda,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','RelMon','modi_ope','D',old.periodo||'|'||old.moneda,old.periodo,old.moneda,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);        
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relmon FOR EACH ROW EXECUTE FUNCTION cvp.hisc_relmon_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_relpan_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','relpan','periodo','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_number)
                     VALUES ('cvp','relpan','panel','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.panel),new.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','relpan','fechasalida','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.fechasalida),new.fechasalida);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','relpan','fechageneracionpanel','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.fechageneracionpanel),new.fechageneracionpanel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','relpan','modi_usu','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','relpan','modi_fec','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','relpan','modi_ope','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_text)
                     VALUES ('cvp','relpan','periodoparapanelrotativo','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.periodoparapanelrotativo),new.periodoparapanelrotativo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','relpan','generacionsupervisiones','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.generacionsupervisiones),new.generacionsupervisiones);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','relpan','fechasalidadesde','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.fechasalidadesde),new.fechasalidadesde);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,new_datetime)
                     VALUES ('cvp','relpan','fechasalidahasta','I',new.periodo||'|'||new.panel,new.periodo,new.panel,'I:'||comun.a_texto(new.fechasalidahasta),new.fechasalidahasta);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','relpan','periodo','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.panel IS DISTINCT FROM old.panel THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number,new_number)
                     VALUES ('cvp','relpan','panel','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.panel)||'->'||comun.a_texto(new.panel),old.panel,new.panel);
            END IF;    
            IF new.fechasalida IS DISTINCT FROM old.fechasalida THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','relpan','fechasalida','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.fechasalida)||'->'||comun.a_texto(new.fechasalida),old.fechasalida,new.fechasalida);
            END IF;    
            IF new.fechageneracionpanel IS DISTINCT FROM old.fechageneracionpanel THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','relpan','fechageneracionpanel','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.fechageneracionpanel)||'->'||comun.a_texto(new.fechageneracionpanel),old.fechageneracionpanel,new.fechageneracionpanel);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','relpan','modi_usu','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','relpan','modi_fec','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','relpan','modi_ope','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;    
            IF new.periodoparapanelrotativo IS DISTINCT FROM old.periodoparapanelrotativo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text,new_text)
                     VALUES ('cvp','relpan','periodoparapanelrotativo','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.periodoparapanelrotativo)||'->'||comun.a_texto(new.periodoparapanelrotativo),old.periodoparapanelrotativo,new.periodoparapanelrotativo);
            END IF;
            IF new.generacionsupervisiones IS DISTINCT FROM old.generacionsupervisiones THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','relpan','generacionsupervisiones','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.generacionsupervisiones)||'->'||comun.a_texto(new.generacionsupervisiones),old.generacionsupervisiones,new.generacionsupervisiones);
            END IF;    
            IF new.fechasalidadesde IS DISTINCT FROM old.fechasalidadesde THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','relpan','fechasalidadesde','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.fechasalidadesde)||'->'||comun.a_texto(new.fechasalidadesde),old.fechasalidadesde,new.fechasalidadesde);
            END IF;    
            IF new.fechasalidahasta IS DISTINCT FROM old.fechasalidahasta THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','relpan','fechasalidahasta','U',new.periodo||'|'||new.panel,new.periodo,new.panel,comun.A_TEXTO(old.fechasalidahasta)||'->'||comun.a_texto(new.fechasalidahasta),old.fechasalidahasta,new.fechasalidahasta);
            END IF;    
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','relpan','periodo','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_number)
                     VALUES ('cvp','relpan','panel','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.panel),old.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','relpan','fechasalida','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.fechasalida),old.fechasalida);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','relpan','fechageneracionpanel','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.fechageneracionpanel),old.fechageneracionpanel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','relpan','modi_usu','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','relpan','modi_fec','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','relpan','modi_ope','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_text)
                     VALUES ('cvp','relpan','periodoparapanelrotativo','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.periodoparapanelrotativo),old.periodoparapanelrotativo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','relpan','generacionsupervisiones','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.generacionsupervisiones),old.generacionsupervisiones);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','relpan','fechasalidadesde','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.fechasalidadesde),old.fechasalidadesde);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,change_value,old_datetime)
                     VALUES ('cvp','relpan','fechasalidahasta','D',old.periodo||'|'||old.panel,old.periodo,old.panel,'D:'||comun.a_texto(old.fechasalidahasta),old.fechasalidahasta);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relpan FOR EACH ROW EXECUTE FUNCTION cvp.hisc_relpan_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_relpantarinf_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  v_operacion text:=substr(TG_OP,1,1);
BEGIN
  IF v_operacion='I' THEN
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
      VALUES ('cvp','relpantarinf','periodo','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||new.periodo,new.periodo);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_number)
      VALUES ('cvp','relpantarinf','informante','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.informante),new.informante);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_number)
      VALUES ('cvp','relpantarinf','visita','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.visita),new.visita);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_number)
      VALUES ('cvp','relpantarinf','panel','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.panel),new.panel);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_number)
      VALUES ('cvp','relpantarinf','tarea','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.tarea),new.tarea);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
      VALUES ('cvp','relpantarinf','observaciones','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.observaciones),new.observaciones);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
      VALUES ('cvp','relpantarinf','modi_usu','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_datetime)
      VALUES ('cvp','relpantarinf','modi_fec','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
      VALUES ('cvp','relpantarinf','modi_ope','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_datetime)
      VALUES ('cvp','relpantarinf','fechasalidadesde','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.fechasalidadesde),new.fechasalidadesde);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_datetime)
      VALUES ('cvp','relpantarinf','fechasalidahasta','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.fechasalidahasta),new.fechasalidahasta);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
      VALUES ('cvp','relpantarinf','observaciones_campo','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.observaciones_campo),new.observaciones_campo);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
      VALUES ('cvp','relpantarinf','codobservaciones','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.codobservaciones),new.codobservaciones);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
      VALUES ('cvp','relpantarinf','recuperos','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.recuperos),new.recuperos);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_datetime)
      VALUES ('cvp','relpantarinf','fecha_backup','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.fecha_backup),new.fecha_backup);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
      VALUES ('cvp','relpantarinf','token_relevamiento_backup','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.token_relevamiento_backup),new.token_relevamiento_backup);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
      VALUES ('cvp','relpantarinf','encuestador_backup','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,'I:'||comun.a_texto(new.encuestador_backup),new.encuestador_backup);
  END IF;
  IF v_operacion='U' THEN
    IF new.periodo IS DISTINCT FROM old.periodo THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
        VALUES ('cvp','relpantarinf','periodo','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
    END IF;
    IF new.informante IS DISTINCT FROM old.informante THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
        VALUES ('cvp','relpantarinf','informante','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
    END IF;
    IF new.visita IS DISTINCT FROM old.visita THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
        VALUES ('cvp','relpantarinf','visita','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.visita)||'->'||comun.a_texto(new.visita),old.visita,new.visita);
    END IF;
    IF new.panel IS DISTINCT FROM old.panel THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
        VALUES ('cvp','relpantarinf','panel','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.panel)||'->'||comun.a_texto(new.panel),old.panel,new.panel);
    END IF;
    IF new.tarea IS DISTINCT FROM old.tarea THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
        VALUES ('cvp','relpantarinf','tarea','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.tarea)||'->'||comun.a_texto(new.tarea),old.tarea,new.tarea);
    END IF;
    IF new.observaciones IS DISTINCT FROM old.observaciones THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
        VALUES ('cvp','relpantarinf','observaciones','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,old.observaciones||'->'||new.observaciones,old.observaciones,new.observaciones);
    END IF;
    IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
        VALUES ('cvp','relpantarinf','modi_usu','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
    END IF;
    IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime,new_datetime)
        VALUES ('cvp','relpantarinf','modi_fec','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
    END IF;
    IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
        VALUES ('cvp','relpantarinf','modi_ope','U',new.periodo||'|'||new.informante||'|'||new.visita'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
    END IF;
    IF new.fechasalidadesde IS DISTINCT FROM old.fechasalidadesde THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime,new_datetime)
        VALUES ('cvp','relpantarinf','fechasalidadesde','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.fechasalidadesde)||'->'||comun.a_texto(new.fechasalidadesde),old.fechasalidadesde,new.fechasalidadesde);
    END IF;
    IF new.fechasalidahasta IS DISTINCT FROM old.fechasalidahasta THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime,new_datetime)
        VALUES ('cvp','relpantarinf','fechasalidahasta','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.fechasalidahasta)||'->'||comun.a_texto(new.fechasalidahasta),old.fechasalidahasta,new.fechasalidahasta);
    END IF;
    IF new.observaciones_campo IS DISTINCT FROM old.observaciones_campo THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
        VALUES ('cvp','relpantarinf','observaciones_campo','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.observaciones_campo)||'->'||comun.a_texto(new.observaciones_campo),old.observaciones_campo,new.observaciones_campo);
    END IF;
    IF new.codobservaciones IS DISTINCT FROM old.codobservaciones THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
        VALUES ('cvp','relpantarinf','codobservaciones','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.codobservaciones)||'->'||comun.a_texto(new.codobservaciones),old.codobservaciones,new.codobservaciones);
    END IF;
    IF new.recuperos IS DISTINCT FROM old.recuperos THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
        VALUES ('cvp','relpantarinf','recuperos','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.recuperos)||'->'||comun.a_texto(new.recuperos),old.recuperos,new.recuperos);
    END IF;
    IF new.fecha_backup IS DISTINCT FROM old.fecha_backup THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime,new_datetime)
        VALUES ('cvp','relpantarinf','fecha_backup','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.fecha_backup)||'->'||comun.a_texto(new.fecha_backup),old.fecha_backup,new.fecha_backup);
    END IF;
    IF new.token_relevamiento_backup IS DISTINCT FROM old.token_relevamiento_backup THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
        VALUES ('cvp','relpantarinf','token_relevamiento_backup','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.token_relevamiento_backup)||'->'||comun.a_texto(new.token_relevamiento_backup),old.token_relevamiento_backup,new.token_relevamiento_backup);
    END IF;
    IF new.encuestador_backup IS DISTINCT FROM old.encuestador_backup THEN
      INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
        VALUES ('cvp','relpantarinf','encuestador_backup','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.panel||'|'||new.tarea,new.periodo,new.informante,new.visita,new.panel,new.tarea,comun.A_TEXTO(old.encuestador_backup)||'->'||comun.a_texto(new.encuestador_backup),old.encuestador_backup,new.encuestador_backup);
    END IF;
  END IF;
  IF v_operacion='D' THEN
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
      VALUES ('cvp','relpantarinf','periodo','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.periodo),old.periodo);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number)
      VALUES ('cvp','relpantarinf','informante','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.informante),old.informante);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number)
      VALUES ('cvp','relpantarinf','visita','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.visita),old.visita);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number)
      VALUES ('cvp','relpantarinf','panel','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.panel),old.panel);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number)
      VALUES ('cvp','relpantarinf','tarea','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.tarea),old.tarea);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
      VALUES ('cvp','relpantarinf','observaciones','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.observaciones),old.observaciones);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
      VALUES ('cvp','relpantarinf','modi_usu','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime)
      VALUES ('cvp','relpantarinf','modi_fec','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
      VALUES ('cvp','relpantarinf','modi_ope','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime)
      VALUES ('cvp','relpantarinf','fechasalidadesde','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.fechasalidadesde),old.fechasalidadesde);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime)
      VALUES ('cvp','relpantarinf','fechasalidahasta','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.fechasalidahasta),old.fechasalidahasta);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
      VALUES ('cvp','relpantarinf','observaciones_campo','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.observaciones_campo),old.observaciones_campo);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
      VALUES ('cvp','relpantarinf','codobservaciones','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.codobservaciones),old.codobservaciones);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
      VALUES ('cvp','relpantarinf','recuperos','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.recuperos),old.recuperos);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime)
      VALUES ('cvp','relpantarinf','fecha_backup','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.fecha_backup),old.fecha_backup);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
      VALUES ('cvp','relpantarinf','token_relevamiento_backup','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.token_relevamiento_backup),old.token_relevamiento_backup);
    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
      VALUES ('cvp','relpantarinf','encuestador_backup','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.panel||'|'||old.tarea,old.periodo,old.informante,old.visita,old.panel,old.tarea,'D:'||comun.a_texto(old.encuestador_backup),old.encuestador_backup);
    END IF;

    IF v_operacion<>'D' THEN
      RETURN new;
    ELSE
      RETURN old;
    END IF;
  END;

$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relpantarinf FOR EACH ROW EXECUTE FUNCTION cvp.hisc_relpantarinf_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_relpre_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$

  DECLARE
    v_operacion text:=substr(TG_OP,1,1);
  BEGIN

  IF v_operacion='I' THEN

        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
             VALUES ('cvp','relpre','periodo','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.periodo),new.periodo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
             VALUES ('cvp','relpre','producto','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.producto),new.producto);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_number)
             VALUES ('cvp','relpre','observacion','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.observacion),new.observacion);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_number)
             VALUES ('cvp','relpre','informante','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.informante),new.informante);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_number)
             VALUES ('cvp','relpre','formulario','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.formulario),new.formulario);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_number)
             VALUES ('cvp','relpre','precio','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.precio),new.precio);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
             VALUES ('cvp','relpre','tipoprecio','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.tipoprecio),new.tipoprecio);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_number)
             VALUES ('cvp','relpre','visita','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.visita),new.visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
             VALUES ('cvp','relpre','modi_usu','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_datetime)
             VALUES ('cvp','relpre','modi_fec','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
             VALUES ('cvp','relpre','modi_ope','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
             VALUES ('cvp','relpre','comentariosrelpre','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.comentariosrelpre),new.comentariosrelpre);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
             VALUES ('cvp','relpre','cambio','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.cambio),new.cambio);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_bool)
             VALUES ('cvp','relpre','ultima_visita','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.ultima_visita),new.ultima_visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
             VALUES ('cvp','relpre','observaciones','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.observaciones),new.observaciones);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_bool)
             VALUES ('cvp','relpre','esvisiblecomentarioendm','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.esvisiblecomentarioendm),new.esvisiblecomentarioendm);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,new_text)
             VALUES ('cvp','relpre','revisados','I',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,'I:'||comun.a_texto(new.revisados),new.revisados);
  END IF;
  IF v_operacion='U' THEN

        IF new.periodo IS DISTINCT FROM old.periodo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                 VALUES ('cvp','relpre','periodo','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
        END IF;
        IF new.producto IS DISTINCT FROM old.producto THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                 VALUES ('cvp','relpre','producto','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
        END IF;
        IF new.observacion IS DISTINCT FROM old.observacion THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                 VALUES ('cvp','relpre','observacion','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.observacion)||'->'||comun.a_texto(new.observacion),old.observacion,new.observacion);
        END IF;
        IF new.informante IS DISTINCT FROM old.informante THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                 VALUES ('cvp','relpre','informante','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
        END IF;
        IF new.formulario IS DISTINCT FROM old.formulario THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                 VALUES ('cvp','relpre','formulario','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.formulario)||'->'||comun.a_texto(new.formulario),old.formulario,new.formulario);
        END IF;
        IF new.precio IS DISTINCT FROM old.precio THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                 VALUES ('cvp','relpre','precio','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.precio)||'->'||comun.a_texto(new.precio),old.precio,new.precio);
        END IF;
        IF new.tipoprecio IS DISTINCT FROM old.tipoprecio THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                 VALUES ('cvp','relpre','tipoprecio','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.tipoprecio)||'->'||comun.a_texto(new.tipoprecio),old.tipoprecio,new.tipoprecio);
        END IF;
        IF new.visita IS DISTINCT FROM old.visita THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                 VALUES ('cvp','relpre','visita','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.visita)||'->'||comun.a_texto(new.visita),old.visita,new.visita);
        END IF;
        IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                 VALUES ('cvp','relpre','modi_usu','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
        END IF;
        IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','relpre','modi_fec','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
        END IF;
        IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                 VALUES ('cvp','relpre','modi_ope','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
        END IF;
        IF new.comentariosrelpre IS DISTINCT FROM old.comentariosrelpre THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                 VALUES ('cvp','relpre','comentariosrelpre','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.comentariosrelpre)||'->'||comun.a_texto(new.comentariosrelpre),old.comentariosrelpre,new.comentariosrelpre);
        END IF;
        IF new.cambio IS DISTINCT FROM old.cambio THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                 VALUES ('cvp','relpre','cambio','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.cambio)||'->'||comun.a_texto(new.cambio),old.cambio,new.cambio);
        END IF;
        IF new.ultima_visita IS DISTINCT FROM old.ultima_visita THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_bool,new_bool)
                 VALUES ('cvp','relpre','ultima_visita','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.ultima_visita)||'->'||comun.a_texto(new.ultima_visita),old.ultima_visita,new.ultima_visita);
        END IF;
        IF new.observaciones IS DISTINCT FROM old.observaciones THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                 VALUES ('cvp','relpre','observaciones','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.observaciones)||'->'||comun.a_texto(new.observaciones),old.observaciones,new.observaciones);
        END IF;
        IF new.esvisiblecomentarioendm IS DISTINCT FROM old.esvisiblecomentarioendm THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_bool,new_bool)
                 VALUES ('cvp','relpre','esvisiblecomentarioendm','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.esvisiblecomentarioendm)||'->'||comun.a_texto(new.esvisiblecomentarioendm),old.esvisiblecomentarioendm,new.esvisiblecomentarioendm);
        END IF;
        IF new.revisados IS DISTINCT FROM old.revisados THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                 VALUES ('cvp','relpre','revisados','U',new.periodo||'|'||new.producto||'|'||new.observacion||'|'||new.informante||'|'||new.visita,new.periodo,new.producto,new.observacion,new.informante,new.visita,comun.A_TEXTO(old.revisados)||'->'||comun.a_texto(new.revisados),old.revisados,new.revisados);
        END IF;
  END IF;
  IF v_operacion='D' THEN

        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
             VALUES ('cvp','relpre','periodo','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.periodo),old.periodo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
             VALUES ('cvp','relpre','producto','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.producto),old.producto);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number)
             VALUES ('cvp','relpre','observacion','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.observacion),old.observacion);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number)
             VALUES ('cvp','relpre','informante','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.informante),old.informante);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number)
             VALUES ('cvp','relpre','formulario','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.formulario),old.formulario);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number)
             VALUES ('cvp','relpre','precio','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.precio),old.precio);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
             VALUES ('cvp','relpre','tipoprecio','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.tipoprecio),old.tipoprecio);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_number)
             VALUES ('cvp','relpre','visita','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.visita),old.visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
             VALUES ('cvp','relpre','modi_usu','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_datetime)
             VALUES ('cvp','relpre','modi_fec','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
             VALUES ('cvp','relpre','modi_ope','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
             VALUES ('cvp','relpre','comentariosrelpre','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.comentariosrelpre),old.comentariosrelpre);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
             VALUES ('cvp','relpre','cambio','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.cambio),old.cambio);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_bool)
             VALUES ('cvp','relpre','ultima_visita','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.ultima_visita),old.ultima_visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
             VALUES ('cvp','relpre','observaciones','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.observaciones),old.observaciones);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_bool)
             VALUES ('cvp','relpre','esvisiblecomentarioendm','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.esvisiblecomentarioendm),old.esvisiblecomentarioendm);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,pk_number_3,pk_number_4,pk_number_5,change_value,old_text)
             VALUES ('cvp','relpre','revisados','D',old.periodo||'|'||old.producto||'|'||old.observacion||'|'||old.informante||'|'||old.visita,old.periodo,old.producto,old.observacion,old.informante,old.visita,'D:'||comun.a_texto(old.revisados),old.revisados);
  END IF;

  IF v_operacion<>'D' THEN
      RETURN new;
  ELSE
      RETURN old;
  END IF;
  END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relpre FOR EACH ROW EXECUTE FUNCTION cvp.hisc_relpre_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_relsup_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
   DECLARE
     v_operacion text:=substr(TG_OP,1,1);
   BEGIN
        
    IF v_operacion='I' THEN
        
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3, change_value,new_text)
             VALUES ('cvp','relsup','periodo','I',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel, new.supervisor,
             'I:'|| comun.a_texto(new.periodo),new.periodo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3, change_value,new_number)
             VALUES ('cvp','relsup','panel','I',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel, new.supervisor,
             'I:'|| comun.a_texto(new.panel),new.panel);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3, change_value,new_text)
             VALUES ('cvp','relsup','supervisor','I',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel, new.supervisor,
             'I:'|| comun.a_texto(new.supervisor),new.supervisor);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3, change_value,new_text)
             VALUES ('cvp','relsup','disponible','I',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel, new.supervisor,
             'I:'||comun.a_texto(new.disponible),new.disponible);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3, change_value,new_text)
             VALUES ('cvp','relsup','motivonodisponible','I',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel, new.supervisor,
             'I:'||comun.a_texto(new.motivonodisponible),new.motivonodisponible);     
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
             VALUES ('cvp','relsup','modi_usu','I',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel,new.supervisor,
             'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
             VALUES ('cvp','relsup','modi_fec','I',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel, new.supervisor,
             'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
             VALUES ('cvp','relsup','modi_ope','I',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel,new.supervisor,
             'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
     END IF;

     IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','relsup','periodo','U',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel,new.supervisor,
                     comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.panel IS DISTINCT FROM old.panel THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','relsup','panel','U',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel,new.supervisor, comun.A_TEXTO(old.panel)||'->'||comun.a_texto(new.panel),old.panel,new.panel);
            END IF;
            IF new.supervisor IS DISTINCT FROM old.supervisor THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','relsup','supervisor','U',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel,new.supervisor,
                     comun.A_TEXTO(old.supervisor)||'->'||comun.a_texto(new.supervisor),old.supervisor,new.supervisor);
            END IF;
            IF new.disponible IS DISTINCT FROM old.disponible THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','relsup','disponible','U',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel,new.supervisor,
                     comun.A_TEXTO(old.disponible)||'->'||comun.a_texto(new.disponible),old.disponible,new.disponible);
            END IF;  
            IF new.motivonodisponible IS DISTINCT FROM old.motivonodisponible THEN
                 INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','relsup','motivonodisponible','U',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel,new.supervisor,
                     comun.A_TEXTO(old.motivonodisponible)||'->'||comun.a_texto(new.motivonodisponible),old.motivonodisponible,new.motivonodisponible);         
            END IF; 
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','relsup','modi_usu','U',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel,new.supervisor,
                     comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','relsup','modi_fec','U',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel,new.supervisor,
                     comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','relsup','modi_ope','U',new.periodo||'|'||new.panel||'|'||new.supervisor,new.periodo,new.panel, new.supervisor, comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;    
            
    END IF;
    IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_text)
                     VALUES ('cvp','relsup','periodo','D',old.periodo||'|'||old.panel||'|'||old.supervisor,old.periodo,old.panel, old.supervisor, 'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_number)
                     VALUES('cvp','relsup','panel','D',old.periodo||'|'||old.panel||'|'||old.supervisor,old.periodo,old.panel,old.supervisor,
                     'D:'||comun.a_texto(old.panel),old.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_text)
                     VALUES('cvp','relsup','supervisor','D',old.periodo||'|'||old.panel||'|'||old.supervisor,old.periodo,old.panel, old.supervisor,
                     'D:'||comun.a_texto(old.supervisor),old.supervisor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_text)
                     VALUES('cvp','relsup','disponible','D',old.periodo||'|'||old.panel||'|'||old.supervisor,old.periodo,old.panel, old.supervisor,
                     'D:'||comun.a_texto(old.disponible),old.disponible);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_text)
                     VALUES('cvp','relsup','motivonodisponible','D',old.periodo||'|'||old.panel||'|'||old.supervisor,old.periodo,old.panel, old.supervisor,
                     'D:'||comun.a_texto(old.motivonodisponible),old.motivonodisponible);     
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_text)
                     VALUES ('cvp','relsup','modi_usu','D',old.periodo||'|'||old.panel||'|'||old.supervisor,old.periodo,old.panel, old.supervisor, 'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2, pk_text_3,change_value,old_datetime)
                     VALUES('cvp','relsup','modi_fec','D',old.periodo||'|'||old.panel||'|'||old.supervisor,old.periodo,old.panel, old.supervisor, 'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES('cvp','relsup','modi_ope','D',old.periodo||'|'||old.panel||'|'||old.supervisor,old.periodo,old.panel,old.supervisor,
                     'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
    END IF;  
    IF v_operacion<>'D' THEN
        RETURN new;
      ELSE
        RETURN old;  
      END IF;
   END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relsup FOR EACH ROW EXECUTE FUNCTION cvp.hisc_relsup_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_reltar_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','periodo','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||new.periodo,new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','RelTar','panel','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.panel),new.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','RelTar','tarea','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.tarea),new.tarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','supervisor','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.supervisor),new.supervisor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','encuestador','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.encuestador),new.encuestador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','realizada','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.realizada),new.realizada);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','resultado','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.resultado),new.resultado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','observaciones','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.observaciones),new.observaciones);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','RelTar','puntos','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.puntos),new.puntos);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','modi_usu','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
                     VALUES ('cvp','RelTar','modi_fec','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','modi_ope','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
                     VALUES ('cvp','RelTar','cargado','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.cargado),new.cargado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
                     VALUES ('cvp','RelTar','vencimiento_sincronizacion','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.vencimiento_sincronizacion),new.vencimiento_sincronizacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
                     VALUES ('cvp','RelTar','descargado','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.descargado),new.descargado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','id_instalacion','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.id_instalacion),new.id_instalacion);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
                     VALUES ('cvp','RelTar','vencimiento_sincronizacion2','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.vencimiento_sincronizacion2),new.vencimiento_sincronizacion2);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','archivo_manifiesto','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.archivo_manifiesto),new.archivo_manifiesto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','archivo_estructura','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.archivo_estructura),new.archivo_estructura);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','archivo_hdr','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.archivo_hdr),new.archivo_hdr);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
                     VALUES ('cvp','RelTar','fechasalidadesde','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.fechasalidadesde),new.fechasalidadesde);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
                     VALUES ('cvp','RelTar','fechasalidahasta','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.fechasalidahasta),new.fechasalidahasta);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','modalidad','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.modalidad),new.modalidad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','RelTar','visiblepararelevamiento','I',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,'I:'||comun.a_texto(new.visiblepararelevamiento),new.visiblepararelevamiento);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','periodo','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.panel IS DISTINCT FROM old.panel THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','RelTar','panel','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.panel)||'->'||comun.a_texto(new.panel),old.panel,new.panel);
            END IF;    
            IF new.tarea IS DISTINCT FROM old.tarea THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','RelTar','tarea','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.tarea)||'->'||comun.a_texto(new.tarea),old.tarea,new.tarea);
            END IF;    
            IF new.supervisor IS DISTINCT FROM old.supervisor THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','supervisor','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.supervisor)||'->'||comun.a_texto(new.supervisor),old.supervisor,new.supervisor);
            END IF;    
            IF new.encuestador IS DISTINCT FROM old.encuestador THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','encuestador','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.encuestador)||'->'||comun.a_texto(new.encuestador),old.encuestador,new.encuestador);
            END IF;    
            
            IF new.realizada IS DISTINCT FROM old.realizada THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','realizada','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.realizada)||'->'||comun.a_texto(new.realizada),old.realizada,new.realizada);
            END IF;    
            IF new.resultado IS DISTINCT FROM old.resultado THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','resultado','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,old.resultado||'->'||new.resultado
                     ,old.resultado,new.resultado);
            END IF;    
            IF new.observaciones IS DISTINCT FROM old.observaciones THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','observaciones','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,old.observaciones||'->'||new.observaciones,old.observaciones,new.observaciones);
            END IF;    
            IF new.puntos IS DISTINCT FROM old.puntos THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','RelTar','puntos','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.puntos)||'->'||comun.a_texto(new.puntos),old.puntos,new.puntos);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','modi_usu','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','RelTar','modi_fec','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','modi_ope','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
            IF new.cargado IS DISTINCT FROM old.cargado THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','RelTar','cargado','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.cargado)||'->'||comun.a_texto(new.cargado),old.cargado,new.cargado);
            END IF;    
            IF new.vencimiento_sincronizacion IS DISTINCT FROM old.vencimiento_sincronizacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','RelTar','vencimiento_sincronizacion','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.vencimiento_sincronizacion)||'->'||comun.a_texto(new.vencimiento_sincronizacion),old.vencimiento_sincronizacion,new.vencimiento_sincronizacion);
            END IF;    
            IF new.descargado IS DISTINCT FROM old.descargado THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','RelTar','descargado','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.descargado)||'->'||comun.a_texto(new.descargado),old.descargado,new.descargado);
            END IF;    
            IF new.id_instalacion IS DISTINCT FROM old.id_instalacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','id_instalacion','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,old.id_instalacion||'->'||new.id_instalacion,old.id_instalacion,new.id_instalacion);
            END IF;
                
            IF new.vencimiento_sincronizacion2 IS DISTINCT FROM old.vencimiento_sincronizacion2 THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','RelTar','vencimiento_sincronizacion2','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.vencimiento_sincronizacion2)||'->'||comun.a_texto(new.vencimiento_sincronizacion2),old.vencimiento_sincronizacion2,new.vencimiento_sincronizacion2);
            END IF;          
            IF new.archivo_manifiesto IS DISTINCT FROM old.archivo_manifiesto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','archivo_manifiesto','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,old.archivo_manifiesto||'->'||new.archivo_manifiesto
                     ,old.archivo_manifiesto,new.archivo_manifiesto);
            END IF;    
            IF new.archivo_estructura IS DISTINCT FROM old.archivo_estructura THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','archivo_estructura','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,old.archivo_estructura||'->'||new.archivo_estructura
                     ,old.archivo_estructura,new.archivo_estructura);
            END IF;    
            IF new.archivo_hdr IS DISTINCT FROM old.archivo_hdr THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','archivo_hdr','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,old.archivo_hdr||'->'||new.archivo_hdr
                     ,old.archivo_hdr,new.archivo_hdr);
            END IF;    
            IF new.fechasalidadesde IS DISTINCT FROM old.fechasalidadesde THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','RelTar','fechasalidadesde','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.fechasalidadesde)||'->'||comun.a_texto(new.fechasalidadesde),old.fechasalidadesde,new.fechasalidadesde);
            END IF;    
            IF new.fechasalidahasta IS DISTINCT FROM old.fechasalidahasta THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','RelTar','fechasalidahasta','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,comun.A_TEXTO(old.fechasalidahasta)||'->'||comun.a_texto(new.fechasalidahasta),old.fechasalidahasta,new.fechasalidahasta);
            END IF;    
            IF new.modalidad IS DISTINCT FROM old.modalidad THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','modalidad','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,old.modalidad||'->'||new.modalidad
                     ,old.modalidad,new.modalidad);
            END IF;    
            IF new.visiblepararelevamiento IS DISTINCT FROM old.visiblepararelevamiento THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','RelTar','visiblepararelevamiento','U',new.periodo||'|'||new.panel||'|'||new.tarea,new.periodo,new.panel,new.tarea,old.visiblepararelevamiento||'->'||new.visiblepararelevamiento
                     ,old.visiblepararelevamiento,new.visiblepararelevamiento);
            END IF;    
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','periodo','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','RelTar','panel','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.panel),old.panel);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','RelTar','tarea','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.tarea),old.tarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','supervisor','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.supervisor),old.supervisor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','encuestador','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.encuestador),old.encuestador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','realizada','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||old.realizada,old.realizada);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','resultado','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.resultado),old.resultado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','observaciones','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||old.observaciones,old.observaciones);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','puntos','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||old.puntos,old.puntos);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','modi_usu','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
                     VALUES ('cvp','RelTar','modi_fec','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','modi_ope','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
                     VALUES ('cvp','RelTar','cargado','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.cargado),old.cargado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
                     VALUES ('cvp','RelTar','vencimiento_sincronizacion','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.vencimiento_sincronizacion),old.vencimiento_sincronizacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
                     VALUES ('cvp','RelTar','descargado','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.descargado),old.descargado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','id_instalacion','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||old.id_instalacion,old.id_instalacion);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
                     VALUES ('cvp','RelTar','vencimiento_sincronizacion2','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.vencimiento_sincronizacion2),old.vencimiento_sincronizacion2);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','archivo_manifiesto','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.archivo_manifiesto),old.archivo_manifiesto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','archivo_estructura','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.archivo_estructura),old.archivo_estructura);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','archivo_hdr','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.archivo_hdr),old.archivo_hdr);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
                     VALUES ('cvp','RelTar','fechasalidadesde','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.fechasalidadesde),old.fechasalidadesde);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
                     VALUES ('cvp','RelTar','fechasalidahasta','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.fechasalidahasta),old.fechasalidahasta);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','modalidad','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.modalidad),old.modalidad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','RelTar','visiblepararelevamiento','D',old.periodo||'|'||old.panel||'|'||old.tarea,old.periodo,old.panel,old.tarea,'D:'||comun.a_texto(old.visiblepararelevamiento),old.visiblepararelevamiento);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.reltar FOR EACH ROW EXECUTE FUNCTION cvp.hisc_reltar_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_relvis_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
  DECLARE
    v_operacion text:=substr(TG_OP,1,1);
  BEGIN
    
  IF v_operacion='I' THEN
    
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','periodo','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.periodo),new.periodo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_number)
             VALUES ('cvp','relvis','informante','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.informante),new.informante);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_number)
             VALUES ('cvp','relvis','formulario','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.formulario),new.formulario);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_number)
             VALUES ('cvp','relvis','panel','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.panel),new.panel);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_number)
             VALUES ('cvp','relvis','tarea','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.tarea),new.tarea);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_datetime)
             VALUES ('cvp','relvis','fechasalida','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.fechasalida),new.fechasalida);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_datetime)
             VALUES ('cvp','relvis','fechaingreso','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.fechaingreso),new.fechaingreso);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','ingresador','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.ingresador),new.ingresador);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_number)
             VALUES ('cvp','relvis','razon','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.razon),new.razon);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_datetime)
             VALUES ('cvp','relvis','fechageneracion','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.fechageneracion),new.fechageneracion);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_number)
             VALUES ('cvp','relvis','visita','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.visita),new.visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_number)
             VALUES ('cvp','relvis','ultimavisita','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.ultimavisita),new.ultimavisita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','modi_usu','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_datetime)
             VALUES ('cvp','relvis','modi_fec','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','modi_ope','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','comentarios','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.comentarios),new.comentarios);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','encuestador','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.encuestador),new.encuestador);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','supervisor','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.supervisor),new.supervisor);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','recepcionista','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.recepcionista),new.recepcionista);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_number)
             VALUES ('cvp','relvis','informantereemplazante','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.informantereemplazante),new.informantereemplazante);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_bool)
             VALUES ('cvp','relvis','ultima_visita','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.ultima_visita),new.ultima_visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','verificado_rec','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.verificado_rec),new.verificado_rec);
		INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_bool)
             VALUES ('cvp','relvis','preciosgenerados','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.preciosgenerados),new.preciosgenerados);
		INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','token_relevamiento','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.token_relevamiento),new.token_relevamiento);
		INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,new_text)
             VALUES ('cvp','relvis','codcomentarios','I',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,'I:'||comun.a_texto(new.codcomentarios),new.codcomentarios);
  END IF;
  IF v_operacion='U' THEN
        
        IF new.periodo IS DISTINCT FROM old.periodo THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','periodo','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
        END IF;    
        IF new.informante IS DISTINCT FROM old.informante THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number,new_number)
                 VALUES ('cvp','relvis','informante','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
        END IF;    
        IF new.formulario IS DISTINCT FROM old.formulario THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number,new_number)
                 VALUES ('cvp','relvis','formulario','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.formulario)||'->'||comun.a_texto(new.formulario),old.formulario,new.formulario);
        END IF;    
        IF new.panel IS DISTINCT FROM old.panel THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number,new_number)
                 VALUES ('cvp','relvis','panel','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.panel)||'->'||comun.a_texto(new.panel),old.panel,new.panel);
        END IF;    
        IF new.tarea IS DISTINCT FROM old.tarea THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number,new_number)
                 VALUES ('cvp','relvis','tarea','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.tarea)||'->'||comun.a_texto(new.tarea),old.tarea,new.tarea);
        END IF;    
        IF new.fechasalida IS DISTINCT FROM old.fechasalida THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','relvis','fechasalida','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.fechasalida)||'->'||comun.a_texto(new.fechasalida),old.fechasalida,new.fechasalida);
        END IF;    
        IF new.fechaingreso IS DISTINCT FROM old.fechaingreso THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','relvis','fechaingreso','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.fechaingreso)||'->'||comun.a_texto(new.fechaingreso),old.fechaingreso,new.fechaingreso);
        END IF;    
        IF new.ingresador IS DISTINCT FROM old.ingresador THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','ingresador','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.ingresador)||'->'||comun.a_texto(new.ingresador),old.ingresador,new.ingresador);
        END IF;    
        IF new.razon IS DISTINCT FROM old.razon THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number,new_number)
                 VALUES ('cvp','relvis','razon','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.razon)||'->'||comun.a_texto(new.razon),old.razon,new.razon);
        END IF;    
        IF new.fechageneracion IS DISTINCT FROM old.fechageneracion THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','relvis','fechageneracion','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.fechageneracion)||'->'||comun.a_texto(new.fechageneracion),old.fechageneracion,new.fechageneracion);
        END IF;    
        IF new.visita IS DISTINCT FROM old.visita THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number,new_number)
                 VALUES ('cvp','relvis','visita','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.visita)||'->'||comun.a_texto(new.visita),old.visita,new.visita);
        END IF;    
        IF new.ultimavisita IS DISTINCT FROM old.ultimavisita THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number,new_number)
                 VALUES ('cvp','relvis','ultimavisita','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.ultimavisita)||'->'||comun.a_texto(new.ultimavisita),old.ultimavisita,new.ultimavisita);
        END IF;    
        IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','modi_usu','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
        END IF;    
        IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_datetime,new_datetime)
                 VALUES ('cvp','relvis','modi_fec','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
        END IF;    
        IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','modi_ope','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
        END IF;    
        IF new.comentarios IS DISTINCT FROM old.comentarios THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','comentarios','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.comentarios)||'->'||comun.a_texto(new.comentarios),old.comentarios,new.comentarios);
        END IF;    
        IF new.encuestador IS DISTINCT FROM old.encuestador THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','encuestador','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.encuestador)||'->'||comun.a_texto(new.encuestador),old.encuestador,new.encuestador);
        END IF;    
        IF new.supervisor IS DISTINCT FROM old.supervisor THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','supervisor','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.supervisor)||'->'||comun.a_texto(new.supervisor),old.supervisor,new.supervisor);
        END IF;    
        IF new.recepcionista IS DISTINCT FROM old.recepcionista THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','recepcionista','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.recepcionista)||'->'||comun.a_texto(new.recepcionista),old.recepcionista,new.recepcionista);
        END IF;    
        IF new.informantereemplazante IS DISTINCT FROM old.informantereemplazante THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number,new_number)
                 VALUES ('cvp','relvis','informantereemplazante','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.informantereemplazante)||'->'||comun.a_texto(new.informantereemplazante),old.informantereemplazante,new.informantereemplazante);
        END IF;
        IF new.ultima_visita IS DISTINCT FROM old.ultima_visita THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_bool,new_bool)
                 VALUES ('cvp','relvis','ultima_visita','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.ultima_visita)||'->'||comun.a_texto(new.ultima_visita),old.ultima_visita,new.ultima_visita);
        END IF;
        IF new.verificado_rec IS DISTINCT FROM old.verificado_rec THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','verificado_rec','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.verificado_rec)||'->'||comun.a_texto(new.verificado_rec),old.verificado_rec,new.verificado_rec);
        END IF;
		IF new.preciosgenerados IS DISTINCT FROM old.preciosgenerados THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_bool,new_bool)
                 VALUES ('cvp','relvis','preciosgenerados','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.preciosgenerados)||'->'||comun.a_texto(new.preciosgenerados),old.preciosgenerados,new.preciosgenerados);
        END IF;		
		IF new.token_relevamiento IS DISTINCT FROM old.token_relevamiento THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','token_relevamiento','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.token_relevamiento)||'->'||comun.a_texto(new.token_relevamiento),old.token_relevamiento,new.token_relevamiento);
        END IF;    
		IF new.codcomentarios IS DISTINCT FROM old.codcomentarios THEN
            INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text,new_text)
                 VALUES ('cvp','relvis','codcomentarios','U',new.periodo||'|'||new.informante||'|'||new.visita||'|'||new.formulario,new.periodo,new.informante,new.visita,new.formulario,comun.A_TEXTO(old.codcomentarios)||'->'||comun.a_texto(new.codcomentarios),old.codcomentarios,new.codcomentarios);
        END IF;    
  END IF;
  IF v_operacion='D' THEN
    
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','periodo','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.periodo),old.periodo);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number)
             VALUES ('cvp','relvis','informante','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.informante),old.informante);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number)
             VALUES ('cvp','relvis','formulario','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.formulario),old.formulario);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number)
             VALUES ('cvp','relvis','panel','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.panel),old.panel);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number)
             VALUES ('cvp','relvis','tarea','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.tarea),old.tarea);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_datetime)
             VALUES ('cvp','relvis','fechasalida','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.fechasalida),old.fechasalida);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_datetime)
             VALUES ('cvp','relvis','fechaingreso','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.fechaingreso),old.fechaingreso);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','ingresador','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.ingresador),old.ingresador);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number)
             VALUES ('cvp','relvis','razon','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.razon),old.razon);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_datetime)
             VALUES ('cvp','relvis','fechageneracion','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.fechageneracion),old.fechageneracion);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number)
             VALUES ('cvp','relvis','visita','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.visita),old.visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number)
             VALUES ('cvp','relvis','ultimavisita','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.ultimavisita),old.ultimavisita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','modi_usu','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_datetime)
             VALUES ('cvp','relvis','modi_fec','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','modi_ope','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','comentarios','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.comentarios),old.comentarios);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','encuestador','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.encuestador),old.encuestador);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','supervisor','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.supervisor),old.supervisor);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','recepcionista','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.recepcionista),old.recepcionista);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_number)
             VALUES ('cvp','relvis','informantereemplazante','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.informantereemplazante),old.informantereemplazante);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_bool)
             VALUES ('cvp','relvis','ultima_visita','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.ultima_visita),old.ultima_visita);
        INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','verificado_rec','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.verificado_rec),old.verificado_rec);
	    INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_bool)
             VALUES ('cvp','relvis','preciosgenerados','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.preciosgenerados),old.preciosgenerados);
		INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','token_relevamiento','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.token_relevamiento),old.token_relevamiento);
		INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,pk_number_4,change_value,old_text)
             VALUES ('cvp','relvis','codcomentarios','D',old.periodo||'|'||old.informante||'|'||old.visita||'|'||old.formulario,old.periodo,old.informante,old.visita,old.formulario,'D:'||comun.a_texto(old.codcomentarios),old.codcomentarios);
  END IF;
  
  IF v_operacion<>'D' THEN
      RETURN new;
  ELSE
      RETURN old;  
  END IF;
  END;
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.relvis FOR EACH ROW EXECUTE FUNCTION cvp.hisc_relvis_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_rubros_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','rubros','rubro','I',new.rubro,new.rubro,'I:'||comun.a_texto(new.rubro),new.rubro);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','rubros','nombrerubro','I',new.rubro,new.rubro,'I:'||comun.a_texto(new.nombrerubro),new.nombrerubro);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','rubros','tipoinformante','I',new.rubro,new.rubro,'I:'||comun.a_texto(new.tipoinformante),new.tipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','rubros','despacho','I',new.rubro,new.rubro,'I:'||comun.a_texto(new.despacho),new.despacho);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','rubros','grupozonal','I',new.rubro,new.rubro,'I:'||comun.a_texto(new.grupozonal),new.grupozonal);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.rubro IS DISTINCT FROM old.rubro THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','rubros','rubro','U',new.rubro,new.rubro,comun.A_TEXTO(old.rubro)||'->'||comun.a_texto(new.rubro),old.rubro,new.rubro);
            END IF;    
            IF new.nombrerubro IS DISTINCT FROM old.nombrerubro THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','rubros','nombrerubro','U',new.rubro,new.rubro,comun.A_TEXTO(old.nombrerubro)||'->'||comun.a_texto(new.nombrerubro),old.nombrerubro,new.nombrerubro);
            END IF;    
            IF new.tipoinformante IS DISTINCT FROM old.tipoinformante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','rubros','tipoinformante','U',new.rubro,new.rubro,comun.A_TEXTO(old.tipoinformante)||'->'||comun.a_texto(new.tipoinformante),old.tipoinformante,new.tipoinformante);
            END IF;    
            IF new.despacho IS DISTINCT FROM old.despacho THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','rubros','despacho','U',new.rubro,new.rubro,comun.A_TEXTO(old.despacho)||'->'||comun.a_texto(new.despacho),old.despacho,new.despacho);
            END IF;    
            IF new.grupozonal IS DISTINCT FROM old.grupozonal THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','rubros','grupozonal','U',new.rubro,new.rubro,comun.A_TEXTO(old.grupozonal)||'->'||comun.a_texto(new.grupozonal),old.grupozonal,new.grupozonal);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','rubros','rubro','D',old.rubro,old.rubro,'D:'||comun.a_texto(old.rubro),old.rubro);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','rubros','nombrerubro','D',old.rubro,old.rubro,'D:'||comun.a_texto(old.nombrerubro),old.nombrerubro);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','rubros','tipoinformante','D',old.rubro,old.rubro,'D:'||comun.a_texto(old.tipoinformante),old.tipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','rubros','despacho','D',old.rubro,old.rubro,'D:'||comun.a_texto(old.despacho),old.despacho);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','rubros','grupozonal','D',old.rubro,old.rubro,'D:'||comun.a_texto(old.grupozonal),old.grupozonal);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.rubros FOR EACH ROW EXECUTE FUNCTION cvp.hisc_rubros_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_tareas_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','tareas','tarea','I',new.tarea,new.tarea,'I:'||comun.a_texto(new.tarea),new.tarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','tareas','encuestador','I',new.tarea,new.tarea,'I:'||comun.a_texto(new.encuestador),new.encuestador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','tareas','activa','I',new.tarea,new.tarea,'I:'||comun.a_texto(new.activa),new.activa);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','tareas','periodobaja','I',new.tarea,new.tarea,'I:'||comun.a_texto(new.periodobaja),new.periodobaja);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','tareas','operativo','I',new.tarea,new.tarea,'I:'||comun.a_texto(new.operativo),new.operativo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_text)
                     VALUES ('cvp','tareas','recepcionista','I',new.tarea,new.tarea,'I:'||comun.a_texto(new.recepcionista),new.recepcionista);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.tarea IS DISTINCT FROM old.tarea THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','tareas','tarea','U',new.tarea,new.tarea,comun.A_TEXTO(old.tarea)||'->'||comun.a_texto(new.tarea),old.tarea,new.tarea);
            END IF;    
            IF new.encuestador IS DISTINCT FROM old.encuestador THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','tareas','encuestador','U',new.tarea,new.tarea,comun.A_TEXTO(old.encuestador)||'->'||comun.a_texto(new.encuestador),old.encuestador,new.encuestador);
            END IF;
            IF new.activa IS DISTINCT FROM old.activa THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','tareas','activa','U',new.tarea,new.tarea,comun.A_TEXTO(old.activa)||'->'||comun.a_texto(new.activa),old.activa,new.activa);
            END IF;
            IF new.periodobaja IS DISTINCT FROM old.periodobaja THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','tareas','periodobaja','U',new.tarea,new.tarea,comun.A_TEXTO(old.periodobaja)||'->'||comun.a_texto(new.periodobaja),old.periodobaja,new.periodobaja);
            END IF;
            IF new.operativo IS DISTINCT FROM old.operativo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','tareas','operativo','U',new.tarea,new.tarea,comun.A_TEXTO(old.operativo)||'->'||comun.a_texto(new.operativo),old.operativo,new.operativo);
            END IF;
            IF new.recepcionista IS DISTINCT FROM old.recepcionista THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text,new_text)
                     VALUES ('cvp','tareas','recepcionista','U',new.tarea,new.tarea,comun.A_TEXTO(old.recepcionista)||'->'||comun.a_texto(new.recepcionista),old.recepcionista,new.recepcionista);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','tareas','tarea','D',old.tarea,old.tarea,'D:'||comun.a_texto(old.tarea),old.tarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','tareas','encuestador','D',old.tarea,old.tarea,'D:'||comun.a_texto(old.encuestador),old.encuestador);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','tareas','activa','D',old.tarea,old.tarea,'D:'||comun.a_texto(old.activa),old.activa);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','tareas','periodobaja','D',old.tarea,old.tarea,'D:'||comun.a_texto(old.periodobaja),old.periodobaja);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','tareas','operativo','D',old.tarea,old.tarea,'D:'||comun.a_texto(old.operativo),old.operativo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_text)
                     VALUES ('cvp','tareas','recepcionista','D',old.tarea,old.tarea,'D:'||comun.a_texto(old.recepcionista),old.recepcionista);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     
$function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.tareas FOR EACH ROW EXECUTE FUNCTION cvp.hisc_tareas_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_tipoinf_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','tipoinf','tipoinformante','I',new.tipoinformante,new.tipoinformante,'I:'||comun.a_texto(new.tipoinformante),new.tipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','tipoinf','otrotipoinformante','I',new.tipoinformante,new.tipoinformante,'I:'||comun.a_texto(new.otrotipoinformante),new.otrotipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','tipoinf','nombretipoinformante','I',new.tipoinformante,new.tipoinformante,'I:'||comun.a_texto(new.nombretipoinformante),new.nombretipoinformante);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.tipoinformante IS DISTINCT FROM old.tipoinformante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','tipoinf','tipoinformante','U',new.tipoinformante,new.tipoinformante,comun.A_TEXTO(old.tipoinformante)||'->'||comun.a_texto(new.tipoinformante),old.tipoinformante,new.tipoinformante);
            END IF;    
            IF new.otrotipoinformante IS DISTINCT FROM old.otrotipoinformante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','tipoinf','otrotipoinformante','U',new.tipoinformante,new.tipoinformante,comun.A_TEXTO(old.otrotipoinformante)||'->'||comun.a_texto(new.otrotipoinformante),old.otrotipoinformante,new.otrotipoinformante);
            END IF;    
            IF new.nombretipoinformante IS DISTINCT FROM old.nombretipoinformante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','tipoinf','nombretipoinformante','U',new.tipoinformante,new.tipoinformante,comun.A_TEXTO(old.nombretipoinformante)||'->'||comun.a_texto(new.nombretipoinformante),old.nombretipoinformante,new.nombretipoinformante);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','tipoinf','tipoinformante','D',old.tipoinformante,old.tipoinformante,'D:'||comun.a_texto(old.tipoinformante),old.tipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','tipoinf','otrotipoinformante','D',old.tipoinformante,old.tipoinformante,'D:'||comun.a_texto(old.otrotipoinformante),old.otrotipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','tipoinf','nombretipoinformante','D',old.tipoinformante,old.tipoinformante,'D:'||comun.a_texto(old.nombretipoinformante),old.nombretipoinformante);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.tipoinf FOR EACH ROW EXECUTE FUNCTION cvp.hisc_tipoinf_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_tipopre_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','tipopre','tipoprecio','I',new.tipoprecio,new.tipoprecio,'I:'||comun.a_texto(new.tipoprecio),new.tipoprecio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','tipopre','nombretipoprecio','I',new.tipoprecio,new.tipoprecio,'I:'||comun.a_texto(new.nombretipoprecio),new.nombretipoprecio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','tipopre','espositivo','I',new.tipoprecio,new.tipoprecio,'I:'||comun.a_texto(new.espositivo),new.espositivo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,new_text)
                     VALUES ('cvp','tipopre','visibleparaencuestador','I',new.tipoprecio,new.tipoprecio,'I:'||comun.a_texto(new.visibleparaencuestador),new.visibleparaencuestador);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.tipoprecio IS DISTINCT FROM old.tipoprecio THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','tipopre','tipoprecio','U',new.tipoprecio,new.tipoprecio,comun.A_TEXTO(old.tipoprecio)||'->'||comun.a_texto(new.tipoprecio),old.tipoprecio,new.tipoprecio);
            END IF;    
            IF new.nombretipoprecio IS DISTINCT FROM old.nombretipoprecio THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','tipopre','nombretipoprecio','U',new.tipoprecio,new.tipoprecio,comun.A_TEXTO(old.nombretipoprecio)||'->'||comun.a_texto(new.nombretipoprecio),old.nombretipoprecio,new.nombretipoprecio);
            END IF;    
            IF new.espositivo IS DISTINCT FROM old.espositivo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','tipopre','espositivo','U',new.tipoprecio,new.tipoprecio,comun.A_TEXTO(old.espositivo)||'->'||comun.a_texto(new.espositivo),old.espositivo,new.espositivo);
            END IF;    
            IF new.visibleparaencuestador IS DISTINCT FROM old.visibleparaencuestador THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text,new_text)
                     VALUES ('cvp','tipopre','visibleparaencuestador','U',new.tipoprecio,new.tipoprecio,comun.A_TEXTO(old.visibleparaencuestador)||'->'||comun.a_texto(new.visibleparaencuestador),old.visibleparaencuestador,new.visibleparaencuestador);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','tipopre','tipoprecio','D',old.tipoprecio,old.tipoprecio,'D:'||comun.a_texto(old.tipoprecio),old.tipoprecio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','tipopre','nombretipoprecio','D',old.tipoprecio,old.tipoprecio,'D:'||comun.a_texto(old.nombretipoprecio),old.nombretipoprecio);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','tipopre','espositivo','D',old.tipoprecio,old.tipoprecio,'D:'||comun.a_texto(old.espositivo),old.espositivo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,change_value,old_text)
                     VALUES ('cvp','tipopre','visibleparaencuestador','D',old.tipoprecio,old.tipoprecio,'D:'||comun.a_texto(old.visibleparaencuestador),old.visibleparaencuestador);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.tipopre FOR EACH ROW EXECUTE FUNCTION cvp.hisc_tipopre_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_valvalatr_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','ValValAtr','producto','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.producto),new.producto);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','ValValAtr','atributo','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.atributo),new.atributo);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','ValValAtr','valor','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.valor),new.valor);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_bool)
                     VALUES ('cvp','ValValAtr','validar','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.validar),new.validar);

                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','ValValAtr','ponderadorAtr','I',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,'I:'||comun.a_texto(new.ponderadorAtr),new.ponderadorAtr);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','ValValAtr','producto','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.atributo IS DISTINCT FROM old.atributo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','ValValAtr','atributo','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.atributo)||'->'||comun.a_texto(new.atributo),old.atributo,new.atributo);
            END IF;    
            IF new.valor IS DISTINCT FROM old.valor THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','ValValAtr','valor','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.valor)||'->'||comun.a_texto(new.valor),old.valor,new.valor);
            END IF;    
            IF new.validar IS DISTINCT FROM old.validar THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_bool,new_bool)
                     VALUES ('cvp','ValValAtr','validar','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.validar)||'->'||comun.a_texto(new.validar),old.validar,new.validar);
            END IF;    
            IF new.ponderadorAtr IS DISTINCT FROM old.ponderadorAtr THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','ValValAtr','ponderadorAtr','U',new.producto||'|'||new.atributo||'|'||new.valor,new.producto,new.atributo,new.valor,comun.A_TEXTO(old.ponderadorAtr)||'->'||comun.a_texto(new.ponderadorAtr),old.ponderadorAtr,new.ponderadorAtr);
            END IF;    
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','ValValAtr','producto','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','ValValAtr','atributo','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.atributo),old.atributo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','ValValAtr','valor','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.valor),old.valor);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_bool)
                     VALUES ('cvp','ValValAtr','validar','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.validar),old.validar);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','ValValAtr','ponderadorAtr','D',old.producto||'|'||old.atributo||'|'||old.valor,old.producto,old.atributo,old.valor,'D:'||comun.a_texto(old.ponderadorAtr),old.ponderadorAtr);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.valvalatr FOR EACH ROW EXECUTE FUNCTION cvp.hisc_valvalatr_trg();
