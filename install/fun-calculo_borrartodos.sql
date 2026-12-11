CREATE OR REPLACE FUNCTION cvp.calculo_borrartodos(pperiodohasta text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE    
  vRec record;
BEGIN
set search_path = cvp, comun, public;  
--EXECUTE Cal_Mensajes(pperiodoHasta, null, 'calculo_borrarTodos', pTipo:='comenzo');
FOR vRec IN 
  SELECT periodo, calculo 
    FROM calculos join parametros on unicoregistro
    WHERE periodo between pb_desde and pperiodoHasta
    ORDER BY periodo desc, calculo desc
LOOP
  execute Calculo_Borrar(vRec.Periodo, vRec.Calculo);
  DELETE FROM CalHogGru         WHERE periodo=vRec.Periodo AND calculo=vRec.Calculo;
  DELETE FROM CalHogSubtotales  WHERE periodo=vRec.Periodo AND calculo=vRec.Calculo;
  DELETE FROM CalProdResp       WHERE periodo=vRec.Periodo AND calculo=vRec.Calculo;
END LOOP;
--EXECUTE Cal_Mensajes(pperiodoHasta, null, 'calculo_borrarTodos', pTipo:='finalizo');   
END;
$function$;
