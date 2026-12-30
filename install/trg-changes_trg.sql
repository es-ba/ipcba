-- tablas que registran sus cambios en his.changes (pg-triggers)
select ccc.enance_table('ccc.agrupaciones_ccc', 'agrupacion');
select ccc.enance_table('ccc.cuadros_ccc', 'cuadro');
select ccc.enance_table('ccc.cuadros_funciones_ccc', 'agrupacion, funcion');
select ccc.enance_table('ccc.empalme_ccc_b1112', 'agrupacion_b1112, grupo_b1112, agrupacion_b21, grupo_b21');
select ccc.enance_table('ccc.gruemp', 'agrupacion_b1112, grupo_b1112, agrupacion_b21, grupo_b21, agrupacion, grupo');
select ccc.enance_table('ccc.grupos_ccc', 'agrupacion, grupo');
select ccc.enance_table('ccc.hogares_ccc', 'hogar');
select ccc.enance_table('ccc.hogper', 'hogar,perfil');
select ccc.enance_table('ccc.indicadores', 'indicador');
select ccc.enance_table('ccc.novservdom', 'periodo,producto');
select ccc.enance_table('ccc.parametros_ccc', 'parametro');
select ccc.enance_table('ccc.parametros_propiedades', 'nombreparametro');
select ccc.enance_table('ccc.perfiles', 'perfil');
select ccc.enance_table('ccc.perfiles_edad', 'perfil_edad');
select ccc.enance_table('ccc.prodperagr', 'producto,perfil,agrupacion');
select ccc.enance_table('ccc.productos_ccc', 'producto');
select ccc.enance_table('cvp.calculos', 'periodo,calculo');
select ccc.enance_table('ipcba.usuarios', 'usu_usu');
select ccc.enance_table('ccc.hogpargru','hogar,parametro,agrupacion,grupo');

set search_path = cvp, public;
