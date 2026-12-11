CREATE OR REPLACE FUNCTION cvp.calprod_contar(pperiodo text, pcalculo integer)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
BEGIN  
execute Cal_Mensajes(pPeriodo, pCalculo,'CalProd_Contar','comenzo');  
--CalProd
--inicializa en cero cantidadconprecio
/*
UPDATE CalProd  SET CantidadConPrecio=0
  WHERE periodo=pPeriodo  AND calculo=pCalculo; 
*/
--le asigna valor a cantidadconprecio en los casos que corresponda
UPDATE CalDiv p SET CantidadConPrecio=
      (SELECT count(*)                  
         FROM CalObs c  
         WHERE c.periodo=p.Periodo AND c.calculo=p.Calculo AND c.producto=p.producto AND c.division=p.division
           AND c.promobs is not null
       )
   WHERE p.periodo=pPeriodo AND p.calculo=pCalculo;   

UPDATE CalProd p SET CantidadConPrecio=
      (SELECT sum(CantidadConPrecio)                  
         FROM CalDiv c  
         WHERE c.periodo=pPeriodo  AND c.calculo=pCalculo AND c.producto=p.producto
       )
   WHERE p.periodo=pPeriodo AND p.calculo=pCalculo;   

execute Cal_Mensajes(pPeriodo, pCalculo,'CalProd_Contar','finalizo');  

END;
$function$;
