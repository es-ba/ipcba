-- tablas que usan las funciones y vistas y no tienen definición en la aplicación (tomadas de producción)
create schema if not exists precios_app;
ALTER SCHEMA precios_app OWNER TO cvpowner;
GRANT USAGE ON SCHEMA precios_app TO cvp_administrador;

CREATE TABLE ccc.calgru_ccc_b1112_b21 (
    periodo character varying(11) NOT NULL,
    calculo integer NOT NULL,
    agrupacion character varying(9) NOT NULL,
    grupo text NOT NULL,
    agrupacion_b1112 character varying(9) NOT NULL,
    grupo_b1112 text NOT NULL,
    indice double precision,
    indiceredondeado double precision
);

ALTER TABLE ccc.calgru_ccc_b1112_b21 OWNER TO cvpowner;

CREATE TABLE cvp.calculos_b1112 (
    periodo character varying(11) NOT NULL,
    calculo integer NOT NULL,
    esperiodobase character varying(1),
    periodoanterior character varying(11),
    fechacalculo timestamp without time zone,
    calculoanterior integer,
    abierto character varying(1),
    modi_usu character varying(30),
    modi_fec timestamp without time zone,
    modi_ope character varying(1),
    agrupacionprincipal character varying(10),
    valido character varying(1),
    pb_calculobase integer,
    motivocopia text,
    fechageneracionexternos timestamp without time zone,
    estimacion integer,
    transmitir_canastas character varying(1),
    fechatransmitircanastas timestamp without time zone,
    denominadordefinitivosegimp boolean,
    descartedefinitivosegimp boolean,
    hasta_panel integer,
    calculoprincipal_b21 integer
);

ALTER TABLE cvp.calculos_b1112 OWNER TO cvpowner;

CREATE TABLE ccc.calhogpargru (
    periodo text NOT NULL,
    calculo integer NOT NULL,
    hogar text NOT NULL,
    agrupacion text NOT NULL,
    grupo text NOT NULL,
    cantidad integer,
    coefhoggru double precision,
    monto_may_18 double precision,
    valorhoggru double precision,
    variacion double precision
);

ALTER TABLE ccc.calhogpargru OWNER TO cvpowner;

CREATE TABLE ccc.nnyaper (
    nnya text NOT NULL,
    perfil integer NOT NULL,
    perfil_equivalente integer,
    cantidad integer,
    nombrennyaper text,
    orden integer
);

ALTER TABLE ccc.nnyaper OWNER TO cvpowner;

CREATE TABLE ccc.nnyas (
    nnya text NOT NULL,
    nombrennya text,
    tipo_tenencia text,
    CONSTRAINT "texto invalido en nombrennya de tabla nnya" CHECK (comun.cadena_valida(nombrennya, 'castellano'::text))
);

ALTER TABLE ccc.nnyas OWNER TO cvpowner;

CREATE TABLE ccc.tipos_tenencia (
    tipo_tenencia text NOT NULL,
    descripcion text,
    CONSTRAINT "texto invalido en descripcion de tabla tipos_tenencia" CHECK (comun.cadena_valida(descripcion, 'castellano'::text))
);

ALTER TABLE ccc.tipos_tenencia OWNER TO cvpowner;

CREATE TABLE cvp.bitacora (
    cuando timestamp without time zone DEFAULT now(),
    que text
);

ALTER TABLE cvp.bitacora OWNER TO cvpowner;

CREATE TABLE cvp.cal_mensajes (
    periodo character varying(11) NOT NULL,
    calculo integer NOT NULL,
    corrida timestamp without time zone DEFAULT now() NOT NULL,
    paso character varying(200) NOT NULL,
    renglon integer NOT NULL,
    tipo character varying(10) DEFAULT 'log'::character varying NOT NULL,
    mensaje text,
    producto character varying(8),
    division character varying(1000),
    informante integer,
    observacion integer,
    formulario integer,
    grupo character varying(9),
    agrupacion character varying(9),
    fechahora timestamp without time zone,
    CONSTRAINT "tipo: error o log o comenzo o finalizo" CHECK (((tipo)::text = ANY (ARRAY[('error'::character varying)::text, ('log'::character varying)::text, ('comenzo'::character varying)::text, ('finalizo'::character varying)::text])))
);

