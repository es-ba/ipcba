CREATE OR REPLACE FUNCTION cvp.periodobase_recalculo()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
declare
  vEmpezo     time;  
  vTermino    time;  
  vdummy      text;
  vdummy1     text;  
  vdummy2     text;

begin
  vEmpezo:=clock_timestamp(); 
  set search_path = cvp, comun, public;
 --reseteo de valores originales de canporunidcons desde tabla auxiliar
  UPDATE Productos p
    SET cantporunidcons= i.cantporunidcons
    FROM infoExtProd i
    WHERE i.producto=p.producto ;    
  
  --10b Correr los cálculos en orden del -3 al -2 (de agosto a abril y de vuelta a agosto de 2011). 
  SELECT Calculo_32_a2011m08() into vdummy;
  
  --10g Calcular la cantidad para SigueExterno='N'. Cantidad=InfoExtValor.Valor agosto2011/Promedio de agosto2011
   ALTER TABLE productos DISABLE TRIGGER hisc_trg;
   UPDATE Productos p
     SET cantporunidcons=c.promedioext/cp.promprod 
     FROM InfoExtValor c
       JOIN CalProd cp ON c.producto=cp.producto AND cp.calculo=-2 AND cp.periodo=c.periodo
       JOIN InfoExtProd i ON i.producto=c.producto
     WHERE p.producto=cp.producto AND c.calculo=0 AND c.periodo='a2011m08'  and i.sigueexterno='N'; 
	 
   UPDATE Productos p
     SET cantporunidcons=1 
     FROM InfoExtProd i 
     WHERE i.producto=p.producto AND i.sigueexterno='S'; 	 
   ALTER TABLE productos ENABLE TRIGGER hisc_trg; 
  --10h inserción en NovProd PromedioExterno = Valor / cantidad de enero 2010 a agosto 2011

  DELETE FROM NovProd np WHERE EXISTS (SELECT 1
    FROM InfoExtValor a
      JOIN Productos p ON a.producto=p.producto
      JOIN InfoExtprod b ON b.producto= p.producto 
    WHERE a.calculo=0 AND a.periodo BETWEEN 'a2010m01' AND 'a2011m08'
	  AND a.periodo=np.periodo AND a.calculo=np.calculo AND a.producto=np.producto);
  
  INSERT INTO NovProd ( periodo, calculo, producto, promedioext)
    SELECT a.periodo, a.calculo, a.producto, a.promedioext/p.cantporunidcons
    FROM InfoExtValor a
      JOIN Productos p ON a.producto=p.producto
      JOIN InfoExtprod b ON b.producto= p.producto 
    WHERE a.calculo=0 AND a.periodo BETWEEN 'a2010m01' AND 'a2011m08' ;  
 
  --10a  Recalculo -1 0
  SELECT periodoBase() into vdummy1;
  
  --10c Para los productos de indumentaria borrar CalObs de agosto de 2011, cálculo 0, hacia atrás (incluido agosto de 2011)
  DELETE FROM Calobs a 
    WHERE a.calculo=0 AND a.periodo BETWEEN 'a2011m04' AND 'a2011m08'
      AND EXISTS (SELECT b.producto FROM cvp.InfoExtProd b WHERE b.producto= a.producto AND sigueexterno='N');

  --10d Copiar CalObs del cálculo -2 al cálculo 0 para los productos SigueExterno='N'
  INSERT INTO Calobs     ( periodo, calculo, producto, informante, observacion, division, 
                           promobs, impobs, antiguedadconprecio, antiguedadsinprecio, antiguedadexcluido, 
                           antiguedadincluido, sindatosestacional)
    SELECT                 periodo, 0, d.producto, informante, observacion, division, 
                           promobs, impobs, antiguedadconprecio, antiguedadsinprecio, antiguedadexcluido, 
                           antiguedadincluido, sindatosestacional
      FROM  Calobs d, InfoExtProd i
      WHERE d.producto=i.producto AND i.sigueexterno='N' AND d.calculo= -2;  
     
  --CalcularUnPeriodo de septiembre de 2011 en adelante 

  DELETE FROM NovProd np WHERE EXISTS (SELECT 1
	  FROM NovProd n  JOIN InfoExtProd i ON i.producto=n.producto
      WHERE n.periodo='a2011m09' AND n.calculo=0 AND i.sigueExterno='S'
	    AND n.periodo=np.periodo AND n.calculo=np.calculo AND n.producto=np.producto);
  
  INSERT INTO NovProd ( periodo, calculo, producto, promedioext)
    SELECT 'a2011m09', n.calculo, n.producto, n.promedioext
	  FROM NovProd n  JOIN InfoExtProd i ON i.producto=n.producto
      WHERE n.periodo='a2011m08' AND n.calculo=0 AND i.sigueExterno='S';	
  
  --Insertar en calculos porque periodobase lo borra  
  INSERT INTO cvp.calculos(periodo   , calculo, esperiodobase, periodoanterior, calculoanterior, abierto, agrupacionprincipal, valido)
    VALUES                ('a2011m09',    0   ,       'N'    ,     'a2011m08' ,        0       ,    'S' ,         'A'        , 'N'   );
				 
  SELECT CalcularUnPeriodo('a2011m09',0) into vdummy2;  
  
  vTermino:=clock_timestamp();  
  Raise Notice '%', 'PERIODO BASE RECALCULO: EMPEZO '||cast(vEmpezo as text)||' TERMINO '||cast(vTermino as text)||' DEMORO '||(vTermino - vEmpezo);  

  
end;
$function$;
