import * as React from "react";
import * as ReactDOM from "react-dom";
import {useState, useEffect} from "react";
import {ThemeProvider, Paper} from "@mui/material";
import {
    BarraDm, Button, Dialog, DialogActions, DialogContent, DialogContentText, DialogTitle, Typography,
    DEFAULT_ERROR_COLOR, COLOR_ADVERTENCIAS, ICON, resaltarSinDescargar,
    THEME, BOOTSTRAP_5_0_1_SRC, loadCSS, dmHojaDeRuta, PantallaOpciones
} from "./ejemplo-precios";
import {LOCAL_STORAGE_STATE_NAME, hayHojaDeRuta} from "./dm-react";
import {
    PantallaDm, TITULOS_DE_PANTALLA, pantallaDeServicio, pantallaAMostrar, EVENTO_CAMBIO_DE_PANTALLA, irAPantalla, volverAHojaDeRutaRecargando
} from "./dm-navegacion";
import {
    Aviso, TipoAviso, DispositivoInstalado, InfoCarga, PreparacionInstalacion, PALABRA_PARA_FORZAR,
    HojaDeRutaCargada, advertenciaDeReinstalacion, tipoDeAvisoDeReinstalacion, reinstalacionRequiereForzar, descripcionDeHojaDeRuta, dispositivoInstalado, hojaDeRutaCargada, prepararInstalacion, instalarDispositivo, situacionSincronizacion, esErrorSinConexion, consultarCarga, cargadaEnOtroDispositivo,
    cargarHojaDeRuta, descargarHojaDeRuta, situacionVaciado, vaciadoRequiereForzar, palabraDeForzarCorrecta, vaciarDispositivo
} from "./dm-servicio";
import {consultarSesion, EstadoSesion} from "./instalacion-dm";

/* Instalar, sincronizar y vaciar dentro de /dm: reemplazan a las pantallas del menú (ver dm-servicio.ts y dm-navegacion.ts) */

/** los mismos colores que usa el resto del DM en React: error, advertencia y (como no hay otro en uso) el verde de Material */
const COLOR_AVISO: Record<TipoAviso, string> = {
    'danger': DEFAULT_ERROR_COLOR,
    'warning': COLOR_ADVERTENCIAS,
    'all-ok': '#4caf50',
};

const TARJETA_STYLE: React.CSSProperties = {maxWidth: "640px", padding: "15px"};
const PARRAFO_STYLE: React.CSSProperties = {fontSize: "1.2rem", fontWeight: 600, padding: "5px 0"};
const ETIQUETA_STYLE: React.CSSProperties = {fontWeight: 600, paddingBottom: "4px"};
const CAMPO_STYLE: React.CSSProperties = {paddingBottom: "15px"};
/** el mismo aviso oscuro con borde azul que se muestra al instalar una versión nueva sin sesión: se tiene que ver */
const SESION_VENCIDA_STYLE: React.CSSProperties = {backgroundColor: "#2c3e50", color: "#ffffff", padding: "16px", borderRadius: "8px", borderLeft: "5px solid #3498db"};
const ACCIONES_STYLE: React.CSSProperties = {display: "flex", gap: "10px", flexWrap: "wrap", paddingTop: "10px"};

/** instalar, cargar, descargar o vaciar cambian lo que el dispositivo guarda: la hoja de ruta se vuelve a mostrar recargando */
var hayCambiosSinRecargar: boolean = false;

function huboCambios(): void {
    hayCambiosSinRecargar = true;
}

function useEnLinea(): boolean {
    var [enLinea, setEnLinea] = useState<boolean>(window.navigator.onLine);
    useEffect(() => {
        var actualizar = () => setEnLinea(window.navigator.onLine);
        window.addEventListener('online', actualizar);
        window.addEventListener('offline', actualizar);
        return () => {
            window.removeEventListener('online', actualizar);
            window.removeEventListener('offline', actualizar);
        };
    }, []);
    return enLinea;
}

