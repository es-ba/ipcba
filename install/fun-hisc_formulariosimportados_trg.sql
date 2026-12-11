CREATE OR REPLACE FUNCTION cvp.hisc_formulariosimportados_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,new_number)
                     VALUES ('cvp','formulariosimportados','ano','I',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,'I:'||comun.a_texto(new.ano),new.ano);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,new_number)
                     VALUES ('cvp','formulariosimportados','mes','I',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,'I:'||comun.a_texto(new.mes),new.mes);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,new_number)
                     VALUES ('cvp','formulariosimportados','razon','I',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,'I:'||comun.a_texto(new.razon),new.razon);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,new_number)
                     VALUES ('cvp','formulariosimportados','informante','I',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,'I:'||comun.a_texto(new.informante),new.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,new_text)
                     VALUES ('cvp','formulariosimportados','producto','I',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,new_text)
                     VALUES ('cvp','formulariosimportados','nombre','I',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,'I:'||comun.a_texto(new.nombre),new.nombre);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,new_number)
                     VALUES ('cvp','formulariosimportados','observacion','I',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,'I:'||comun.a_texto(new.observacion),new.observacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,new_text)
                     VALUES ('cvp','formulariosimportados','atributo','I',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,'I:'||comun.a_texto(new.atributo),new.atributo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,new_text)
                     VALUES ('cvp','formulariosimportados','valor','I',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,'I:'||comun.a_texto(new.valor),new.valor);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.ano IS DISTINCT FROM old.ano THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number,new_number)
                     VALUES ('cvp','formulariosimportados','ano','U',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,comun.A_TEXTO(old.ano)||'->'||comun.a_texto(new.ano),old.ano,new.ano);
            END IF;    
            IF new.mes IS DISTINCT FROM old.mes THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number,new_number)
                     VALUES ('cvp','formulariosimportados','mes','U',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,comun.A_TEXTO(old.mes)||'->'||comun.a_texto(new.mes),old.mes,new.mes);
            END IF;    
            IF new.razon IS DISTINCT FROM old.razon THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number,new_number)
                     VALUES ('cvp','formulariosimportados','razon','U',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,comun.A_TEXTO(old.razon)||'->'||comun.a_texto(new.razon),old.razon,new.razon);
            END IF;    
            IF new.informante IS DISTINCT FROM old.informante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number,new_number)
                     VALUES ('cvp','formulariosimportados','informante','U',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
            END IF;    
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_text,new_text)
                     VALUES ('cvp','formulariosimportados','producto','U',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.nombre IS DISTINCT FROM old.nombre THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_text,new_text)
                     VALUES ('cvp','formulariosimportados','nombre','U',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,comun.A_TEXTO(old.nombre)||'->'||comun.a_texto(new.nombre),old.nombre,new.nombre);
            END IF;    
            IF new.observacion IS DISTINCT FROM old.observacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number,new_number)
                     VALUES ('cvp','formulariosimportados','observacion','U',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,comun.A_TEXTO(old.observacion)||'->'||comun.a_texto(new.observacion),old.observacion,new.observacion);
            END IF;    
            IF new.atributo IS DISTINCT FROM old.atributo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_text,new_text)
                     VALUES ('cvp','formulariosimportados','atributo','U',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,comun.A_TEXTO(old.atributo)||'->'||comun.a_texto(new.atributo),old.atributo,new.atributo);
            END IF;    
            IF new.valor IS DISTINCT FROM old.valor THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_text,new_text)
                     VALUES ('cvp','formulariosimportados','valor','U',new.ano||'|'||new.mes||'|'||new.informante||'|'||new.producto||'|'||new.observacion||'|'||new.atributo,new.ano,new.mes,new.informante,new.producto,new.observacion,new.atributo,comun.A_TEXTO(old.valor)||'->'||comun.a_texto(new.valor),old.valor,new.valor);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number)
                     VALUES ('cvp','formulariosimportados','ano','D',old.ano||'|'||old.mes||'|'||old.informante||'|'||old.producto||'|'||old.observacion||'|'||old.atributo,old.ano,old.mes,old.informante,old.producto,old.observacion,old.atributo,'D:'||comun.a_texto(old.ano),old.ano);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number)
                     VALUES ('cvp','formulariosimportados','mes','D',old.ano||'|'||old.mes||'|'||old.informante||'|'||old.producto||'|'||old.observacion||'|'||old.atributo,old.ano,old.mes,old.informante,old.producto,old.observacion,old.atributo,'D:'||comun.a_texto(old.mes),old.mes);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number)
                     VALUES ('cvp','formulariosimportados','razon','D',old.ano||'|'||old.mes||'|'||old.informante||'|'||old.producto||'|'||old.observacion||'|'||old.atributo,old.ano,old.mes,old.informante,old.producto,old.observacion,old.atributo,'D:'||comun.a_texto(old.razon),old.razon);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number)
                     VALUES ('cvp','formulariosimportados','informante','D',old.ano||'|'||old.mes||'|'||old.informante||'|'||old.producto||'|'||old.observacion||'|'||old.atributo,old.ano,old.mes,old.informante,old.producto,old.observacion,old.atributo,'D:'||comun.a_texto(old.informante),old.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_text)
                     VALUES ('cvp','formulariosimportados','producto','D',old.ano||'|'||old.mes||'|'||old.informante||'|'||old.producto||'|'||old.observacion||'|'||old.atributo,old.ano,old.mes,old.informante,old.producto,old.observacion,old.atributo,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_text)
                     VALUES ('cvp','formulariosimportados','nombre','D',old.ano||'|'||old.mes||'|'||old.informante||'|'||old.producto||'|'||old.observacion||'|'||old.atributo,old.ano,old.mes,old.informante,old.producto,old.observacion,old.atributo,'D:'||comun.a_texto(old.nombre),old.nombre);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_number)
                     VALUES ('cvp','formulariosimportados','observacion','D',old.ano||'|'||old.mes||'|'||old.informante||'|'||old.producto||'|'||old.observacion||'|'||old.atributo,old.ano,old.mes,old.informante,old.producto,old.observacion,old.atributo,'D:'||comun.a_texto(old.observacion),old.observacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_text)
                     VALUES ('cvp','formulariosimportados','atributo','D',old.ano||'|'||old.mes||'|'||old.informante||'|'||old.producto||'|'||old.observacion||'|'||old.atributo,old.ano,old.mes,old.informante,old.producto,old.observacion,old.atributo,'D:'||comun.a_texto(old.atributo),old.atributo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,pk_number_2,pk_number_3,pk_text_4,pk_number_5,pk_text_6,change_value,old_text)
                     VALUES ('cvp','formulariosimportados','valor','D',old.ano||'|'||old.mes||'|'||old.informante||'|'||old.producto||'|'||old.observacion||'|'||old.atributo,old.ano,old.mes,old.informante,old.producto,old.observacion,old.atributo,'D:'||comun.a_texto(old.valor),old.valor);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;