ALTER TABLE cvp.cal_mensajes OWNER TO cvpowner;

CREATE TABLE cvp.calgru_b1112_b21 (
    periodo character varying(11) NOT NULL,
    calculo integer NOT NULL,
    agrupacion character varying(9) NOT NULL,
    grupo character varying(9) NOT NULL,
    indice double precision,
    indiceredondeado double precision
);

ALTER TABLE cvp.calgru_b1112_b21 OWNER TO cvpowner;

CREATE TABLE cvp.empalme_b1112 (
    agrupacion_b1112 character varying(9) NOT NULL,
    grupo_b1112 character varying(9) NOT NULL,
    agrupacion character varying(9) NOT NULL,
    grupo character varying(9) NOT NULL
);

ALTER TABLE cvp.empalme_b1112 OWNER TO cvpowner;

CREATE TABLE cvp.cuadros_funciones (
    funcion character varying(30) NOT NULL,
    usa_parametro1 boolean,
    usa_periodo boolean,
    usa_nivel boolean,
    usa_grupo boolean,
    usa_agrupacion boolean,
    usa_ponercodigos boolean,
    usa_agrupacion2 boolean,
    usa_cuadro boolean,
    usa_hogares boolean,
    usa_cantdecimales boolean,
    usa_desde boolean,
    usa_orden boolean,
    usa_empalmedesde boolean,
    usa_empalmehasta boolean
);

ALTER TABLE cvp.cuadros_funciones OWNER TO cvpowner;

CREATE TABLE cvp.dicprodatr (
    producto character varying(8) NOT NULL,
    atributo integer NOT NULL,
    origen character varying(250) NOT NULL,
    destino character varying(250),
    observaciones character varying(500),
    CONSTRAINT "texto invalido en destino de tabla dicprodatr" CHECK (comun.cadena_valida((destino)::text, 'amplio'::text)),
    CONSTRAINT "texto invalido en observaciones de tabla dicprodatr" CHECK (comun.cadena_valida((observaciones)::text, 'amplio'::text))
);

ALTER TABLE cvp.dicprodatr OWNER TO cvpowner;

CREATE TABLE cvp.infoextprod (
    producto character varying(8) NOT NULL,
    ponderacion double precision,
    sigueexterno cvp.sino_dom,
    cantporunidcons double precision
);

ALTER TABLE cvp.infoextprod OWNER TO cvpowner;

CREATE TABLE cvp.infoextvalor (
    periodo character varying(11) NOT NULL,
    calculo integer NOT NULL,
    producto character varying(8) NOT NULL,
    promedioext double precision,
    modi_usu character varying(30),
    modi_fec timestamp without time zone,
    modi_ope character varying(1),
    CONSTRAINT "PromedioExt en InfoExt >0" CHECK ((promedioext > (0)::double precision))
);

ALTER TABLE cvp.infoextvalor OWNER TO cvpowner;

CREATE TABLE cvp.modulos (
    formulario character varying(100) NOT NULL,
    nombre character varying(100) NOT NULL,
    zona character varying(100) NOT NULL,
    tipo smallint,
    CONSTRAINT "texto invalido en formulario de tabla modulos" CHECK (comun.cadena_valida((formulario)::text, 'castellano'::text)),
    CONSTRAINT "texto invalido en nombre de tabla modulos" CHECK (comun.cadena_valida((nombre)::text, 'castellano'::text)),
    CONSTRAINT "texto invalido en zona de tabla modulos" CHECK (comun.cadena_valida((zona)::text, 'castellano'::text))
);

ALTER TABLE cvp.modulos OWNER TO cvpowner;