function useSesion(enLinea: boolean): EstadoSesion {
    var [sesion, setSesion] = useState<EstadoSesion>('vigente');
    useEffect(() => {
        if (!enLinea) return undefined;
        var vigente: boolean = true;
        consultarSesion().then((estado: EstadoSesion) => { if (vigente) setSesion(estado); });
        return () => { vigente = false; };
    }, [enLinea]);
    return sesion;
}

function TextoAviso(props: {aviso: Aviso}) {
    return <Typography component="p" style={{color: COLOR_AVISO[props.aviso.tipo], fontWeight: 600, padding: "5px 0"}}>{resaltarSinDescargar(props.aviso.texto)}</Typography>;
}

function mensajeDeError(err: unknown): string {
    return err instanceof Error ? err.message : String(err);
}

type PedidoDeConfirmacion = {
    mensaje: string,
    /** avisos para mostrar antes de decidir (por ejemplo las advertencias de una instalación) */
    avisos?: Aviso[],
    pedirForzar: boolean,
    /** false si lo que se vio impide continuar: queda sólo el botón para cerrar */
    puedeAceptar?: boolean,
    textoAceptar?: string,
    /** la acción pierde o pisa datos: el botón de continuar va en rojo */
    peligrosa?: boolean,
    alAceptar: () => void,
};

/** cancelar no se destaca: sin relleno ni borde (el skin pinta de color los botones con color) */
const CANCELAR_STYLE: React.CSSProperties = {backgroundColor: 'transparent', borderColor: 'transparent', boxShadow: 'none', color: '#666666'};

function Confirmacion(props: {pedido: PedidoDeConfirmacion, onAceptar: () => void, onCancelar: () => void}) {
    var [palabra, setPalabra] = useState<string>('');
    var {pedido} = props;
    var sePuedeAceptar: boolean = pedido.puedeAceptar !== false;
    var habilitado: boolean = !pedido.pedirForzar || palabraDeForzarCorrecta(palabra);
    /** el rojo (acción que pierde datos) va a la izquierda de cancelar; el azul, a la derecha */
    var aceptar: JSX.Element = (
        <Button color={pedido.peligrosa ? 'danger' : 'primary'} variant="contained" disabled={!habilitado} onClick={props.onAceptar}>{pedido.textoAceptar || 'Confirmar'}</Button>
    );
    return (
        <Dialog open={true} onClose={props.onCancelar}>
            <DialogTitle>Confirmar</DialogTitle>
            <DialogContent>
                <DialogContentText>{resaltarSinDescargar(pedido.mensaje)}</DialogContentText>
                {(pedido.avisos || []).map((aviso: Aviso, i: number) => <TextoAviso key={i} aviso={aviso}/>)}
                {pedido.pedirForzar ?
                    <DialogContentText>
                        Para continuar escriba "{PALABRA_PARA_FORZAR}": <input
                            className="form-control input-forzar"
                            value={palabra}
                            onChange={(event: React.ChangeEvent<HTMLInputElement>) => setPalabra(event.target.value)}
                        />
                    </DialogContentText>
                : null}
            </DialogContent>
            <DialogActions>
                {sePuedeAceptar && pedido.peligrosa ? aceptar : null}
                <Button color="primary" variant="text" style={CANCELAR_STYLE} onClick={props.onCancelar}>{sePuedeAceptar ? 'cancelar' : 'cerrar'}</Button>
                {sePuedeAceptar && !pedido.peligrosa ? aceptar : null}
            </DialogActions>
        </Dialog>
    );
}

function useConfirmacion(): [JSX.Element | null, (pedido: PedidoDeConfirmacion) => void] {
    var [pedido, setPedido] = useState<PedidoDeConfirmacion | null>(null);
    var dialogo: JSX.Element | null = pedido ?
        <Confirmacion
            pedido={pedido}
            onCancelar={() => setPedido(null)}
            onAceptar={() => { var alAceptar = pedido!.alAceptar; setPedido(null); alAceptar(); }}
        />
    : null;
    return [dialogo, setPedido];
}

