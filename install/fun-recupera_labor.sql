CREATE OR REPLACE FUNCTION cvp.recupera_labor(ppersona text, plabor text)
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
  vlabor cvp.personal.labor%type;
BEGIN
  EXECUTE 'SELECT labor'
       || ' FROM  cvp.personal' 
       || ' WHERE persona='''  ||ppersona ||''' AND (labor = ''' || plabor || ''' OR super_labor = ''S'' OR (''' ||plabor|| '''in (''S'',''E'',''R'') AND super_labor = ''P'')) AND activo=''S'''
  INTO vlabor;
  RETURN vlabor;
END;
$function$;
