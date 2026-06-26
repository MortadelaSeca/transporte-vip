<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Sección 1
    String nombreCompleto = request.getParameter("nombreCompleto");
    String codigoPais = request.getParameter("codigoPais");
    String telefono = request.getParameter("telefono");
    String correo = request.getParameter("correo");
    String empresa = request.getParameter("empresa");
    String tipoDocumento = request.getParameter("tipoDocumento");
    String numeroDocumento = request.getParameter("numeroDocumento");

    // Sección 2
    String tipoServicio = request.getParameter("tipoServicio");
    String otroServicio = request.getParameter("otroServicio");
    String fechaServicio = request.getParameter("fechaServicio");
    String horaRecogida = request.getParameter("horaRecogida");
    String origen = request.getParameter("origen");
    String destino = request.getParameter("destino");
    String duracionHoras = request.getParameter("duracionHoras");
    String trayecto = request.getParameter("trayecto");
    String fechaRegreso = request.getParameter("fechaRegreso");
    String horaRegreso = request.getParameter("horaRegreso");

    // Sección 3
    String numPasajeros = request.getParameter("numPasajeros");
    String mismoSolicitante = request.getParameter("mismoSolicitante");
    String nombreVip = request.getParameter("nombreVip");
    String maletasGrandes = request.getParameter("maletasGrandes");
    String maletasMano = request.getParameter("maletasMano");
    String equipajeEspecial = request.getParameter("equipajeEspecial");
    String sillaNino = request.getParameter("sillaNino");
    String cantidadSillas = request.getParameter("cantidadSillas");
    String edadNino = request.getParameter("edadNino");
    String accesibilidad = request.getParameter("accesibilidad");
    String detalleAccesibilidad = request.getParameter("detalleAccesibilidad");

    // Sección 4
    String categoriaVehiculo = request.getParameter("categoriaVehiculo");
    String capacidadRequerida = request.getParameter("capacidadRequerida");
    String marcaPreferida = request.getParameter("marcaPreferida");
    String colorPreferido = request.getParameter("colorPreferido");
    String[] caracteristicas = request.getParameterValues("caracteristicas");

    // Sección 5
    String numeroVuelo = request.getParameter("numeroVuelo");
    String aerolinea = request.getParameter("aerolinea");
    String tipoVuelo = request.getParameter("tipoVuelo");
    String horaVuelo = request.getParameter("horaVuelo");
    String meetGreet = request.getParameter("meetGreet");
    String nombreCartel = request.getParameter("nombreCartel");

    // Sección 6
    String conductorBilingue = request.getParameter("conductorBilingue");
    String idiomaPreferido = request.getParameter("idiomaPreferido");
    String otroIdioma = request.getParameter("otroIdioma");
    String seguridad = request.getParameter("seguridad");
    String[] amenidades = request.getParameterValues("amenidades");
    String preferenciaMusica = request.getParameter("preferenciaMusica");
    String temperaturaAC = request.getParameter("temperaturaAC");
    String notasEspeciales = request.getParameter("notasEspeciales");

    // Sección 7
    String metodoPago = request.getParameter("metodoPago");
    String razonSocial = request.getParameter("razonSocial");
    String nitFiscal = request.getParameter("nitFiscal");
    String direccionFacturacion = request.getParameter("direccionFacturacion");
    String centroCostos = request.getParameter("centroCostos");
    String codigoPromo = request.getParameter("codigoPromo");

    // Helper para mostrar valor o "No especificado"
    // Se usa inline en el JSP
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Solicitud Recibida - Transporte VIP</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #0d0d0d;
            color: #f0e6cc;
            padding: 40px 20px;
        }

        .container { max-width: 750px; margin: 0 auto; }

        .header {
            text-align: center;
            margin-bottom: 40px;
        }

        .header .icono {
            font-size: 3rem;
            color: #c9a84c;
            margin-bottom: 10px;
        }

        .header h1 {
            font-size: 1.6rem;
            letter-spacing: 3px;
            color: #c9a84c;
            text-transform: uppercase;
        }

        .header p {
            color: #888;
            margin-top: 8px;
            font-size: 0.9rem;
        }

        .seccion {
            background-color: #1a1a1a;
            border: 1px solid #2e2e2e;
            border-top: 3px solid #c9a84c;
            border-radius: 8px;
            padding: 24px 28px;
            margin-bottom: 24px;
        }

        .seccion h2 {
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: #c9a84c;
            margin-bottom: 18px;
        }

        .fila {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #222;
            gap: 16px;
        }

        .fila:last-child { border-bottom: none; }

        .fila .etiqueta {
            font-size: 0.8rem;
            color: #666;
            min-width: 180px;
            flex-shrink: 0;
        }

        .fila .valor {
            font-size: 0.9rem;
            color: #f0e6cc;
            text-align: right;
            word-break: break-word;
        }

        .valor.vacio { color: #444; font-style: italic; }

        .tags {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            justify-content: flex-end;
        }

        .tag {
            background-color: #2a2210;
            color: #c9a84c;
            border: 1px solid #c9a84c44;
            border-radius: 20px;
            padding: 3px 10px;
            font-size: 0.78rem;
        }

        .btn-volver {
            display: block;
            width: 100%;
            padding: 14px;
            background-color: #1a1a1a;
            color: #c9a84c;
            border: 1px solid #c9a84c;
            border-radius: 6px;
            font-size: 1rem;
            font-weight: bold;
            letter-spacing: 2px;
            text-transform: uppercase;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            margin-top: 10px;
            transition: background-color 0.2s;
        }

        .btn-volver:hover {
            background-color: #c9a84c;
            color: #0d0d0d;
        }
    </style>
</head>
<body>
<div class="container">

    <div class="header">
        <div class="icono">&#10003;</div>
        <h1>Solicitud Recibida</h1>
        <p>A continuación se muestra el resumen de su solicitud de transporte VIP.</p>
    </div>

    <!-- SECCIÓN 1 -->
    <div class="seccion">
        <h2>1. Datos del Solicitante</h2>
        <div class="fila">
            <span class="etiqueta">Nombre completo</span>
            <span class="valor"><%= nombreCompleto != null && !nombreCompleto.isEmpty() ? nombreCompleto : "<span class='vacio'>No especificado</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Teléfono</span>
            <span class="valor"><%= (codigoPais != null ? codigoPais : "") + " " + (telefono != null ? telefono : "") %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Correo electrónico</span>
            <span class="valor"><%= correo != null ? correo : "<span class='vacio'>No especificado</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Empresa</span>
            <span class="valor"><%= (empresa != null && !empresa.isEmpty()) ? empresa : "<span class='vacio'>No especificada</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Documento</span>
            <span class="valor"><%= (tipoDocumento != null && !tipoDocumento.isEmpty() ? tipoDocumento + " - " : "") + (numeroDocumento != null ? numeroDocumento : "") %></span>
        </div>
    </div>

    <!-- SECCIÓN 2 -->
    <div class="seccion">
        <h2>2. Detalles del Servicio</h2>
        <div class="fila">
            <span class="etiqueta">Tipo de servicio</span>
            <span class="valor">
                <%= "otro".equals(tipoServicio) && otroServicio != null && !otroServicio.isEmpty()
                    ? otroServicio
                    : (tipoServicio != null ? tipoServicio.replace("_", " ") : "No especificado") %>
            </span>
        </div>
        <div class="fila">
            <span class="etiqueta">Fecha del servicio</span>
            <span class="valor"><%= fechaServicio != null ? fechaServicio : "<span class='vacio'>No especificada</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Hora de recogida</span>
            <span class="valor"><%= horaRecogida != null ? horaRecogida : "<span class='vacio'>No especificada</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Origen</span>
            <span class="valor"><%= origen != null ? origen : "<span class='vacio'>No especificado</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Destino</span>
            <span class="valor"><%= (destino != null && !destino.isEmpty()) ? destino : "<span class='vacio'>No especificado</span>" %></span>
        </div>
        <% if ("horas".equals(tipoServicio) && duracionHoras != null && !duracionHoras.isEmpty()) { %>
        <div class="fila">
            <span class="etiqueta">Duración estimada</span>
            <span class="valor"><%= duracionHoras %> horas</span>
        </div>
        <% } %>
        <div class="fila">
            <span class="etiqueta">Trayecto</span>
            <span class="valor"><%= "ida_vuelta".equals(trayecto) ? "Ida y vuelta" : "Solo ida" %></span>
        </div>
        <% if ("ida_vuelta".equals(trayecto)) { %>
        <div class="fila">
            <span class="etiqueta">Fecha de regreso</span>
            <span class="valor"><%= fechaRegreso != null ? fechaRegreso : "" %> <%= horaRegreso != null ? horaRegreso : "" %></span>
        </div>
        <% } %>
    </div>

    <!-- SECCIÓN 3 -->
    <div class="seccion">
        <h2>3. Pasajeros y Equipaje</h2>
        <div class="fila">
            <span class="etiqueta">Número de pasajeros</span>
            <span class="valor"><%= numPasajeros != null ? numPasajeros : "1" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Pasajero VIP</span>
            <span class="valor">
                <%= ("si".equals(mismoSolicitante) || mismoSolicitante != null)
                    ? "Mismo solicitante"
                    : (nombreVip != null && !nombreVip.isEmpty() ? nombreVip : "<span class='vacio'>No especificado</span>") %>
            </span>
        </div>
        <div class="fila">
            <span class="etiqueta">Equipaje</span>
            <span class="valor">
                <%= maletasGrandes != null ? maletasGrandes : "0" %> maleta(s) grande(s),
                <%= maletasMano != null ? maletasMano : "0" %> de mano,
                <%= equipajeEspecial != null ? equipajeEspecial : "0" %> especial(es)
            </span>
        </div>
        <div class="fila">
            <span class="etiqueta">Silla para niño</span>
            <span class="valor">
                <% if ("si".equals(sillaNino)) { %>
                    Sí — <%= cantidadSillas != null ? cantidadSillas : "1" %> silla(s), niño de <%= edadNino != null ? edadNino : "?" %> año(s)
                <% } else { %>
                    No requiere
                <% } %>
            </span>
        </div>
        <div class="fila">
            <span class="etiqueta">Accesibilidad</span>
            <span class="valor">
                <% if ("si".equals(accesibilidad)) { %>
                    <%= detalleAccesibilidad != null ? detalleAccesibilidad : "Sí requiere" %>
                <% } else { %>
                    No requiere
                <% } %>
            </span>
        </div>
    </div>

    <!-- SECCIÓN 4 -->
    <div class="seccion">
        <h2>4. Vehículo</h2>
        <div class="fila">
            <span class="etiqueta">Categoría</span>
            <span class="valor"><%= categoriaVehiculo != null ? categoriaVehiculo.replace("_", " ") : "<span class='vacio'>No especificada</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Capacidad requerida</span>
            <span class="valor"><%= capacidadRequerida != null ? capacidadRequerida + " persona(s)" : "<span class='vacio'>No especificada</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Marca / Color preferido</span>
            <span class="valor">
                <%= (marcaPreferida != null && !marcaPreferida.isEmpty()) ? marcaPreferida : "—" %>
                / <%= (colorPreferido != null && !colorPreferido.isEmpty()) ? colorPreferido : "—" %>
            </span>
        </div>
        <div class="fila">
            <span class="etiqueta">Características</span>
            <span class="valor">
                <% if (caracteristicas != null && caracteristicas.length > 0) { %>
                    <span class="tags">
                        <% for (String c : caracteristicas) { %>
                            <span class="tag"><%= c %></span>
                        <% } %>
                    </span>
                <% } else { %>
                    <span class="vacio">Ninguna seleccionada</span>
                <% } %>
            </span>
        </div>
    </div>

    <!-- SECCIÓN 5 (solo si es aeropuerto) -->
    <% if ("aeropuerto".equals(tipoServicio)) { %>
    <div class="seccion">
        <h2>5. Datos de Vuelo</h2>
        <div class="fila">
            <span class="etiqueta">Número de vuelo</span>
            <span class="valor"><%= (numeroVuelo != null && !numeroVuelo.isEmpty()) ? numeroVuelo : "<span class='vacio'>No especificado</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Aerolínea</span>
            <span class="valor"><%= (aerolinea != null && !aerolinea.isEmpty()) ? aerolinea : "<span class='vacio'>No especificada</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Tipo / Hora de vuelo</span>
            <span class="valor"><%= (tipoVuelo != null ? tipoVuelo : "") + " " + (horaVuelo != null ? horaVuelo : "") %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Meet &amp; Greet</span>
            <span class="valor">
                <% if ("si".equals(meetGreet)) { %>
                    Sí — Cartel: <%= (nombreCartel != null && !nombreCartel.isEmpty()) ? nombreCartel : "No especificado" %>
                <% } else { %>
                    No requiere
                <% } %>
            </span>
        </div>
    </div>
    <% } %>

    <!-- SECCIÓN 6 -->
    <div class="seccion">
        <h2>6. Requerimientos Especiales</h2>
        <div class="fila">
            <span class="etiqueta">Conductor bilingüe</span>
            <span class="valor">
                <% if ("si".equals(conductorBilingue)) { %>
                    Sí —
                    <% if ("otro".equals(idiomaPreferido) && otroIdioma != null && !otroIdioma.isEmpty()) { %>
                        <%= otroIdioma %>
                    <% } else { %>
                        <%= idiomaPreferido != null ? idiomaPreferido : "" %>
                    <% } %>
                <% } else { %>
                    No requiere
                <% } %>
            </span>
        </div>
        <div class="fila">
            <span class="etiqueta">Seguridad / escolta</span>
            <span class="valor"><%= "si".equals(seguridad) ? "Sí requiere" : "No requiere" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Amenidades</span>
            <span class="valor">
                <% if (amenidades != null && amenidades.length > 0) { %>
                    <span class="tags">
                        <% for (String a : amenidades) { %>
                            <span class="tag"><%= a %></span>
                        <% } %>
                    </span>
                <% } else { %>
                    <span class="vacio">Ninguna seleccionada</span>
                <% } %>
            </span>
        </div>
        <div class="fila">
            <span class="etiqueta">Música preferida</span>
            <span class="valor"><%= (preferenciaMusica != null && !preferenciaMusica.isEmpty()) ? preferenciaMusica : "<span class='vacio'>Sin preferencia</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Temperatura A/C</span>
            <span class="valor"><%= (temperaturaAC != null && !temperaturaAC.isEmpty()) ? temperaturaAC + " °C" : "<span class='vacio'>No especificada</span>" %></span>
        </div>
        <div class="fila">
            <span class="etiqueta">Notas especiales</span>
            <span class="valor"><%= (notasEspeciales != null && !notasEspeciales.isEmpty()) ? notasEspeciales : "<span class='vacio'>Ninguna</span>" %></span>
        </div>
    </div>

    <!-- SECCIÓN 7 -->
    <div class="seccion">
        <h2>7. Pago y Facturación</h2>
        <div class="fila">
            <span class="etiqueta">Método de pago</span>
            <span class="valor"><%= metodoPago != null ? metodoPago.replace("_", " ") : "<span class='vacio'>No especificado</span>" %></span>
        </div>
        <% if (razonSocial != null && !razonSocial.isEmpty()) { %>
        <div class="fila">
            <span class="etiqueta">Razón social</span>
            <span class="valor"><%= razonSocial %></span>
        </div>
        <% } %>
        <% if (nitFiscal != null && !nitFiscal.isEmpty()) { %>
        <div class="fila">
            <span class="etiqueta">NIT / Identificación fiscal</span>
            <span class="valor"><%= nitFiscal %></span>
        </div>
        <% } %>
        <% if (direccionFacturacion != null && !direccionFacturacion.isEmpty()) { %>
        <div class="fila">
            <span class="etiqueta">Dirección de facturación</span>
            <span class="valor"><%= direccionFacturacion %></span>
        </div>
        <% } %>
        <% if (centroCostos != null && !centroCostos.isEmpty()) { %>
        <div class="fila">
            <span class="etiqueta">Centro de costos</span>
            <span class="valor"><%= centroCostos %></span>
        </div>
        <% } %>
        <% if (codigoPromo != null && !codigoPromo.isEmpty()) { %>
        <div class="fila">
            <span class="etiqueta">Código promocional</span>
            <span class="valor"><%= codigoPromo %></span>
        </div>
        <% } %>
    </div>

    <a href="/" class="btn-volver">&#9670; Nueva solicitud</a>

</div>
</body>
</html>