/* INSTALAR */

function PantallaInstalar() {
    var [numeroEncuestador, setNumeroEncuestador] = useState<string>('');
    var [numeroIpad, setNumeroIpad] = useState<string>('');
    var [ocupado, setOcupado] = useState<boolean>(false);
    var [error, setError] = useState<string | null>(null);
    var [instalado, setInstalado] = useState<boolean>(false);
    var [palabra, setPalabra] = useState<string>('');
    var [dialogo, pedirConfirmacion] = useConfirmacion();
    var actual: DispositivoInstalado | null = dispositivoInstalado();
    /** reinstalar un dispositivo con una hoja de ruta sin descargar sólo se hace forzando, igual que para vaciar; si no se pierde nada alcanza con la advertencia */
    var yaInstalado: boolean = !!actual && !instalado;
    var hoja: HojaDeRutaCargada | null = hojaDeRutaCargada();
    var requiereForzar: boolean = yaInstalado && reinstalacionRequiereForzar(hoja);
    var preparar = async () => {
        setOcupado(true);
        setError(null);
        try {
            var preparacion: PreparacionInstalacion = await prepararInstalacion(numeroEncuestador, numeroIpad);
            pedirConfirmacion({
                mensaje: `¿confirma instalación para encuestador ${numeroEncuestador}, ipad ${numeroIpad}?`,
                avisos: preparacion.avisos,
                pedirForzar: false,
                puedeAceptar: preparacion.puedeInstalar,
                peligrosa: preparacion.avisos.some((aviso: Aviso) => aviso.tipo == 'danger'),
                textoAceptar: 'instalar',
                alAceptar: instalar
            });
        } catch (err: unknown) {
            setError('no se pudo instalar el dispositivo. ' + mensajeDeError(err));
        } finally {
            setOcupado(false);
        }
    };
    var instalar = async () => {
        setOcupado(true);
        setError(null);
        try {
            await instalarDispositivo(numeroEncuestador, numeroIpad);
            huboCambios();
            setInstalado(true);
        } catch (err: unknown) {
            setError('no se pudo instalar el dispositivo. ' + mensajeDeError(err));
        } finally {
            setOcupado(false);
        }
    };
    return (
        <>
            {instalado ?
                <>
                    <TextoAviso aviso={{tipo: 'all-ok', texto: 'instalacion finalizada! Ya puede sincronizar el dispositivo.'}}/>
                    <Button color="primary" variant="outline" onClick={() => irAPantalla('sincronizar')}><ICON.SyncAlt/> sincronizar</Button>
                </>
            :
                <>
                    <div style={CAMPO_STYLE}>
                        <label htmlFor="numero_encuestador" style={ETIQUETA_STYLE}>número de encuestador</label>
                        <input id="numero_encuestador" className="form-control" value={numeroEncuestador} disabled={ocupado}
                            onChange={(event: React.ChangeEvent<HTMLInputElement>) => setNumeroEncuestador(event.target.value)}/>
                    </div>
                    <div style={CAMPO_STYLE}>
                        <label htmlFor="numero_ipad" style={ETIQUETA_STYLE}>número de ipad</label>
                        <input id="numero_ipad" className="form-control" value={numeroIpad} disabled={ocupado}
                            onChange={(event: React.ChangeEvent<HTMLInputElement>) => setNumeroIpad(event.target.value)}/>
                    </div>
                    {yaInstalado ? <TextoAviso aviso={{tipo: tipoDeAvisoDeReinstalacion(hoja), texto: advertenciaDeReinstalacion(actual!, hoja)}}/> : null}
                    {requiereForzar ?
                        <>
                            <div style={CAMPO_STYLE}>
                                <label htmlFor="palabra-forzar" style={ETIQUETA_STYLE}>Se puede forzar la instalación, escriba "{PALABRA_PARA_FORZAR}"</label>
                                <input id="palabra-forzar" className="form-control input-forzar" value={palabra} disabled={ocupado}
                                    onChange={(event: React.ChangeEvent<HTMLInputElement>) => setPalabra(event.target.value)}/>
                            </div>
                        </>
                    : null}
                    <div style={ACCIONES_STYLE}>
                        <Button id="cancelar-instalacion" color="primary" variant="text" style={CANCELAR_STYLE} disabled={ocupado} onClick={() => irAPantalla('hoja-de-ruta')}>
                            cancelar
                        </Button>
                        <Button id="instalar" color="primary" variant="outline" disabled={ocupado || !numeroEncuestador || !numeroIpad || (requiereForzar && !palabraDeForzarCorrecta(palabra))} onClick={preparar}>
                            <ICON.SystemUpdate/> instalar
                        </Button>
                    </div>
                </>
            }
            {error ? <TextoAviso aviso={{tipo: 'danger', texto: error}}/> : null}
            {dialogo}
        </>
    );
}