CREATE TABLE cvp.modulosusuarios (
    formulario character varying(100) NOT NULL,
    nombre character varying(100) NOT NULL,
    username character varying(100) NOT NULL,
    zona character varying(100) NOT NULL
);

ALTER TABLE cvp.modulosusuarios OWNER TO cvpowner;

CREATE TABLE cvp.novobs_base (
    producto character varying(8) NOT NULL,
    informante integer NOT NULL,
    observacion integer NOT NULL,
    hasta_periodo character varying(11) NOT NULL,
    calculo integer NOT NULL
);

ALTER TABLE cvp.novobs_base OWNER TO cvpowner;

CREATE TABLE cvp.numeros (
    numero integer NOT NULL,
    CONSTRAINT numeros_numero_check CHECK ((numero > 0))
);

ALTER TABLE cvp.numeros OWNER TO cvpowner;

CREATE TABLE cvp.pb_calculos_reglas (
    calculo integer NOT NULL,
    tipo_regla character varying(50) NOT NULL,
    num_regla integer NOT NULL,
    desde character varying(11),
    hasta character varying(11),
    valor character varying(50),
    CONSTRAINT "texto invalido en tipo_regla de tabla pb_calculos_reglas" CHECK (comun.cadena_valida((tipo_regla)::text, 'amplio'::text)),
    CONSTRAINT "texto invalido en valor de tabla pb_calculos_reglas" CHECK (comun.cadena_valida((valor)::text, 'amplio'::text))
);

ALTER TABLE cvp.pb_calculos_reglas OWNER TO cvpowner;

CREATE TABLE cvp.pb_externos (
    producto character varying(8) NOT NULL,
    periodo character varying(11) NOT NULL,
    indice double precision
);

ALTER TABLE cvp.pb_externos OWNER TO cvpowner;

CREATE TABLE cvp.prodcantporunidcons (
    producto character varying(8),
    cantporunidcons double precision
);

ALTER TABLE cvp.prodcantporunidcons OWNER TO cvpowner;

CREATE TABLE cvp.relpresemaforo (
    periodo character varying(11) NOT NULL,
    producto character varying(8) NOT NULL,
    observacion integer NOT NULL,
    informante integer NOT NULL,
    visita integer DEFAULT 1 NOT NULL
);

ALTER TABLE cvp.relpresemaforo OWNER TO cvpowner;

CREATE TABLE cvp.selprod (
    producto character varying(8) NOT NULL,
    sel_nro integer NOT NULL,
    descripcion character varying(500),
    rubro character varying(50),
    proveedor character varying(250),
    cantidad character varying(50),
    observaciones character varying(250),
    especificacion character varying(250),
    valordesde double precision,
    valorhasta double precision,
    excluir character varying(250),
    CONSTRAINT "texto invalido en cantidad de tabla selprod" CHECK (comun.cadena_valida((cantidad)::text, 'extendido'::text)),
    CONSTRAINT "texto invalido en descripcion de tabla selprod" CHECK (comun.cadena_valida((descripcion)::text, 'castellano'::text)),
    CONSTRAINT "texto invalido en especificacion de tabla selprod" CHECK (comun.cadena_valida((especificacion)::text, 'amplio'::text)),
    CONSTRAINT "texto invalido en excluir de tabla selprod" CHECK (comun.cadena_valida((excluir)::text, 'amplio'::text)),
    CONSTRAINT "texto invalido en observaciones de tabla selprod" CHECK (comun.cadena_valida((observaciones)::text, 'amplio'::text)),
    CONSTRAINT "texto invalido en proveedor de tabla selprod" CHECK (comun.cadena_valida((proveedor)::text, 'amplio'::text)),
    CONSTRAINT "texto invalido en rubro de tabla selprod" CHECK (comun.cadena_valida((rubro)::text, 'castellano'::text))
);

ALTER TABLE cvp.selprod OWNER TO cvpowner;

