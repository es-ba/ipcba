CREATE OR REPLACE FUNCTION cvp.hisc_personalmigtemp_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_number)
                     VALUES ('cvp','personalmigtemp','usuario','I',new.usuario||'|'||new.periodo,new.usuario,new.periodo,'I:'||comun.a_texto(new.usuario),new.usuario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','personalmigtemp','tarea','I',new.usuario||'|'||new.periodo,new.usuario,new.periodo,'I:'||comun.a_texto(new.tarea),new.tarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','personalmigtemp','periodo','I',new.usuario||'|'||new.periodo,new.usuario,new.periodo,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','personalmigtemp','persona','I',new.usuario||'|'||new.periodo,new.usuario,new.periodo,'I:'||comun.a_texto(new.persona),new.persona);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','personalmigtemp','activo','I',new.usuario||'|'||new.periodo,new.usuario,new.periodo,'I:'||comun.a_texto(new.activo),new.activo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','personalmigtemp','obs','I',new.usuario||'|'||new.periodo,new.usuario,new.periodo,'I:'||comun.a_texto(new.obs),new.obs);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.usuario IS DISTINCT FROM old.usuario THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_number,new_number)
                     VALUES ('cvp','personalmigtemp','usuario','U',new.usuario||'|'||new.periodo,new.usuario,new.periodo,comun.A_TEXTO(old.usuario)||'->'||comun.a_texto(new.usuario),old.usuario,new.usuario);
            END IF;    
            IF new.tarea IS DISTINCT FROM old.tarea THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','personalmigtemp','tarea','U',new.usuario||'|'||new.periodo,new.usuario,new.periodo,comun.A_TEXTO(old.tarea)||'->'||comun.a_texto(new.tarea),old.tarea,new.tarea);
            END IF;    
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','personalmigtemp','periodo','U',new.usuario||'|'||new.periodo,new.usuario,new.periodo,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.persona IS DISTINCT FROM old.persona THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','personalmigtemp','persona','U',new.usuario||'|'||new.periodo,new.usuario,new.periodo,comun.A_TEXTO(old.persona)||'->'||comun.a_texto(new.persona),old.persona,new.persona);
            END IF;    
            IF new.activo IS DISTINCT FROM old.activo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','personalmigtemp','activo','U',new.usuario||'|'||new.periodo,new.usuario,new.periodo,comun.A_TEXTO(old.activo)||'->'||comun.a_texto(new.activo),old.activo,new.activo);
            END IF;    
            IF new.obs IS DISTINCT FROM old.obs THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','personalmigtemp','obs','U',new.usuario||'|'||new.periodo,new.usuario,new.periodo,comun.A_TEXTO(old.obs)||'->'||comun.a_texto(new.obs),old.obs,new.obs);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_number)
                     VALUES ('cvp','personalmigtemp','usuario','D',old.usuario||'|'||old.periodo,old.usuario,old.periodo,'D:'||comun.a_texto(old.usuario),old.usuario);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','personalmigtemp','tarea','D',old.usuario||'|'||old.periodo,old.usuario,old.periodo,'D:'||comun.a_texto(old.tarea),old.tarea);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','personalmigtemp','periodo','D',old.usuario||'|'||old.periodo,old.usuario,old.periodo,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','personalmigtemp','persona','D',old.usuario||'|'||old.periodo,old.usuario,old.periodo,'D:'||comun.a_texto(old.persona),old.persona);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','personalmigtemp','activo','D',old.usuario||'|'||old.periodo,old.usuario,old.periodo,'D:'||comun.a_texto(old.activo),old.activo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','personalmigtemp','obs','D',old.usuario||'|'||old.periodo,old.usuario,old.periodo,'D:'||comun.a_texto(old.obs),old.obs);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;