/* SINCRONIZAR */

function PantallaSincronizar() {
    var [, setVersion] = useState<number>(0);
    var [ocupado, setOcupado] = useState<boolean>(false);
    var [mensaje, setMensaje] = useState<Aviso | null>(null);
    var [dialogo, pedirConfirmacion] = useConfirmacion();
    var refrescar = () => setVersion((version: number) => version + 1);
    var situacion = situacionSincronizacion();
    var dispositivo: DispositivoInstalado | null = dispositivoInstalado();
    var descargar = async () => {
        setOcupado(true);
        setMensaje({tipo: 'warning', texto: 'descargando, por favor espere...'});
        try {
            var resultado: string = await descargarHojaDeRuta(dispositivo!.token);
            huboCambios();
            setMensaje({tipo: 'all-ok', texto: resultado});
        } catch (err: unknown) {
            setMensaje({tipo: 'danger', texto: mensajeDeError(err)});
        } finally {
            setOcupado(false);
            refrescar();
        }
    };
    var cargar = async (info: InfoCarga) => {
        setOcupado(true);
        setMensaje({tipo: 'warning', texto: 'cargando, por favor espere...'});
        try {
            await cargarHojaDeRuta(dispositivo!.token, info);
            huboCambios();
            volverAHojaDeRutaRecargando();
        } catch (err: unknown) {
            setMensaje({tipo: 'danger', texto: 'no se pudo cargar la hoja de ruta. ' + mensajeDeError(err)});
            setOcupado(false);
            refrescar();
        }
    };
    var consultarYCargar = async () => {
        setOcupado(true);
        setMensaje(null);
        var info: InfoCarga;
        try {
            info = await consultarCarga(dispositivo!.token);
        } catch (err: unknown) {
            setMensaje({
                tipo: 'danger',
                texto: esErrorSinConexion(err) ?
                    mensajeDeError(err)
                :
                    `La sincronización se encuentra deshabilitada o vencida para el encuestador ${dispositivo!.encuestador}. E:${mensajeDeError(err)}`
            });
            setOcupado(false);
            return;
        }
        setOcupado(false);
        var enOtro: boolean = cargadaEnOtroDispositivo(info);
        pedirConfirmacion({
            mensaje: enOtro ?
                `El panel ${info.panel}, tarea ${info.tarea} se encuentra cargado en el dispositivo ${info.ipad}, en poder de ${info.nombre} ${info.apellido} (${info.encuestador_instalacion}). Si continua no se podrá descargar el dispositivo.`
            :
                `confirma carga del período ${info.periodo}, panel ${info.panel}, tarea ${info.tarea}`,
            pedirForzar: enOtro,
            peligrosa: enOtro,
            alAceptar: () => { cargar(info); }
        });
    };
    return (
        <>
            {situacion == 'sin-instalar' ?
                <>
                    <Typography component="p" style={PARRAFO_STYLE}>No hay token de instalación, por favor instale el dispositivo</Typography>
                    <Button color="primary" variant="outline" onClick={() => irAPantalla('instalar')}>Instalar</Button>
                </>
            : situacion == 'por-descargar' ?
                <>
                    <Typography component="p" style={PARRAFO_STYLE}>El dispositivo tiene información cargada</Typography>
                    <Button id="descargar" color="primary" variant="outline" disabled={ocupado}
                        onClick={() => pedirConfirmacion({mensaje: '¿confirma descarga del dispositivo?', pedirForzar: false, alAceptar: descargar})}
                    ><ICON.CloudUpload/> descargar</Button>
                </>
            :
                <>
                    <Typography component="p" style={PARRAFO_STYLE}>
                        {hayHojaDeRuta() ? 'el dispositivo tiene su hoja de ruta ya descargada' : 'El dispositivo no tiene hoja de ruta cargada'}
                    </Typography>
                    <Button id="cargar" color="primary" variant="outline" disabled={ocupado} onClick={consultarYCargar}><ICON.CloudDownload/> cargar</Button>
                </>
            }
            {mensaje ? <TextoAviso aviso={mensaje}/> : null}
            {dialogo}
        </>
    );
}