CREATE TABLE cvp.selprodatr (
    producto character varying(8) NOT NULL,
    sel_nro integer NOT NULL,
    atributo integer NOT NULL,
    valor character varying(250),
    valorsinsimplificar character varying(250),
    CONSTRAINT "texto invalido en valor de tabla selprodatr" CHECK (comun.cadena_valida((valor)::text, 'amplio'::text)),
    CONSTRAINT "texto invalido en valorsinsimplificar de tabla selprodatr" CHECK (comun.cadena_valida((valorsinsimplificar)::text, 'amplio'::text))
);

ALTER TABLE cvp.selprodatr OWNER TO cvpowner;

CREATE TABLE cvp.transf_info (
    operativo text NOT NULL,
    agrupacion text NOT NULL,
    grupo text NOT NULL
);

ALTER TABLE cvp.transf_info OWNER TO cvpowner;

CREATE TABLE precios_app.agrupaciones (
    agrupacion character varying(9) NOT NULL,
    nombreagrupacion text
);

ALTER TABLE precios_app.agrupaciones OWNER TO cvpowner;

CREATE TABLE precios_app.calculo_grupos (
    periodo character varying(8) NOT NULL,
    agrupacion character varying(9) NOT NULL,
    grupo character varying(9) NOT NULL,
    indiceredondeado numeric NOT NULL
);

ALTER TABLE precios_app.calculo_grupos OWNER TO cvpowner;

CREATE TABLE precios_app.calculo_productos (
    periodo character varying(8) NOT NULL,
    producto character varying(8) NOT NULL,
    preciopromedio numeric NOT NULL
);

ALTER TABLE precios_app.calculo_productos OWNER TO cvpowner;

CREATE TABLE precios_app.grupos (
    agrupacion character varying(9) NOT NULL,
    grupo character varying(9) NOT NULL,
    nombregrupo text,
    nivel integer,
    grupopadre character varying(9)
);

ALTER TABLE precios_app.grupos OWNER TO cvpowner;

CREATE TABLE precios_app.grupos_producto (
    grupo character varying(8) NOT NULL,
    nombregrupo text
);

ALTER TABLE precios_app.grupos_producto OWNER TO cvpowner;

CREATE TABLE precios_app.periodos (
    periodo character varying(8) NOT NULL,
    annio integer NOT NULL,
    mes integer NOT NULL,
    CONSTRAINT "periodo en formato a9999m99" CHECK (((((('a'::text || annio) || 'm'::text) ||
CASE
    WHEN (mes < 10) THEN '0'::text
    ELSE ''::text
END) || mes) = (periodo)::text))
);

ALTER TABLE precios_app.periodos OWNER TO cvpowner;

CREATE TABLE precios_app.productos (
    producto character varying(8) NOT NULL,
    nombreproducto text NOT NULL,
    grupo character varying(8) NOT NULL,
    unidadmedida character varying(50)
);

ALTER TABLE precios_app.productos OWNER TO cvpowner;

ALTER TABLE ONLY ccc.calgru_ccc_b1112_b21
    ADD CONSTRAINT calgru_ccc_b1112_b21_pkey PRIMARY KEY (periodo, calculo, agrupacion, grupo, agrupacion_b1112, grupo_b1112);

ALTER TABLE ONLY ccc.calhogpargru
    ADD CONSTRAINT calhogpargru_pkey PRIMARY KEY (periodo, calculo, hogar, agrupacion, grupo);

ALTER TABLE ONLY ccc.nnyaper
    ADD CONSTRAINT nnyaper_pkey PRIMARY KEY (nnya, perfil);

ALTER TABLE ONLY ccc.nnyaper
    ADD CONSTRAINT nnyaper_uk UNIQUE (nombrennyaper);

ALTER TABLE ONLY ccc.nnyas
    ADD CONSTRAINT nnyas_pkey PRIMARY KEY (nnya);

ALTER TABLE ONLY ccc.tipos_tenencia
    ADD CONSTRAINT tipos_tenencia_pkey PRIMARY KEY (tipo_tenencia);

