CREATE OR REPLACE FUNCTION cvp.hisc_foresp_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,new_number)
                     VALUES ('cvp','foresp','formulario','I',new.formulario||'|'||new.producto||'|'||new.especificacion,new.formulario,new.producto,new.especificacion,'I:'||comun.a_texto(new.formulario),new.formulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,new_text)
                     VALUES ('cvp','foresp','producto','I',new.formulario||'|'||new.producto||'|'||new.especificacion,new.formulario,new.producto,new.especificacion,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,new_number)
                     VALUES ('cvp','foresp','especificacion','I',new.formulario||'|'||new.producto||'|'||new.especificacion,new.formulario,new.producto,new.especificacion,'I:'||comun.a_texto(new.especificacion),new.especificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,new_number)
                     VALUES ('cvp','foresp','orden','I',new.formulario||'|'||new.producto||'|'||new.especificacion,new.formulario,new.producto,new.especificacion,'I:'||comun.a_texto(new.orden),new.orden);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.formulario IS DISTINCT FROM old.formulario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,old_number,new_number)
                     VALUES ('cvp','foresp','formulario','U',new.formulario||'|'||new.producto||'|'||new.especificacion,new.formulario,new.producto,new.especificacion,comun.A_TEXTO(old.formulario)||'->'||comun.a_texto(new.formulario),old.formulario,new.formulario);
            END IF;    
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','foresp','producto','U',new.formulario||'|'||new.producto||'|'||new.especificacion,new.formulario,new.producto,new.especificacion,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.especificacion IS DISTINCT FROM old.especificacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,old_number,new_number)
                     VALUES ('cvp','foresp','especificacion','U',new.formulario||'|'||new.producto||'|'||new.especificacion,new.formulario,new.producto,new.especificacion,comun.A_TEXTO(old.especificacion)||'->'||comun.a_texto(new.especificacion),old.especificacion,new.especificacion);
            END IF;    
            IF new.orden IS DISTINCT FROM old.orden THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,old_number,new_number)
                     VALUES ('cvp','foresp','orden','U',new.formulario||'|'||new.producto||'|'||new.especificacion,new.formulario,new.producto,new.especificacion,comun.A_TEXTO(old.orden)||'->'||comun.a_texto(new.orden),old.orden,new.orden);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,old_number)
                     VALUES ('cvp','foresp','formulario','D',old.formulario||'|'||old.producto||'|'||old.especificacion,old.formulario,old.producto,old.especificacion,'D:'||comun.a_texto(old.formulario),old.formulario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','foresp','producto','D',old.formulario||'|'||old.producto||'|'||old.especificacion,old.formulario,old.producto,old.especificacion,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,old_number)
                     VALUES ('cvp','foresp','especificacion','D',old.formulario||'|'||old.producto||'|'||old.especificacion,old.formulario,old.producto,old.especificacion,'D:'||comun.a_texto(old.especificacion),old.especificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,pk_number_3,change_value,old_number)
                     VALUES ('cvp','foresp','orden','D',old.formulario||'|'||old.producto||'|'||old.especificacion,old.formulario,old.producto,old.especificacion,'D:'||comun.a_texto(old.orden),old.orden);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;
