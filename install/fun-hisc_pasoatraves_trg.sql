CREATE OR REPLACE FUNCTION cvp.hisc_pasoatraves_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_bool_1,change_value,new_bool)
                     VALUES ('cvp','pasoatraves','unicoregistro','I',new.unicoregistro,new.unicoregistro,'I:'||comun.a_texto(new.unicoregistro),new.unicoregistro);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_bool_1,change_value,new_text)
                     VALUES ('cvp','pasoatraves','tipo','I',new.unicoregistro,new.unicoregistro,'I:'||comun.a_texto(new.tipo),new.tipo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_bool_1,change_value,new_text)
                     VALUES ('cvp','pasoatraves','valor','I',new.unicoregistro,new.unicoregistro,'I:'||comun.a_texto(new.valor),new.valor);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.unicoregistro IS DISTINCT FROM old.unicoregistro THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_bool_1,change_value,old_bool,new_bool)
                     VALUES ('cvp','pasoatraves','unicoregistro','U',new.unicoregistro,new.unicoregistro,comun.A_TEXTO(old.unicoregistro)||'->'||comun.a_texto(new.unicoregistro),old.unicoregistro,new.unicoregistro);
            END IF;    
            IF new.tipo IS DISTINCT FROM old.tipo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_bool_1,change_value,old_text,new_text)
                     VALUES ('cvp','pasoatraves','tipo','U',new.unicoregistro,new.unicoregistro,comun.A_TEXTO(old.tipo)||'->'||comun.a_texto(new.tipo),old.tipo,new.tipo);
            END IF;    
            IF new.valor IS DISTINCT FROM old.valor THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_bool_1,change_value,old_text,new_text)
                     VALUES ('cvp','pasoatraves','valor','U',new.unicoregistro,new.unicoregistro,comun.A_TEXTO(old.valor)||'->'||comun.a_texto(new.valor),old.valor,new.valor);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_bool_1,change_value,old_bool)
                     VALUES ('cvp','pasoatraves','unicoregistro','D',old.unicoregistro,old.unicoregistro,'D:'||comun.a_texto(old.unicoregistro),old.unicoregistro);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_bool_1,change_value,old_text)
                     VALUES ('cvp','pasoatraves','tipo','D',old.unicoregistro,old.unicoregistro,'D:'||comun.a_texto(old.tipo),old.tipo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_bool_1,change_value,old_text)
                     VALUES ('cvp','pasoatraves','valor','D',old.unicoregistro,old.unicoregistro,'D:'||comun.a_texto(old.valor),old.valor);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;