ALTER TABLE ONLY cvp.cal_mensajes
    ADD CONSTRAINT cal_mensajes_pkey PRIMARY KEY (periodo, calculo, corrida, paso, renglon);

ALTER TABLE ONLY cvp.calculos_b1112
    ADD CONSTRAINT calculos_b1112_pkey PRIMARY KEY (periodo, calculo);

ALTER TABLE ONLY cvp.calgru_b1112_b21
    ADD CONSTRAINT calgru_b1112_b21_pkey PRIMARY KEY (periodo, calculo, agrupacion, grupo);

ALTER TABLE ONLY cvp.cuadros_funciones
    ADD CONSTRAINT cuadros_funciones_pkey PRIMARY KEY (funcion);

ALTER TABLE ONLY cvp.dicprodatr
    ADD CONSTRAINT dicprodatr_pkey PRIMARY KEY (producto, atributo, origen);

ALTER TABLE ONLY cvp.empalme_b1112
    ADD CONSTRAINT empalme_b1112_pkey PRIMARY KEY (agrupacion_b1112, grupo_b1112, agrupacion, grupo);

ALTER TABLE ONLY cvp.infoextvalor
    ADD CONSTRAINT infoext_pkey PRIMARY KEY (periodo, calculo, producto);

ALTER TABLE ONLY cvp.infoextprod
    ADD CONSTRAINT infoextprod_pkey PRIMARY KEY (producto);

ALTER TABLE ONLY cvp.modulos
    ADD CONSTRAINT modulos_pkey PRIMARY KEY (formulario, zona, nombre);

ALTER TABLE ONLY cvp.modulosusuarios
    ADD CONSTRAINT modulosusuarios_pkey PRIMARY KEY (formulario, zona, nombre, username);

ALTER TABLE ONLY cvp.novobs_base
    ADD CONSTRAINT novobs_base_pkey PRIMARY KEY (calculo, producto, informante, observacion);

ALTER TABLE ONLY cvp.numeros
    ADD CONSTRAINT numeros_pkey PRIMARY KEY (numero);

ALTER TABLE ONLY cvp.pb_calculos_reglas
    ADD CONSTRAINT pb_calculos_reglas_pkey PRIMARY KEY (calculo, tipo_regla, num_regla);

ALTER TABLE ONLY cvp.pb_externos
    ADD CONSTRAINT pb_externos_pkey PRIMARY KEY (producto, periodo);

ALTER TABLE ONLY cvp.relpresemaforo
    ADD CONSTRAINT relpresemaforo_pkey PRIMARY KEY (periodo, producto, observacion, informante, visita);

ALTER TABLE ONLY cvp.selprod
    ADD CONSTRAINT selprod_pkey PRIMARY KEY (producto, sel_nro);

ALTER TABLE ONLY cvp.selprodatr
    ADD CONSTRAINT selprodatr_pkey PRIMARY KEY (producto, sel_nro, atributo);

ALTER TABLE ONLY cvp.transf_info
    ADD CONSTRAINT transf_info_pkey PRIMARY KEY (operativo, agrupacion, grupo);

ALTER TABLE ONLY precios_app.agrupaciones
    ADD CONSTRAINT agrupaciones_nombreagrupacion_key UNIQUE (nombreagrupacion);

ALTER TABLE ONLY precios_app.agrupaciones
    ADD CONSTRAINT agrupaciones_pkey PRIMARY KEY (agrupacion);

ALTER TABLE ONLY precios_app.periodos
    ADD CONSTRAINT "annio y mes unicos" UNIQUE (annio, mes);

ALTER TABLE ONLY precios_app.calculo_grupos
    ADD CONSTRAINT calculo_grupos_pkey PRIMARY KEY (periodo, agrupacion, grupo);

ALTER TABLE ONLY precios_app.calculo_productos
    ADD CONSTRAINT calculo_productos_pkey PRIMARY KEY (periodo, producto);

ALTER TABLE ONLY precios_app.grupos
    ADD CONSTRAINT grupos_pkey PRIMARY KEY (agrupacion, grupo);

