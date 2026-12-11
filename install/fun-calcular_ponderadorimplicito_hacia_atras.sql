CREATE OR REPLACE FUNCTION cvp.calcular_ponderadorimplicito_hacia_atras(pcalculo integer, pagrupacion text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE  
 --vValorProd double precision;
 --vImpProd character varying(10);
 --vcalgru record;
 vNivel record;
 vPeriodo record;
 vAgrupacion text;
 vencadenadong double precision;
 vPer character varying(11);
BEGIN  

EXECUTE Cal_Mensajes('a2010m01', pCalculo, 'Calcular_ponderadorimplicito_hacia_atras', pTipo:='comenzo'); 
IF pAgrupacion IS NULL THEN  --agrupacion principal
    SELECT AgrupacionPrincipal INTO vAgrupacion
        FROM Calculos_def
        WHERE calculo=pCalculo;
ELSE
    vAgrupacion:=pAgrupacion;
END IF;

FOR vPeriodo IN
  SELECT periodo FROM periodos ORDER BY periodo
LOOP
	-- PRODUCTOS
	UPDATE CalGru cg SET ponderadorImplicito = cp.Indice * cg.ponderador
	  FROM CalProd cp
	  WHERE cg.periodo=vPeriodo.periodo AND cg.calculo=pCalculo AND cg.agrupacion=vAgrupacion AND cg.esproducto='S'
	    AND cg.periodo=cp.periodo AND cg.calculo=cp.calculo AND cg.grupo=cp.producto;
	FOR vNivel IN
	  SELECT cg.nivel, cg.agrupacion
	    FROM CalGru cg INNER JOIN Calculos c ON cg.periodo=c.periodo AND cg.calculo=c.calculo
	    WHERE cg.periodo=vPeriodo.periodo AND cg.calculo=pCalculo AND cg.agrupacion=vAgrupacion -- AND cg.esproducto='N'
	    GROUP BY cg.nivel, cg.agrupacion
	    ORDER BY cg.nivel DESC
	LOOP
	  -- GRUPOS
	  UPDATE CalGru cg SET ponderadorImplicito = encadenado
	    FROM (SELECT ch.GrupoPadre, sum(ch.Indice*ch.ponderador) AS encadenado
		    FROM CalGru ch
		    WHERE ch.periodo=vPeriodo.periodo AND ch.calculo=pCalculo  
		    GROUP BY ch.GrupoPadre) ch
	    WHERE cg.periodo=vPeriodo.periodo AND cg.calculo=pCalculo AND cg.agrupacion=vNivel.agrupacion AND cg.esproducto='N' 
	      AND cg.nivel=vNivel.nivel AND cg.grupo=ch.grupoPadre;
	END LOOP;

	SELECT sum(ng.Indice*ng.ponderador) INTO vencadenadong
	  FROM CalGru ng
	  WHERE ng.periodo=vPeriodo.periodo AND ng.calculo=pCalculo and ng.agrupacion = vagrupacion and ng.nivel = 1  
	  GROUP BY ng.GrupoPadre;

	UPDATE CalGru cg SET ponderadorimplicito = ponderadorimplicito/vencadenadong
	  WHERE cg.periodo=vPeriodo.periodo AND cg.calculo=pCalculo and cg.agrupacion = vagrupacion;
    vPer=vPeriodo.periodo;      
END LOOP;
EXECUTE Cal_Mensajes(vPer, pCalculo, 'Calcular_ponderadorimplicito_hacia_atras', pTipo:='finalizo');
END;
$function$;
