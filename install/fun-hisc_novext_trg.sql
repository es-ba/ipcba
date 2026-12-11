CREATE OR REPLACE FUNCTION cvp.hisc_novext_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','novext','periodo','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','novext','calculo','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.calculo),new.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','novext','producto','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','novext','promedioext','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.promedioext),new.promedioext);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','novext','relativoimputacionext','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.relativoimputacionext),new.relativoimputacionext);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_number)
                     VALUES ('cvp','novext','indiceext','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.indiceext),new.indiceext);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','novext','modi_usu','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.modi_usu),new.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_datetime)
                     VALUES ('cvp','novext','modi_fec','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.modi_fec),new.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,new_text)
                     VALUES ('cvp','novext','modi_ope','I',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,'I:'||comun.a_texto(new.modi_ope),new.modi_ope);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','novext','periodo','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;    
            IF new.calculo IS DISTINCT FROM old.calculo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','novext','calculo','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.calculo)||'->'||comun.a_texto(new.calculo),old.calculo,new.calculo);
            END IF;    
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','novext','producto','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.promedioext IS DISTINCT FROM old.promedioext THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','novext','promedioext','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.promedioext)||'->'||comun.a_texto(new.promedioext),old.promedioext,new.promedioext);
            END IF;    
            IF new.relativoimputacionext IS DISTINCT FROM old.relativoimputacionext THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','novext','relativoimputacionext','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.relativoimputacionext)||'->'||comun.a_texto(new.relativoimputacionext),old.relativoimputacionext,new.relativoimputacionext);
            END IF;    
            IF new.indiceext IS DISTINCT FROM old.indiceext THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number,new_number)
                     VALUES ('cvp','novext','indiceext','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.indiceext)||'->'||comun.a_texto(new.indiceext),old.indiceext,new.indiceext);
            END IF;    
            IF new.modi_usu IS DISTINCT FROM old.modi_usu THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','novext','modi_usu','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.modi_usu)||'->'||comun.a_texto(new.modi_usu),old.modi_usu,new.modi_usu);
            END IF;    
            IF new.modi_fec IS DISTINCT FROM old.modi_fec THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime,new_datetime)
                     VALUES ('cvp','novext','modi_fec','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.modi_fec)||'->'||comun.a_texto(new.modi_fec),old.modi_fec,new.modi_fec);
            END IF;    
            IF new.modi_ope IS DISTINCT FROM old.modi_ope THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text,new_text)
                     VALUES ('cvp','novext','modi_ope','U',new.periodo||'|'||new.calculo||'|'||new.producto,new.periodo,new.calculo,new.producto,comun.A_TEXTO(old.modi_ope)||'->'||comun.a_texto(new.modi_ope),old.modi_ope,new.modi_ope);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','novext','periodo','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','novext','calculo','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.calculo),old.calculo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','novext','producto','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','novext','promedioext','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.promedioext),old.promedioext);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','novext','relativoimputacionext','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.relativoimputacionext),old.relativoimputacionext);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_number)
                     VALUES ('cvp','novext','indiceext','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.indiceext),old.indiceext);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','novext','modi_usu','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.modi_usu),old.modi_usu);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_datetime)
                     VALUES ('cvp','novext','modi_fec','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.modi_fec),old.modi_fec);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_number_2,pk_text_3,change_value,old_text)
                     VALUES ('cvp','novext','modi_ope','D',old.periodo||'|'||old.calculo||'|'||old.producto,old.periodo,old.calculo,old.producto,'D:'||comun.a_texto(old.modi_ope),old.modi_ope);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;
