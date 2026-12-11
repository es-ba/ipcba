CREATE OR REPLACE FUNCTION cvp.hisc_prodtipoinf_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','prodtipoinf','producto','I',new.producto||'|'||new.tipoinformante,new.producto,new.tipoinformante,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_text)
                     VALUES ('cvp','prodtipoinf','tipoinformante','I',new.producto||'|'||new.tipoinformante,new.producto,new.tipoinformante,'I:'||comun.a_texto(new.tipoinformante),new.tipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,new_number)
                     VALUES ('cvp','prodtipoinf','ponderadorti','I',new.producto||'|'||new.tipoinformante,new.producto,new.tipoinformante,'I:'||comun.a_texto(new.ponderadorti),new.ponderadorti);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodtipoinf','producto','U',new.producto||'|'||new.tipoinformante,new.producto,new.tipoinformante,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.tipoinformante IS DISTINCT FROM old.tipoinformante THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','prodtipoinf','tipoinformante','U',new.producto||'|'||new.tipoinformante,new.producto,new.tipoinformante,comun.A_TEXTO(old.tipoinformante)||'->'||comun.a_texto(new.tipoinformante),old.tipoinformante,new.tipoinformante);
            END IF;    
            IF new.ponderadorti IS DISTINCT FROM old.ponderadorti THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_number,new_number)
                     VALUES ('cvp','prodtipoinf','ponderadorti','U',new.producto||'|'||new.tipoinformante,new.producto,new.tipoinformante,comun.A_TEXTO(old.ponderadorti)||'->'||comun.a_texto(new.ponderadorti),old.ponderadorti,new.ponderadorti);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','prodtipoinf','producto','D',old.producto||'|'||old.tipoinformante,old.producto,old.tipoinformante,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_text)
                     VALUES ('cvp','prodtipoinf','tipoinformante','D',old.producto||'|'||old.tipoinformante,old.producto,old.tipoinformante,'D:'||comun.a_texto(old.tipoinformante),old.tipoinformante);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2,change_value,old_number)
                     VALUES ('cvp','prodtipoinf','ponderadorti','D',old.producto||'|'||old.tipoinformante,old.producto,old.tipoinformante,'D:'||comun.a_texto(old.ponderadorti),old.ponderadorti);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;