/* VACIAR */

function PantallaVaciar() {
    var [, setVersion] = useState<number>(0);
    var [mensaje, setMensaje] = useState<Aviso | null>(null);
    var [palabra, setPalabra] = useState<string>('');
    var [dialogo, pedirConfirmacion] = useConfirmacion();
    var situacion = situacionVaciado();
    var requiereForzar: boolean = vaciadoRequiereForzar();
    var hoja: HojaDeRutaCargada | null = hojaDeRutaCargada();
    var vaciar = () => {
        vaciarDispositivo();
        huboCambios();
        setMensaje({tipo: 'all-ok', texto: 'Dispositivo vaciado correctamente!'});
        setVersion((version: number) => version + 1);
    };
    return (
        <>
            {situacion == 'sin-instalar' ?
                <>
                    <Typography component="p" style={PARRAFO_STYLE}>No hay token de instalación, por favor instale el dispositivo</Typography>
                    <Button color="primary" variant="outline" onClick={() => irAPantalla('instalar')}>Instalar</Button>
                </>
            : situacion == 'vaciado' ?
                <>
                    <Typography component="p" style={PARRAFO_STYLE}>El dispositivo está vacío.</Typography>
                    <Button color="primary" variant="outline" onClick={() => irAPantalla('sincronizar')}><ICON.SyncAlt/> sincronizar</Button>
                </>
            :
                <>
                    <Typography component="p" style={PARRAFO_STYLE}>El dispositivo {resaltarSinDescargar(descripcionDeHojaDeRuta(hoja))}.</Typography>
                    {requiereForzar ?
                        <>
                            <TextoAviso aviso={{tipo: 'danger', texto: 'Si lo vacía se pierde lo relevado que no se descargó.'}}/>
                            <div style={CAMPO_STYLE}>
                                <label htmlFor="palabra-forzar" style={ETIQUETA_STYLE}>Se puede forzar el vaciado, escriba "{PALABRA_PARA_FORZAR}"</label>
                                <input id="palabra-forzar" className="form-control input-forzar" value={palabra}
                                    onChange={(event: React.ChangeEvent<HTMLInputElement>) => setPalabra(event.target.value)}/>
                            </div>
                        </>
                    : null}
                    <Button id="vaciar" color={requiereForzar ? 'danger' : 'primary'} variant="outline"
                        onClick={() => {
                            if (requiereForzar && !palabraDeForzarCorrecta(palabra)) {
                                setMensaje({tipo: 'warning', texto: 'si necesita vaciar el dispositivo puede forzar.'});
                            } else {
                                setMensaje(null);
                                pedirConfirmacion({mensaje: '¿confirma vaciado del dispositivo?', pedirForzar: false, peligrosa: requiereForzar, alAceptar: vaciar});
                            }
                        }}
                    ><ICON.DeleteSweep/> vaciar dispositivo</Button>
                </>
            }
            {mensaje ? <TextoAviso aviso={mensaje}/> : null}
            {dialogo}
        </>
    );
}

