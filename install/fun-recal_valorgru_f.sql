CREATE OR REPLACE FUNCTION cvp.recal_valorgru_f()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE  
 vEmpezo  time:=clock_timestamp();
 vTermino time;
 vProducto record;
 vPondEnglobador  double precision;
 
BEGIN  
perform VoyPor('ReCal_ValorGru_f');
--Item f para Productos Indumentaria y equipamiento
FOR vProducto IN
  SELECT v.periodo, v.calculo, v.promedioext, p.producto, p.ponderacion, v.producto AS productoglobal
    FROM cvp.infoextvalor v 
    JOIN cvp.infoextprod p on (CASE WHEN p.producto BETWEEN 'P211101' AND 'P242001' then v.producto='P210000' 
                                    WHEN p.producto BETWEEN 'P310101' AND 'P320203' then v.producto='P220000' 
                                    WHEN p.producto BETWEEN 'P411101' AND 'P481202' then v.producto='P400000' END)
    WHERE v.periodo BETWEEN 'a2010m01' and 'a2011m08' AND v.calculo=0                                   
    ORDER BY v.periodo,v.calculo,p.producto
LOOP  
  SELECT SUM(p.ponderacion) INTO vpondenglobador 
    FROM cvp.infoextvalor v 
    JOIN cvp.infoextprod p on (CASE WHEN p.producto BETWEEN 'P211101' AND 'P242001' then v.producto='P210000' 
                                    WHEN p.producto BETWEEN 'P310101' AND 'P320203' then v.producto='P220000' 
                                    WHEN p.producto BETWEEN 'P411101' AND 'P481202' then v.producto='P400000' END)
    WHERE v.periodo=vProducto.periodo AND v.calculo=vProducto.calculo  AND v.producto=vProducto.productoglobal; 
	
  INSERT INTO infoextvalor ( periodo, calculo, producto, promedioext)
	VALUES                 ( vProducto.periodo, vProducto.calculo, vProducto.producto, vProducto.promedioext*vProducto.ponderacion/vpondenglobador);
	
--raise notice '%','ReCal_ValorGru_f: Periodo '||vproducto.periodo||' Producto '||vproducto.producto||' valor '|| vproducto.promedioext*vproducto.ponderacion/vpondenglobador;		
END LOOP;
  
 vTermino:=clock_timestamp();
 
 raise notice '%','ReCal_ValorGru_f: Empezo '||cast(vEmpezo as text)||' termino '||cast(vTermino as text)||' demoro '||(vTermino - vEmpezo);

END;
$function$;
