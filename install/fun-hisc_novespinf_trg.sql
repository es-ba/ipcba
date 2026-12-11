CREATE OR REPLACE FUNCTION cvp.hisc_novespinf_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novespinf','periodo','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_number)
                     VALUES ('cvp','novespinf','calculo','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,'I:'||comun.a_texto(new.calculo),new.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novespinf','producto','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_number)
                     VALUES ('cvp','novespinf','especificacion','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,'I:'||comun.a_texto(new.especificacion),new.especificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_number)
                     VALUES ('cvp','novespinf','informante','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,'I:'||comun.a_texto(new.informante),new.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novespinf','estado','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,'I:'||comun.a_texto(new.estado),new.estado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novespinf','modi_usu','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_datetime)
                     VALUES ('cvp','novespinf','modi_fec','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,new_text)
                     VALUES ('cvp','novespinf','modi_ope','I',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novespinf','periodo','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.calculo IS DISTINCT FROM old.calculo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                     VALUES ('cvp','novespinf','calculo','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,comun.A_TEXTO(old.calculo)||'->'||comun.a_texto(new.calculo),old.calculo,new.calculo);
            END IF;    
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novespinf','producto','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.especificacion IS DISTINCT FROM old.especificacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                     VALUES ('cvp','novespinf','especificacion','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,comun.A_TEXTO(old.especificacion)||'->'||comun.a_texto(new.especificacion),old.especificacion,new.especificacion);
            END IF;    
            IF new.informante IS DISTINCT FROM old.informante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number,new_number)
                     VALUES ('cvp','novespinf','informante','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,comun.A_TEXTO(old.informante)||'->'||comun.a_texto(new.informante),old.informante,new.informante);
            END IF;    
            IF new.estado IS DISTINCT FROM old.estado THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novespinf','estado','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,comun.A_TEXTO(old.estado)||'->'||comun.a_texto(new.estado),old.estado,new.estado);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novespinf','modi_usu','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','novespinf','modi_fec','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text,new_text)
                     VALUES ('cvp','novespinf','modi_ope','U',new.periodo||'|'||new.calculo||'|'||new.producto||'|'||new.especificacion||'|'||new.informante,new.periodo,new.calculo,new.producto,new.especificacion,new.informante,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novespinf','periodo','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.especificacion||'|'||old.informante,old.periodo,old.calculo,old.producto,old.especificacion,old.informante,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number)
                     VALUES ('cvp','novespinf','calculo','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.especificacion||'|'||old.informante,old.periodo,old.calculo,old.producto,old.especificacion,old.informante,'D:'||comun.a_texto(old.calculo),old.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novespinf','producto','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.especificacion||'|'||old.informante,old.periodo,old.calculo,old.producto,old.especificacion,old.informante,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number)
                     VALUES ('cvp','novespinf','especificacion','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.especificacion||'|'||old.informante,old.periodo,old.calculo,old.producto,old.especificacion,old.informante,'D:'||comun.a_texto(old.especificacion),old.especificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_number)
                     VALUES ('cvp','novespinf','informante','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.especificacion||'|'||old.informante,old.periodo,old.calculo,old.producto,old.especificacion,old.informante,'D:'||comun.a_texto(old.informante),old.informante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novespinf','estado','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.especificacion||'|'||old.informante,old.periodo,old.calculo,old.producto,old.especificacion,old.informante,'D:'||comun.a_texto(old.estado),old.estado);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novespinf','modi_usu','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.especificacion||'|'||old.informante,old.periodo,old.calculo,old.producto,old.especificacion,old.informante,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_datetime)
                     VALUES ('cvp','novespinf','modi_fec','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.especificacion||'|'||old.informante,old.periodo,old.calculo,old.producto,old.especificacion,old.informante,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,pk_number_4,pk_number_5,change_value,old_text)
                     VALUES ('cvp','novespinf','modi_ope','D',old.periodo||'|'||old.calculo||'|'||old.producto||'|'||old.especificacion||'|'||old.informante,old.periodo,old.calculo,old.producto,old.especificacion,old.informante,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;