ALTER TABLE ONLY precios_app.grupos_producto
    ADD CONSTRAINT grupos_producto_nombregrupo_key UNIQUE (nombregrupo);

ALTER TABLE ONLY precios_app.grupos_producto
    ADD CONSTRAINT grupos_producto_pkey PRIMARY KEY (grupo);

ALTER TABLE ONLY precios_app.periodos
    ADD CONSTRAINT periodos_pkey PRIMARY KEY (periodo);

ALTER TABLE ONLY precios_app.productos
    ADD CONSTRAINT productos_nombreproducto_key UNIQUE (nombreproducto);

ALTER TABLE ONLY precios_app.productos
    ADD CONSTRAINT productos_pkey PRIMARY KEY (producto);

ALTER TABLE ONLY ccc.calgru_ccc_b1112_b21
    ADD CONSTRAINT calgru_ccc_b1112_b21_calculo_fkey FOREIGN KEY (calculo) REFERENCES cvp.calculos_def(calculo);

ALTER TABLE ONLY ccc.calgru_ccc_b1112_b21
    ADD CONSTRAINT calgru_ccc_b1112_b21_periodo_fkey FOREIGN KEY (periodo) REFERENCES cvp.periodos(periodo);

ALTER TABLE ONLY ccc.calhogpargru
    ADD CONSTRAINT calhoggru_ccc_calculos_fkey FOREIGN KEY (periodo, calculo) REFERENCES cvp.calculos(periodo, calculo);

ALTER TABLE ONLY ccc.calhogpargru
    ADD CONSTRAINT calhogpargru_grupos_ccc_fkey FOREIGN KEY (agrupacion, grupo) REFERENCES ccc.grupos_ccc(agrupacion, grupo);

ALTER TABLE ONLY ccc.nnyaper
    ADD CONSTRAINT nnyaper_nnya_fkey FOREIGN KEY (nnya) REFERENCES ccc.nnyas(nnya);

ALTER TABLE ONLY ccc.nnyaper
    ADD CONSTRAINT nnyaper_perfiles_equi_fkey FOREIGN KEY (perfil_equivalente) REFERENCES ccc.perfiles(perfil);

ALTER TABLE ONLY ccc.nnyaper
    ADD CONSTRAINT nnyaper_perfiles_fkey FOREIGN KEY (perfil) REFERENCES ccc.perfiles(perfil);

ALTER TABLE ONLY ccc.nnyas
    ADD CONSTRAINT nnyas_tipo_tenencia_fkey FOREIGN KEY (tipo_tenencia) REFERENCES ccc.tipos_tenencia(tipo_tenencia) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.cal_mensajes
    ADD CONSTRAINT cal_mensajes_periodo_fkey FOREIGN KEY (periodo) REFERENCES cvp.periodos(periodo);

ALTER TABLE ONLY cvp.calgru_b1112_b21
    ADD CONSTRAINT calgru_b1112_b21_agrupacion_grupo_fkey FOREIGN KEY (agrupacion, grupo) REFERENCES cvp.grupos(agrupacion, grupo);

ALTER TABLE ONLY cvp.calgru_b1112_b21
    ADD CONSTRAINT calgru_b1112_b21_calculo_fkey FOREIGN KEY (calculo) REFERENCES cvp.calculos_def(calculo);

ALTER TABLE ONLY cvp.dicprodatr
    ADD CONSTRAINT dicprodatr_producto_atributo_fkey FOREIGN KEY (producto, atributo) REFERENCES cvp.prodatr(producto, atributo) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.empalme_b1112
    ADD CONSTRAINT empalme_b1112_agrupacion_b1112_grupo_b1112_fkey FOREIGN KEY (agrupacion_b1112, grupo_b1112) REFERENCES cvp.grupos_b1112(agrupacion, grupo);

