-- disparadores de las tablas sin definición (tomados de producción)

CREATE OR REPLACE FUNCTION cvp.hisc_numeros_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,new_number)
                     VALUES ('cvp','numeros','numero','I',new.numero,new.numero,'I:'||comun.a_texto(new.numero),new.numero);
      END IF;
      IF v_operacion='U' THEN
            
            IF new.numero IS DISTINCT FROM old.numero THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number,new_number)
                     VALUES ('cvp','numeros','numero','U',new.numero,new.numero,comun.A_TEXTO(old.numero)||'->'||comun.a_texto(new.numero),old.numero,new.numero);
            END IF;
      END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_number_1,change_value,old_number)
                     VALUES ('cvp','numeros','numero','D',old.numero,old.numero,'D:'||comun.a_texto(old.numero),old.numero);
      END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.numeros FOR EACH ROW EXECUTE FUNCTION cvp.hisc_numeros_trg();

CREATE OR REPLACE FUNCTION cvp.hisc_pb_externos_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
      DECLARE
        v_operacion text:=substr(TG_OP,1,1);
      BEGIN
        
      IF v_operacion='I' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2, change_value,new_text)
                     VALUES ('cvp','pb_externos','producto','I',new.producto||'|'||new.periodo,new.producto, new.periodo, 'I:'||comun.a_texto(new.producto),new.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2, change_value,new_text)
                     VALUES ('cvp','pb_externos','periodo','I',new.producto||'|'||new.periodo,new.producto, new.periodo, 'I:'||comun.a_texto(new.periodo),new.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1,pk_text_2, change_value,new_number)
                     VALUES ('cvp','pb_externos','indice','I',new.producto||'|'||new.periodo,new.producto, new.periodo, 'I:'||comun.a_texto(new.indice),new.indice);     
               

                
	  END IF;
      IF v_operacion='U' THEN
            
            IF new.producto IS DISTINCT FROM old.producto THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1, pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','pb_externos','producto','U',new.producto||'|'||new.periodo, new.producto, new.periodo, comun.A_TEXTO(old.producto)||'->'||comun.a_texto(new.producto),old.producto,new.producto);
            END IF;    
            IF new.periodo IS DISTINCT FROM old.periodo THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1, pk_text_2,change_value,old_text,new_text)
                     VALUES ('cvp','pb_externos','periodo','U',new.producto||'|'||new.periodo, new.producto, new.periodo, comun.A_TEXTO(old.periodo)||'->'||comun.a_texto(new.periodo),old.periodo,new.periodo);
            END IF;
            IF new.indice IS DISTINCT FROM old.indice THEN
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1, pk_text_2,change_value,old_text,new_number)
                     VALUES ('cvp','pb_externos','indice','U',new.producto||'|'||new.periodo, new.producto, new.periodo, comun.A_TEXTO(old.indice)||'->'||comun.a_texto(new.indice),old.indice,new.indice);
            END IF;
	  END IF;
      IF v_operacion='D' THEN
        
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1, pk_text_2, change_value,old_text)
                     VALUES ('cvp','pb_externos','producto','D',old.producto||'|'||old.periodo,old.producto, old.periodo, 'D:'||comun.a_texto(old.producto),old.producto);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1, pk_text_2, change_value,old_text)
                     VALUES ('cvp','pb_externos','periodo','D',old.producto||'|'||old.periodo,old.producto, old.periodo, 'D:'||comun.a_texto(old.periodo),old.periodo);
                INSERT INTO his.his_campos_cvp (esquema,tabla,campo,operacion,concated_pk,pk_text_1, pk_text_2, change_value,old_number)
                     VALUES ('cvp','pb_externos','indice','D',old.producto||'|'||old.periodo,old.producto, old.periodo, 'D:'||comun.a_texto(old.indice),old.indice);     
            
		END IF;
      
        IF v_operacion<>'D' THEN
          RETURN new;
        ELSE
          RETURN old;  
        END IF;
      END;
     $function$;

CREATE OR REPLACE TRIGGER hisc_trg BEFORE INSERT OR DELETE OR UPDATE ON cvp.pb_externos FOR EACH ROW EXECUTE FUNCTION cvp.hisc_pb_externos_trg();

CREATE OR REPLACE TRIGGER changes_trg AFTER INSERT OR DELETE OR UPDATE ON ccc.calgru_ccc_b1112_b21 FOR EACH ROW EXECUTE FUNCTION his.changes_trg('periodo, calculo, agrupacion, grupo, agrupacion_b1112, grupo_b1112');

CREATE OR REPLACE TRIGGER changes_trg AFTER INSERT OR DELETE OR UPDATE ON ccc.calhogpargru FOR EACH ROW EXECUTE FUNCTION his.changes_trg('periodo,calculo,hogar,agrupacion,grupo');

CREATE OR REPLACE TRIGGER changes_trg AFTER INSERT OR DELETE OR UPDATE ON ccc.nnyaper FOR EACH ROW EXECUTE FUNCTION his.changes_trg('hogar,perfil');

CREATE OR REPLACE TRIGGER changes_trg AFTER INSERT OR DELETE OR UPDATE ON ccc.nnyas FOR EACH ROW EXECUTE FUNCTION his.changes_trg('nnya');

CREATE OR REPLACE TRIGGER changes_trg AFTER INSERT OR DELETE OR UPDATE ON ccc.tipos_tenencia FOR EACH ROW EXECUTE FUNCTION his.changes_trg('tipo_tenencia');