/* MARCO */

function PantallaServicio(props: {pantalla: PantallaDm}) {
    var enLinea: boolean = useEnLinea();
    var sesion: EstadoSesion = useSesion(enLinea);
    return (
        <>
            <style>{`#main-top-bar{ display: none }`}</style>
            <BarraDm
                titulo={`IPCBA PWA - ${TITULOS_DE_PANTALLA[props.pantalla]}`}
                actual={props.pantalla}
            />
            <main>
                <Paper style={TARJETA_STYLE}>
                    {!enLinea ?
                        <TextoAviso aviso={{tipo: 'warning', texto: 'No hay conexión a internet, por favor conecte el dispositivo a una red para usar esta pantalla.'}}/>
                    : sesion == 'vencida' ?
                        <div id="aviso-sesion-vencida" style={SESION_VENCIDA_STYLE}>
                            <Typography component="p" style={{fontSize: "1.1rem", fontWeight: 600, paddingBottom: "10px"}}>
                                La sesión venció, hay que iniciar sesión nuevamente para continuar.
                            </Typography>
                            <Button color="primary" variant="contained" onClick={() => { location.href = `${location.origin + location.pathname}/../login#w=path&path=/dm`; }}>
                                Iniciar sesión
                            </Button>
                        </div>
                    : props.pantalla == 'instalar' ?
                        <PantallaInstalar/>
                    : props.pantalla == 'sincronizar' ?
                        <PantallaSincronizar/>
                    :
                        <PantallaVaciar/>
                    }
                </Paper>
            </main>
        </>
    );
}

/** las opciones del dispositivo no necesitan conexión ni hoja de ruta cargada */
function PantallaOpcionesDm() {
    return (
        <>
            <style>{`#main-top-bar{ display: none }`}</style>
            <PantallaOpciones/>
        </>
    );
}

/* ARRANQUE Y CAMBIO DE PANTALLA */

var bootstrapCargado: Promise<void> | null = null;

function cargarBootstrap(): Promise<void> {
    if (!bootstrapCargado) {
        bootstrapCargado = loadCSS(BOOTSTRAP_5_0_1_SRC);
    }
    return bootstrapCargado;
}

/** muestra la pantalla que dice el hash; sin hash, la hoja de ruta (o la pantalla inicial si el dispositivo no tiene carga) */
export async function dmMostrarPantalla(): Promise<void> {
    var raiz: HTMLElement = document.getElementById('main_layout')!;
    var pantalla: PantallaDm = pantallaAMostrar(location.hash, hayHojaDeRuta());
    ReactDOM.unmountComponentAtNode(raiz);
    if (pantallaDeServicio(pantalla)) {
        await cargarBootstrap();
        ReactDOM.render(<ThemeProvider theme={THEME}><PantallaServicio pantalla={pantalla}/></ThemeProvider>, raiz);
    } else if (pantalla == 'opciones') {
        await cargarBootstrap();
        ReactDOM.render(<ThemeProvider theme={THEME}><PantallaOpcionesDm/></ThemeProvider>, raiz);
    } else if (hayCambiosSinRecargar) {
        volverAHojaDeRutaRecargando();
    } else {
        var {periodo, panel, tarea} = myOwn.getLocalVar(LOCAL_STORAGE_STATE_NAME)!;
        await dmHojaDeRuta({addrParamsHdr: {periodo, panel, tarea}});
    }
}

var escuchandoCambiosDePantalla: boolean = false;

export async function dmArrancar(): Promise<void> {
    if (!escuchandoCambiosDePantalla) {
        escuchandoCambiosDePantalla = true;
        // el hash cambia a mano (o al entrar con una dirección con pantalla); irAPantalla avisa con su propio evento
        window.addEventListener('hashchange', () => { dmMostrarPantalla(); });
        window.addEventListener(EVENTO_CAMBIO_DE_PANTALLA, () => { dmMostrarPantalla(); });
    }
    await dmMostrarPantalla();
}