ALTER TABLE ONLY cvp.empalme_b1112
    ADD CONSTRAINT empalme_b1112_agrupacion_grupo_fkey FOREIGN KEY (agrupacion, grupo) REFERENCES cvp.grupos(agrupacion, grupo);

ALTER TABLE ONLY cvp.infoextprod
    ADD CONSTRAINT infoextprod_producto_fkey FOREIGN KEY (producto) REFERENCES cvp.productos(producto) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.modulosusuarios
    ADD CONSTRAINT modulosusuarios_formulario_fkey FOREIGN KEY (formulario, zona, nombre) REFERENCES cvp.modulos(formulario, zona, nombre);

ALTER TABLE ONLY cvp.modulosusuarios
    ADD CONSTRAINT modulosusuarios_username_fkey FOREIGN KEY (username) REFERENCES cvp.personal(username);

ALTER TABLE ONLY cvp.novobs_base
    ADD CONSTRAINT novobs_base_periodo_fkey FOREIGN KEY (hasta_periodo) REFERENCES cvp.periodos(periodo);

ALTER TABLE ONLY cvp.novobs_base
    ADD CONSTRAINT novobs_base_producto_fkey FOREIGN KEY (producto) REFERENCES cvp.productos(producto) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.pb_calculos_reglas
    ADD CONSTRAINT pb_calculos_reglas_desde_fkey FOREIGN KEY (desde) REFERENCES cvp.periodos(periodo);

ALTER TABLE ONLY cvp.pb_calculos_reglas
    ADD CONSTRAINT pb_calculos_reglas_hasta_fkey FOREIGN KEY (hasta) REFERENCES cvp.periodos(periodo);

ALTER TABLE ONLY cvp.pb_externos
    ADD CONSTRAINT pb_externos_periodo_fkey FOREIGN KEY (periodo) REFERENCES cvp.periodos(periodo);

ALTER TABLE ONLY cvp.pb_externos
    ADD CONSTRAINT pb_externos_producto_fkey FOREIGN KEY (producto) REFERENCES cvp.productos(producto) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.relpresemaforo
    ADD CONSTRAINT relpresemaforo_observacion_producto_visita_informante_peri_fkey FOREIGN KEY (observacion, producto, visita, informante, periodo) REFERENCES cvp.relpre(observacion, producto, visita, informante, periodo) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.relpresemaforo
    ADD CONSTRAINT relpresemaforo_producto_fkey FOREIGN KEY (producto) REFERENCES cvp.productos(producto) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.selprod
    ADD CONSTRAINT selprod_producto_fkey FOREIGN KEY (producto) REFERENCES cvp.productos(producto) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.selprodatr
    ADD CONSTRAINT selprodatr_producto_atributo_fkey FOREIGN KEY (producto, atributo) REFERENCES cvp.prodatr(producto, atributo) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.selprodatr
    ADD CONSTRAINT selprodatr_producto_sel_nro_fkey FOREIGN KEY (producto, sel_nro) REFERENCES cvp.selprod(producto, sel_nro) ON UPDATE CASCADE;

ALTER TABLE ONLY cvp.transf_info
    ADD CONSTRAINT transf_info_agrupacion_fkey FOREIGN KEY (agrupacion, grupo) REFERENCES cvp.grupos(agrupacion, grupo);

ALTER TABLE ONLY precios_app.calculo_grupos
    ADD CONSTRAINT calculo_grupos_agrupacion_fkey FOREIGN KEY (agrupacion, grupo) REFERENCES precios_app.grupos(agrupacion, grupo);

ALTER TABLE ONLY precios_app.calculo_grupos
    ADD CONSTRAINT calculo_grupos_periodo_fkey FOREIGN KEY (periodo) REFERENCES precios_app.periodos(periodo);

ALTER TABLE ONLY precios_app.calculo_productos
    ADD CONSTRAINT calculo_productos_periodo_fkey FOREIGN KEY (periodo) REFERENCES precios_app.periodos(periodo);

ALTER TABLE ONLY precios_app.calculo_productos
    ADD CONSTRAINT calculo_productos_producto_fkey FOREIGN KEY (producto) REFERENCES precios_app.productos(producto);

