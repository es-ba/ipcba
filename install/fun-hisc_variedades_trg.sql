CREATE OR REPLACE FUNCTION cvp.hisc_variedades_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
                     VALUES ('cvp','variedades','producto','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_number)
                     VALUES ('cvp','variedades','especificacion','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.especificacion),new.especificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_number)
                     VALUES ('cvp','variedades','variedad','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.variedad),new.variedad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
                     VALUES ('cvp','variedades','nombrevariedad','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.nombrevariedad),new.nombrevariedad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_number)
                     VALUES ('cvp','variedades','tamanno','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.tamanno),new.tamanno);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
                     VALUES ('cvp','variedades','unidad','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.unidad),new.unidad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
                     VALUES ('cvp','variedades','codigovariedad','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.codigovariedad),new.codigovariedad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
                     VALUES ('cvp','variedades','modi_usu','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_datetime)
                     VALUES ('cvp','variedades','modi_fec','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,new_text)
                     VALUES ('cvp','variedades','modi_ope','I',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','variedades','producto','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.especificacion IS DISTINCT FROM old.especificacion THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number,new_number)
                     VALUES ('cvp','variedades','especificacion','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.especificacion)||'->'||comun.a_texto(new.especificacion),old.especificacion,new.especificacion);
            END IF;    
            IF new.variedad IS DISTINCT FROM old.variedad THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number,new_number)
                     VALUES ('cvp','variedades','variedad','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.variedad)||'->'||comun.a_texto(new.variedad),old.variedad,new.variedad);
            END IF;    
            IF new.nombrevariedad IS DISTINCT FROM old.nombrevariedad THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','variedades','nombrevariedad','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.nombrevariedad)||'->'||comun.a_texto(new.nombrevariedad),old.nombrevariedad,new.nombrevariedad);
            END IF;    
            IF new.tamanno IS DISTINCT FROM old.tamanno THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number,new_number)
                     VALUES ('cvp','variedades','tamanno','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.tamanno)||'->'||comun.a_texto(new.tamanno),old.tamanno,new.tamanno);
            END IF;    
            IF new.unidad IS DISTINCT FROM old.unidad THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','variedades','unidad','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.unidad)||'->'||comun.a_texto(new.unidad),old.unidad,new.unidad);
            END IF;    
            IF new.codigovariedad IS DISTINCT FROM old.codigovariedad THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','variedades','codigovariedad','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.codigovariedad)||'->'||comun.a_texto(new.codigovariedad),old.codigovariedad,new.codigovariedad);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','variedades','modi_usu','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','variedades','modi_fec','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text,new_text)
                     VALUES ('cvp','variedades','modi_ope','U',new.producto||'|'||new.especificacion||'|'||new.variedad,new.producto,new.especificacion,new.variedad,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','variedades','producto','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number)
                     VALUES ('cvp','variedades','especificacion','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.especificacion),old.especificacion);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number)
                     VALUES ('cvp','variedades','variedad','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.variedad),old.variedad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','variedades','nombrevariedad','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.nombrevariedad),old.nombrevariedad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_number)
                     VALUES ('cvp','variedades','tamanno','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.tamanno),old.tamanno);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','variedades','unidad','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.unidad),old.unidad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','variedades','codigovariedad','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.codigovariedad),old.codigovariedad);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','variedades','modi_usu','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_datetime)
                     VALUES ('cvp','variedades','modi_fec','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_number_3,change_value,old_text)
                     VALUES ('cvp','variedades','modi_ope','D',old.producto||'|'||old.especificacion||'|'||old.variedad,old.producto,old.especificacion,old.variedad,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;