ALTER TABLE ONLY precios_app.grupos
    ADD CONSTRAINT grupos_agrupacion_fkey FOREIGN KEY (agrupacion) REFERENCES precios_app.agrupaciones(agrupacion);

ALTER TABLE ONLY precios_app.productos
    ADD CONSTRAINT productos_grupo_fkey FOREIGN KEY (grupo) REFERENCES precios_app.grupos_producto(grupo);

GRANT SELECT ON TABLE ccc.calgru_ccc_b1112_b21 TO cvp_administrador;
GRANT SELECT ON TABLE ccc.calgru_ccc_b1112_b21 TO ccc_analista;

GRANT SELECT ON TABLE cvp.calculos_b1112 TO cvp_administrador;

GRANT SELECT ON TABLE ccc.calhogpargru TO cvp_administrador;
GRANT SELECT ON TABLE ccc.calhogpargru TO ccc_analista;

GRANT SELECT ON TABLE ccc.nnyaper TO cvp_administrador;
GRANT SELECT ON TABLE ccc.nnyaper TO ccc_analista;

GRANT SELECT ON TABLE ccc.nnyas TO cvp_administrador;
GRANT SELECT ON TABLE ccc.nnyas TO ccc_analista;

GRANT SELECT ON TABLE ccc.tipos_tenencia TO cvp_administrador;
GRANT SELECT ON TABLE ccc.tipos_tenencia TO ccc_analista;

GRANT SELECT ON TABLE cvp.bitacora TO cvp_administrador;

GRANT SELECT ON TABLE cvp.cal_mensajes TO cvp_administrador;

GRANT SELECT ON TABLE cvp.calgru_b1112_b21 TO cvp_administrador;

GRANT SELECT ON TABLE cvp.cuadros_funciones TO cvp_administrador;

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE cvp.dicprodatr TO cvp_administrador;
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE cvp.dicprodatr TO cvp_coordinacion;

GRANT SELECT ON TABLE cvp.infoextprod TO cvp_administrador;

GRANT SELECT ON TABLE cvp.infoextvalor TO cvp_administrador;

GRANT SELECT,INSERT,UPDATE ON TABLE cvp.modulos TO cvp_usuarios;
GRANT SELECT,INSERT,UPDATE ON TABLE cvp.modulos TO cvp_recepcionista;

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE cvp.modulosusuarios TO cvp_administrador;
GRANT SELECT ON TABLE cvp.modulosusuarios TO cvp_usuarios;
GRANT SELECT ON TABLE cvp.modulosusuarios TO cvp_recepcionista;

GRANT SELECT ON TABLE cvp.numeros TO cvp_administrador;

GRANT SELECT ON TABLE cvp.pb_calculos_reglas TO cvp_administrador;

GRANT SELECT ON TABLE cvp.pb_externos TO cvp_usuarios;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE cvp.pb_externos TO cvp_administrador;
GRANT SELECT ON TABLE cvp.pb_externos TO cvp_recepcionista;

GRANT SELECT,UPDATE ON TABLE cvp.relpresemaforo TO cvp_usuarios;
GRANT SELECT ON TABLE cvp.relpresemaforo TO cvp_recepcionista;

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE cvp.transf_info TO cvpowner;

GRANT SELECT ON TABLE precios_app.agrupaciones TO cvp_administrador;

GRANT SELECT ON TABLE precios_app.calculo_grupos TO cvp_administrador;

GRANT SELECT ON TABLE precios_app.calculo_productos TO cvp_administrador;

GRANT SELECT ON TABLE precios_app.grupos TO cvp_administrador;

GRANT SELECT ON TABLE precios_app.grupos_producto TO cvp_administrador;

GRANT SELECT ON TABLE precios_app.periodos TO cvp_administrador;

GRANT SELECT ON TABLE precios_app.productos TO cvp_administrador;

set search_path = cvp, public;
