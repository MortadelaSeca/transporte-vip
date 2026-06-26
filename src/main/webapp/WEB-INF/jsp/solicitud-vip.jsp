<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Solicitud de Transporte VIP</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #0d0d0d;
            color: #f0e6cc;
            padding: 40px 20px;
        }

        .container {
            max-width: 700px;
            margin: 0 auto;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
        }

        .header h1 {
            font-size: 2rem;
            letter-spacing: 3px;
            color: #c9a84c;
            text-transform: uppercase;
        }

        .header p {
            color: #888;
            margin-top: 6px;
            font-size: 0.9rem;
            letter-spacing: 1px;
        }

        .seccion {
            background-color: #1a1a1a;
            border: 1px solid #2e2e2e;
            border-top: 3px solid #c9a84c;
            border-radius: 8px;
            padding: 30px;
            margin-bottom: 30px;
        }

        .seccion h2 {
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: #c9a84c;
            margin-bottom: 24px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 0.85rem;
            color: #aaa;
            margin-bottom: 6px;
            letter-spacing: 0.5px;
        }

        label .required {
            color: #c9a84c;
            margin-left: 3px;
        }

        input[type="text"],
        input[type="email"],
        input[type="tel"],
        select {
            width: 100%;
            padding: 12px 14px;
            background-color: #111;
            border: 1px solid #333;
            border-radius: 5px;
            color: #f0e6cc;
            font-size: 0.95rem;
            transition: border-color 0.2s;
            outline: none;
        }

        input:focus,
        select:focus {
            border-color: #c9a84c;
        }

        .input-tel {
            display: flex;
            gap: 10px;
        }

        .input-tel select {
            width: 140px;
            flex-shrink: 0;
        }

        .input-tel input {
            flex: 1;
        }

        .nota {
            font-size: 0.78rem;
            color: #555;
            margin-top: 5px;
        }

        .btn-submit {
            width: 100%;
            padding: 14px;
            background-color: #c9a84c;
            color: #0d0d0d;
            border: none;
            border-radius: 6px;
            font-size: 1rem;
            font-weight: bold;
            letter-spacing: 2px;
            text-transform: uppercase;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        .btn-submit:hover {
            background-color: #e0bf6a;
        }

        input[type="date"],
        input[type="time"],
        input[type="number"],
        textarea {
            width: 100%;
            padding: 12px 14px;
            background-color: #111;
            border: 1px solid #333;
            border-radius: 5px;
            color: #f0e6cc;
            font-size: 0.95rem;
            transition: border-color 0.2s;
            outline: none;
            font-family: inherit;
        }

        input[type="date"]:focus,
        input[type="time"]:focus,
        input[type="number"]:focus,
        textarea:focus {
            border-color: #c9a84c;
        }

        /* Colorear el calendario/clock picker en navegadores webkit */
        input[type="date"]::-webkit-calendar-picker-indicator,
        input[type="time"]::-webkit-calendar-picker-indicator {
            filter: invert(0.7) sepia(1) saturate(3) hue-rotate(5deg);
            cursor: pointer;
        }

        .form-row {
            display: flex;
            gap: 14px;
        }

        .form-row .form-group {
            flex: 1;
        }

        .campo-condicional {
            display: none;
            margin-top: 16px;
            padding: 16px;
            background-color: #141414;
            border-left: 3px solid #c9a84c;
            border-radius: 4px;
        }

        .campo-condicional.visible {
            display: block;
        }

        .parada-item {
            display: flex;
            gap: 8px;
            margin-bottom: 8px;
            align-items: center;
        }

        .parada-item input {
            flex: 1;
            padding: 10px 12px;
            background-color: #111;
            border: 1px solid #333;
            border-radius: 5px;
            color: #f0e6cc;
            font-size: 0.9rem;
            outline: none;
        }

        .parada-item input:focus {
            border-color: #c9a84c;
        }

        .btn-agregar,
        .btn-eliminar {
            padding: 8px 14px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 0.85rem;
            font-weight: bold;
        }

        .btn-agregar {
            background-color: #1e1e1e;
            color: #c9a84c;
            border: 1px solid #c9a84c;
            margin-top: 6px;
        }

        .btn-agregar:hover {
            background-color: #c9a84c;
            color: #0d0d0d;
        }

        .btn-eliminar {
            background-color: #2a1a1a;
            color: #cc4444;
            border: 1px solid #cc4444;
            padding: 8px 10px;
        }

        .btn-eliminar:hover {
            background-color: #cc4444;
            color: #fff;
        }

        .radio-group {
            display: flex;
            gap: 20px;
            margin-top: 4px;
        }

        .radio-group label {
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            color: #f0e6cc;
            font-size: 0.9rem;
            margin-bottom: 0;
        }

        input[type="radio"] {
            accent-color: #c9a84c;
            width: 16px;
            height: 16px;
            cursor: pointer;
        }

        .checkbox-label {
            display: flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
            color: #f0e6cc;
            font-size: 0.9rem;
            margin-bottom: 0;
        }

        input[type="checkbox"] {
            accent-color: #c9a84c;
            width: 16px;
            height: 16px;
            cursor: pointer;
            flex-shrink: 0;
        }

        .checkbox-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-top: 4px;
        }

        .autocomplete-wrapper {
            position: relative;
        }

        .autocomplete-dropdown {
            display: none;
            position: absolute;
            top: 100%;
            left: 0;
            right: 0;
            background-color: #1a1a1a;
            border: 1px solid #c9a84c;
            border-top: none;
            border-radius: 0 0 5px 5px;
            z-index: 100;
            max-height: 220px;
            overflow-y: auto;
        }

        .autocomplete-dropdown.abierto {
            display: block;
        }

        .autocomplete-item {
            padding: 10px 14px;
            font-size: 0.88rem;
            color: #f0e6cc;
            cursor: pointer;
            border-bottom: 1px solid #2a2a2a;
        }

        .autocomplete-item:last-child {
            border-bottom: none;
        }

        .autocomplete-item:hover,
        .autocomplete-item.seleccionado {
            background-color: #2a2210;
            color: #c9a84c;
        }

        .autocomplete-item .lugar-nombre {
            font-weight: 600;
        }

        .autocomplete-item .lugar-detalle {
            font-size: 0.78rem;
            color: #666;
            margin-top: 2px;
        }
    </style>
</head>
<body>

<div class="container">

    <div class="header">
        <h1>&#9670; Transporte VIP</h1>
        <p>Solicitud de servicio exclusivo</p>
    </div>

    <form action="/procesar" method="post">

        <!-- SECCIÓN 1: DATOS DEL SOLICITANTE -->
        <div class="seccion">
            <h2>1. Datos del Solicitante</h2>

            <!-- Nombre completo -->
            <div class="form-group">
                <label for="nombreCompleto">
                    Nombre completo <span class="required">*</span>
                </label>
                <input
                    type="text"
                    id="nombreCompleto"
                    name="nombreCompleto"
                    placeholder="Ej: Juan Carlos Martínez"
                    required
                    maxlength="100"
                />
            </div>

            <!-- Teléfono / Celular con código de país -->
            <div class="form-group">
                <label for="telefono">
                    Teléfono / Celular <span class="required">*</span>
                </label>
                <div class="input-tel">
                    <select id="codigoPais" name="codigoPais">
                        <option value="+57">🇨🇴 +57 Colombia</option>
                        <option value="+1">🇺🇸 +1 EE.UU.</option>
                        <option value="+52">🇲🇽 +52 México</option>
                        <option value="+34">🇪🇸 +34 España</option>
                        <option value="+55">🇧🇷 +55 Brasil</option>
                        <option value="+54">🇦🇷 +54 Argentina</option>
                        <option value="+56">🇨🇱 +56 Chile</option>
                        <option value="+58">🇻🇪 +58 Venezuela</option>
                        <option value="+44">🇬🇧 +44 Reino Unido</option>
                        <option value="+49">🇩🇪 +49 Alemania</option>
                    </select>
                    <input
                        type="tel"
                        id="telefono"
                        name="telefono"
                        placeholder="300 123 4567"
                        required
                        maxlength="15"
                        pattern="[0-9\s\-]+"
                    />
                </div>
                <p class="nota">Solo números. Sin el código de país.</p>
            </div>

            <!-- Correo electrónico -->
            <div class="form-group">
                <label for="correo">
                    Correo electrónico <span class="required">*</span>
                </label>
                <input
                    type="email"
                    id="correo"
                    name="correo"
                    placeholder="ejemplo@correo.com"
                    required
                    maxlength="150"
                />
            </div>

            <!-- Empresa u organización -->
            <div class="form-group">
                <label for="empresa">
                    Empresa u organización
                    <span style="color:#555; font-style:italic;">(opcional)</span>
                </label>
                <input
                    type="text"
                    id="empresa"
                    name="empresa"
                    placeholder="Ej: Corporación XYZ S.A.S."
                    maxlength="100"
                />
                <p class="nota">Para cuentas corporativas o facturación a empresa.</p>
            </div>

            <!-- Documento de identidad -->
            <div class="form-group">
                <label for="tipoDocumento">Tipo de documento</label>
                <select id="tipoDocumento" name="tipoDocumento">
                    <option value="">-- Seleccione --</option>
                    <option value="CC">Cédula de Ciudadanía (CC)</option>
                    <option value="CE">Cédula de Extranjería (CE)</option>
                    <option value="PA">Pasaporte (PA)</option>
                    <option value="NIT">NIT</option>
                    <option value="TI">Tarjeta de Identidad (TI)</option>
                    <option value="PEP">PEP (Permiso Especial de Permanencia)</option>
                </select>
            </div>

            <div class="form-group">
                <label for="numeroDocumento">Número de documento</label>
                <input
                    type="text"
                    id="numeroDocumento"
                    name="numeroDocumento"
                    placeholder="Ej: 1020304050"
                    maxlength="20"
                />
            </div>

        </div>
        <!-- FIN SECCIÓN 1 -->

        <!-- SECCIÓN 2: DETALLES DEL SERVICIO -->
        <div class="seccion">
            <h2>2. Detalles del Servicio</h2>

            <!-- Tipo de servicio -->
            <div class="form-group">
                <label for="tipoServicio">Tipo de servicio <span class="required">*</span></label>
                <select id="tipoServicio" name="tipoServicio" required onchange="manejarTipoServicio()">
                    <option value="">-- Seleccione el tipo de servicio --</option>
                    <option value="aeropuerto">Traslado al aeropuerto</option>
                    <option value="horas">Por horas / Disposición</option>
                    <option value="punto_punto">Punto a punto</option>
                    <option value="ciudad_ciudad">Ciudad a ciudad</option>
                    <option value="evento">Evento</option>
                    <option value="boda">Boda</option>
                    <option value="otro">Otro</option>
                </select>
                <!-- Campo extra para "Otro" -->
                <div class="campo-condicional" id="grupoOtroServicio">
                    <div class="form-group" style="margin-bottom:0; margin-top:10px;">
                        <label for="otroServicio">Especifique el tipo de servicio <span class="required">*</span></label>
                        <input type="text" id="otroServicio" name="otroServicio"
                               placeholder="Ej: Paseo turístico, servicio fúnebre..." maxlength="100" />
                    </div>
                </div>
            </div>

            <!-- Fecha y hora de recogida -->
            <div class="form-row">
                <div class="form-group">
                    <label for="fechaServicio">Fecha del servicio <span class="required">*</span></label>
                    <input type="date" id="fechaServicio" name="fechaServicio" required />
                </div>
                <div class="form-group">
                    <label for="horaRecogida">Hora de recogida <span class="required">*</span></label>
                    <input type="time" id="horaRecogida" name="horaRecogida" required />
                </div>
            </div>

            <!-- Origen -->
            <div class="form-group">
                <label for="origen">Dirección / lugar de origen <span class="required">*</span></label>
                <div class="autocomplete-wrapper">
                    <input
                        type="text"
                        id="origen"
                        name="origen"
                        placeholder="Ej: Calle 100 # 15-20, Bogotá"
                        required
                        maxlength="200"
                        autocomplete="off"
                        oninput="buscarLugar('origen', 'dropdownOrigen')"
                        onkeydown="navegarDropdown(event, 'dropdownOrigen', 'origen')"
                    />
                    <div class="autocomplete-dropdown" id="dropdownOrigen"></div>
                </div>
            </div>

            <!-- Destino (se oculta si es "por horas") -->
            <div class="form-group" id="grupoDestino">
                <label for="destino">Dirección / lugar de destino <span class="required" id="destinoRequerido">*</span><span id="destinoOpcional" style="display:none; color:#555; font-style:italic;"> (opcional)</span></label>
                <div class="autocomplete-wrapper">
                    <input
                        type="text"
                        id="destino"
                        name="destino"
                        placeholder="Ej: Aeropuerto El Dorado, Terminal 1"
                        maxlength="200"
                        autocomplete="off"
                        oninput="buscarLugar('destino', 'dropdownDestino')"
                        onkeydown="navegarDropdown(event, 'dropdownDestino', 'destino')"
                    />
                    <div class="autocomplete-dropdown" id="dropdownDestino"></div>
                </div>
            </div>

            <!-- Duración estimada (solo si es "por horas") -->
            <div class="campo-condicional" id="grupoDuracion">
                <div class="form-group" style="margin-bottom:0;">
                    <label for="duracionHoras">Duración estimada (horas) <span class="required">*</span></label>
                    <input
                        type="number"
                        id="duracionHoras"
                        name="duracionHoras"
                        placeholder="Ej: 4"
                        min="1"
                        max="24"
                    />
                    <p class="nota">Indique cuántas horas necesita el vehículo a disposición.</p>
                </div>
            </div>

            <!-- Solo ida / Ida y vuelta -->
            <div class="form-group">
                <label>Tipo de trayecto <span class="required">*</span></label>
                <div class="radio-group">
                    <label>
                        <input type="radio" name="trayecto" value="ida" checked onchange="manejarTrayecto()" />
                        Solo ida
                    </label>
                    <label>
                        <input type="radio" name="trayecto" value="ida_vuelta" onchange="manejarTrayecto()" />
                        Ida y vuelta
                    </label>
                </div>
            </div>

            <!-- Fecha y hora de regreso (condicional: ida y vuelta) -->
            <div class="campo-condicional" id="grupoRegreso">
                <div class="form-row">
                    <div class="form-group">
                        <label for="fechaRegreso">Fecha de regreso <span class="required">*</span></label>
                        <input type="date" id="fechaRegreso" name="fechaRegreso" />
                    </div>
                    <div class="form-group">
                        <label for="horaRegreso">Hora de regreso <span class="required">*</span></label>
                        <input type="time" id="horaRegreso" name="horaRegreso" />
                    </div>
                </div>
            </div>

            <!-- Paradas intermedias -->
            <div class="form-group">
                <label>Paradas intermedias <span style="color:#555; font-style:italic;">(opcional)</span></label>
                <div id="listaParadas"></div>
                <button type="button" class="btn-agregar" onclick="agregarParada()">+ Agregar parada</button>
                <p class="nota">Puede agregar múltiples paradas en ruta.</p>
            </div>

        </div>
        <!-- FIN SECCIÓN 2 -->


        <!-- SECCIÓN 3: PASAJEROS Y EQUIPAJE -->
        <div class="seccion">
            <h2>3. Pasajeros y Equipaje</h2>

            <!-- Número de pasajeros -->
            <div class="form-group">
                <label for="numPasajeros">Número de pasajeros <span class="required">*</span></label>
                <input
                    type="number"
                    id="numPasajeros"
                    name="numPasajeros"
                    min="1"
                    max="20"
                    value="1"
                    required
                    autocomplete="off"
                />
            </div>

            <!-- ¿El solicitante es el mismo pasajero? -->
            <div class="form-group">
                <label class="checkbox-label">
                    <input type="checkbox" id="mismoSolicitante" name="mismoSolicitante"
                           value="si" checked onchange="manejarMismoSolicitante()" />
                    ¿El solicitante es el mismo pasajero VIP?
                </label>
            </div>

            <!-- Nombre del pasajero VIP (condicional) -->
            <div class="campo-condicional" id="grupoNombreVip">
                <div class="form-group" style="margin-bottom:0;">
                    <label for="nombreVip">Nombre del pasajero principal / VIP <span class="required">*</span></label>
                    <input
                        type="text"
                        id="nombreVip"
                        name="nombreVip"
                        placeholder="Ej: Dr. Carlos Mendoza"
                        maxlength="100"
                        autocomplete="off"
                    />
                </div>
            </div>

            <!-- Equipaje -->
            <div class="form-group">
                <label>Cantidad y tipo de equipaje <span style="color:#555; font-style:italic;">(opcional)</span></label>
                <div class="form-row">
                    <div class="form-group" style="margin-bottom:0;">
                        <label for="maletasGrandes" style="font-size:0.78rem; color:#666;">Maletas grandes</label>
                        <input type="number" id="maletasGrandes" name="maletasGrandes"
                               min="0" max="20" value="0" autocomplete="off" />
                    </div>
                    <div class="form-group" style="margin-bottom:0;">
                        <label for="maletasMano" style="font-size:0.78rem; color:#666;">Equipaje de mano</label>
                        <input type="number" id="maletasMano" name="maletasMano"
                               min="0" max="20" value="0" autocomplete="off" />
                    </div>
                    <div class="form-group" style="margin-bottom:0;">
                        <label for="equipajeEspecial" style="font-size:0.78rem; color:#666;">Especial</label>
                        <input type="number" id="equipajeEspecial" name="equipajeEspecial"
                               min="0" max="20" value="0" autocomplete="off" />
                    </div>
                </div>
                <p class="nota">Equipaje especial: instrumentos, sillas de ruedas, equipo deportivo, etc.</p>
            </div>

            <!-- Silla para niños -->
            <div class="form-group">
                <label>Silla para niño / bebé <span style="color:#555; font-style:italic;">(opcional)</span></label>
                <div class="radio-group">
                    <label>
                        <input type="radio" name="sillaNino" value="no" checked onchange="manejarSillaNino()" />
                        No requiere
                    </label>
                    <label>
                        <input type="radio" name="sillaNino" value="si" onchange="manejarSillaNino()" />
                        Sí requiere
                    </label>
                </div>
            </div>

            <!-- Detalle silla niño (condicional) -->
            <div class="campo-condicional" id="grupoSillaNino">
                <div class="form-row">
                    <div class="form-group" style="margin-bottom:0;">
                        <label for="cantidadSillas">Cantidad de sillas</label>
                        <input type="number" id="cantidadSillas" name="cantidadSillas"
                               min="1" max="5" value="1" autocomplete="off" />
                    </div>
                    <div class="form-group" style="margin-bottom:0;">
                        <label for="edadNino">Edad del niño (años)</label>
                        <input type="number" id="edadNino" name="edadNino"
                               min="0" max="12" placeholder="Ej: 2" autocomplete="off" />
                    </div>
                </div>
            </div>

            <!-- Necesidades de accesibilidad -->
            <div class="form-group">
                <label>Necesidades de accesibilidad <span style="color:#555; font-style:italic;">(opcional)</span></label>
                <div class="radio-group">
                    <label>
                        <input type="radio" name="accesibilidad" value="no" checked onchange="manejarAccesibilidad()" />
                        No requiere
                    </label>
                    <label>
                        <input type="radio" name="accesibilidad" value="si" onchange="manejarAccesibilidad()" />
                        Sí requiere
                    </label>
                </div>
            </div>

            <!-- Detalle accesibilidad (condicional) -->
            <div class="campo-condicional" id="grupoAccesibilidad">
                <div class="form-group" style="margin-bottom:0;">
                    <label for="detalleAccesibilidad">Describa la necesidad</label>
                    <input
                        type="text"
                        id="detalleAccesibilidad"
                        name="detalleAccesibilidad"
                        placeholder="Ej: Silla de ruedas, rampa de acceso..."
                        maxlength="200"
                        autocomplete="off"
                    />
                </div>
            </div>

        </div>
        <!-- FIN SECCIÓN 3 -->


        <!-- SECCIÓN 4: VEHÍCULO -->
        <div class="seccion">
            <h2>4. Vehículo</h2>

            <!-- Categoría del vehículo -->
            <div class="form-group">
                <label for="categoriaVehiculo">Categoría del vehículo <span class="required">*</span></label>
                <select id="categoriaVehiculo" name="categoriaVehiculo" required>
                    <option value="">-- Seleccione una categoría --</option>
                    <option value="sedan">Sedán ejecutivo</option>
                    <option value="suv">SUV de lujo</option>
                    <option value="van">Van / Sprinter</option>
                    <option value="limosina">Limosina</option>
                    <option value="blindado">Vehículo blindado</option>
                </select>
            </div>

            <!-- Capacidad requerida -->
            <div class="form-group">
                <label for="capacidadRequerida">Capacidad requerida</label>
                <div style="display:flex; align-items:center; gap:12px; margin-bottom:8px;">
                    <input
                        type="number"
                        id="capacidadRequerida"
                        name="capacidadRequerida"
                        min="1"
                        max="20"
                        autocomplete="off"
                        readonly
                        style="width:100px; background-color:#0d0d0d; color:#888;"
                    />
                    <label class="checkbox-label" style="margin-bottom:0;">
                        <input type="checkbox" id="editarCapacidad" onchange="manejarCapacidad()" />
                        Modificar manualmente
                    </label>
                </div>
                <p class="nota">Se deriva automáticamente del número de pasajeros ingresado.</p>
            </div>

            <!-- Marca o color preferido -->
            <div class="form-row">
                <div class="form-group">
                    <label for="marcaPreferida">Marca preferida
                        <span style="color:#555; font-style:italic;">(opcional)</span>
                    </label>
                    <input
                        type="text"
                        id="marcaPreferida"
                        name="marcaPreferida"
                        placeholder="Ej: Mercedes-Benz, BMW..."
                        maxlength="50"
                        autocomplete="off"
                    />
                </div>
                <div class="form-group">
                    <label for="colorPreferido">Color preferido
                        <span style="color:#555; font-style:italic;">(opcional)</span>
                    </label>
                    <input
                        type="text"
                        id="colorPreferido"
                        name="colorPreferido"
                        placeholder="Ej: Negro, Blanco..."
                        maxlength="30"
                        autocomplete="off"
                    />
                </div>
            </div>

            <!-- Características deseadas -->
            <div class="form-group">
                <label>Características deseadas <span style="color:#555; font-style:italic;">(opcional)</span></label>
                <div class="checkbox-grid">
                    <label class="checkbox-label">
                        <input type="checkbox" name="caracteristicas" value="wifi" autocomplete="off" />
                        WiFi a bordo
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="caracteristicas" value="bebidas" autocomplete="off" />
                        Bebidas incluidas
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="caracteristicas" value="cuero" autocomplete="off" />
                        Asientos de cuero
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="caracteristicas" value="divisor" autocomplete="off" />
                        Divisor de privacidad
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="caracteristicas" value="cargador" autocomplete="off" />
                        Cargador USB / inalámbrico
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="caracteristicas" value="pantalla" autocomplete="off" />
                        Pantalla multimedia
                    </label>
                </div>
            </div>

        </div>
        <!-- FIN SECCIÓN 4 -->


        <!-- SECCIÓN 5: DATOS DE VUELO -->
        <div class="seccion" id="seccionVuelo" style="display:none;">
            <h2>5. Datos de Vuelo</h2>
            <p class="nota" style="margin-bottom:20px;">Esta sección aplica únicamente para traslados al aeropuerto.</p>

            <!-- Número de vuelo y aerolínea -->
            <div class="form-row">
                <div class="form-group">
                    <label for="numeroVuelo">Número de vuelo</label>
                    <input
                        type="text"
                        id="numeroVuelo"
                        name="numeroVuelo"
                        placeholder="Ej: AV204"
                        maxlength="10"
                        autocomplete="off"
                    />
                </div>
                <div class="form-group">
                    <label for="aerolinea">Aerolínea</label>
                    <input
                        type="text"
                        id="aerolinea"
                        name="aerolinea"
                        placeholder="Ej: Avianca, LATAM..."
                        maxlength="50"
                        autocomplete="off"
                    />
                </div>
            </div>

            <!-- Hora de llegada o salida -->
            <div class="form-row">
                <div class="form-group">
                    <label for="tipoVuelo">Tipo de vuelo</label>
                    <select id="tipoVuelo" name="tipoVuelo">
                        <option value="">-- Seleccione --</option>
                        <option value="llegada">Llegada</option>
                        <option value="salida">Salida</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="horaVuelo">Hora de llegada / salida</label>
                    <input type="time" id="horaVuelo" name="horaVuelo" />
                </div>
            </div>

            <!-- Meet & Greet -->
            <div class="form-group">
                <label>Servicio de recepción "Meet &amp; Greet"</label>
                <div class="radio-group">
                    <label>
                        <input type="radio" name="meetGreet" value="no" checked onchange="manejarMeetGreet()" />
                        No requiere
                    </label>
                    <label>
                        <input type="radio" name="meetGreet" value="si" onchange="manejarMeetGreet()" />
                        Sí requiere
                    </label>
                </div>
            </div>

            <!-- Nombre para el cartel (condicional) -->
            <div class="campo-condicional" id="grupoCartel">
                <div class="form-group" style="margin-bottom:0;">
                    <label for="nombreCartel">Nombre para el cartel de bienvenida <span class="required">*</span></label>
                    <input
                        type="text"
                        id="nombreCartel"
                        name="nombreCartel"
                        placeholder="Ej: Sr. Martínez / Empresa XYZ"
                        maxlength="100"
                        autocomplete="off"
                    />
                </div>
            </div>

        </div>
        <!-- FIN SECCIÓN 5 -->


        <!-- SECCIÓN 6: REQUERIMIENTOS ESPECIALES / EXPERIENCIA VIP -->
        <div class="seccion">
            <h2>6. Requerimientos Especiales / Experiencia VIP</h2>

            <!-- Conductor bilingüe -->
            <div class="form-group">
                <label>Conductor bilingüe <span style="color:#555; font-style:italic;">(opcional)</span></label>
                <div class="radio-group">
                    <label>
                        <input type="radio" name="conductorBilingue" value="no" checked onchange="manejarBilingue()" />
                        No requiere
                    </label>
                    <label>
                        <input type="radio" name="conductorBilingue" value="si" onchange="manejarBilingue()" />
                        Sí requiere
                    </label>
                </div>
            </div>

            <!-- Idioma preferido (condicional) -->
            <div class="campo-condicional" id="grupoIdioma">
                <div class="form-group" style="margin-bottom:0;">
                    <label for="idiomaPreferido">Idioma preferido</label>
                    <select id="idiomaPreferido" name="idiomaPreferido" onchange="manejarOtroIdioma()">
                        <option value="">-- Seleccione --</option>
                        <option value="ingles">Inglés</option>
                        <option value="frances">Francés</option>
                        <option value="portugues">Portugués</option>
                        <option value="aleman">Alemán</option>
                        <option value="italiano">Italiano</option>
                        <option value="mandarin">Mandarín</option>
                        <option value="otro">Otro</option>
                    </select>
                    <div class="campo-condicional" id="grupoOtroIdioma" style="margin-top:10px;">
                        <input
                            type="text"
                            id="otroIdioma"
                            name="otroIdioma"
                            placeholder="Ej: Árabe, Japonés..."
                            maxlength="50"
                            autocomplete="off"
                        />
                    </div>
                </div>
            </div>

            <!-- Servicio de seguridad -->
            <div class="form-group">
                <label>Servicio de seguridad / escolta <span style="color:#555; font-style:italic;">(opcional)</span></label>
                <div class="radio-group">
                    <label>
                        <input type="radio" name="seguridad" value="no" checked />
                        No requiere
                    </label>
                    <label>
                        <input type="radio" name="seguridad" value="si" />
                        Sí requiere
                    </label>
                </div>
            </div>

            <!-- Amenidades a bordo -->
            <div class="form-group">
                <label>Amenidades a bordo <span style="color:#555; font-style:italic;">(opcional)</span></label>
                <div class="checkbox-grid">
                    <label class="checkbox-label">
                        <input type="checkbox" name="amenidades" value="agua" autocomplete="off" />
                        Agua mineral
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="amenidades" value="champana" autocomplete="off" />
                        Champaña
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="amenidades" value="snacks" autocomplete="off" />
                        Snacks
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="amenidades" value="prensa" autocomplete="off" />
                        Prensa / revistas
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="amenidades" value="flores" autocomplete="off" />
                        Flores
                    </label>
                    <label class="checkbox-label">
                        <input type="checkbox" name="amenidades" value="toallas" autocomplete="off" />
                        Toallas húmedas
                    </label>
                </div>
            </div>

            <!-- Preferencias de música y temperatura -->
            <div class="form-row">
                <div class="form-group">
                    <label for="preferenciaMusica">Preferencia musical <span style="color:#555; font-style:italic;">(opcional)</span></label>
                    <select id="preferenciaMusica" name="preferenciaMusica">
                        <option value="">-- Sin preferencia --</option>
                        <option value="clasica">Música clásica</option>
                        <option value="jazz">Jazz</option>
                        <option value="lounge">Lounge / Ambient</option>
                        <option value="pop">Pop</option>
                        <option value="sin_musica">Sin música</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="temperaturaAC">Temperatura del A/C (°C) <span style="color:#555; font-style:italic;">(opcional)</span></label>
                    <input
                        type="number"
                        id="temperaturaAC"
                        name="temperaturaAC"
                        min="16"
                        max="28"
                        placeholder="Ej: 20"
                        autocomplete="off"
                    />
                </div>
            </div>

            <!-- Notas especiales -->
            <div class="form-group">
                <label for="notasEspeciales">Notas o instrucciones especiales <span style="color:#555; font-style:italic;">(opcional)</span></label>
                <textarea
                    id="notasEspeciales"
                    name="notasEspeciales"
                    rows="4"
                    placeholder="Indique cualquier requerimiento adicional, preferencias o instrucciones para el conductor..."
                    maxlength="500"
                    autocomplete="off"
                ></textarea>
                <p class="nota">Máximo 500 caracteres.</p>
            </div>

        </div>
        <!-- FIN SECCIÓN 6 -->


        <!-- SECCIÓN 7: PAGO Y FACTURACIÓN -->
        <div class="seccion">
            <h2>7. Pago y Facturación</h2>

            <!-- Método de pago -->
            <div class="form-group">
                <label for="metodoPago">Método de pago <span class="required">*</span></label>
                <select id="metodoPago" name="metodoPago" required onchange="manejarMetodoPago()">
                    <option value="">-- Seleccione --</option>
                    <option value="tarjeta">Tarjeta de crédito / débito</option>
                    <option value="transferencia">Transferencia bancaria</option>
                    <option value="efectivo">Efectivo</option>
                    <option value="corporativo">Cuenta corporativa / Crédito</option>
                </select>
            </div>

            <!-- Datos de facturación (condicional: no efectivo) -->
            <div class="campo-condicional" id="grupoFacturacion">
                <div class="form-group">
                    <label for="razonSocial">Razón social</label>
                    <input type="text" id="razonSocial" name="razonSocial"
                           placeholder="Ej: Corporación XYZ S.A.S." maxlength="100" autocomplete="off" />
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="nitFiscal">NIT / Identificación fiscal</label>
                        <input type="text" id="nitFiscal" name="nitFiscal"
                               placeholder="Ej: 900123456-7" maxlength="20" autocomplete="off" />
                    </div>
                    <div class="form-group">
                        <label for="direccionFacturacion">Dirección de facturación</label>
                        <input type="text" id="direccionFacturacion" name="direccionFacturacion"
                               placeholder="Ej: Calle 72 # 10-34, Bogotá" maxlength="150" autocomplete="off" />
                    </div>
                </div>
            </div>

            <!-- Centro de costos (condicional: corporativo) -->
            <div class="campo-condicional" id="grupoCentroCostos">
                <div class="form-group" style="margin-bottom:0;">
                    <label for="centroCostos">Centro de costos / Código de cuenta corporativa
                        <span style="color:#555; font-style:italic;">(opcional)</span>
                    </label>
                    <input type="text" id="centroCostos" name="centroCostos"
                           placeholder="Ej: CC-2024-GERENCIA" maxlength="50" autocomplete="off" />
                </div>
            </div>

            <!-- Código promocional -->
            <div class="form-group">
                <label for="codigoPromo">Código promocional o cupón
                    <span style="color:#555; font-style:italic;">(opcional)</span>
                </label>
                <input type="text" id="codigoPromo" name="codigoPromo"
                       placeholder="Ej: VIP2024" maxlength="30" autocomplete="off" />
            </div>

        </div>
        <!-- FIN SECCIÓN 7 -->


        <!-- SECCIÓN 8: CONFIRMACIÓN -->
        <div class="seccion">
            <h2>8. Confirmación</h2>

            <!-- Términos y condiciones -->
            <div class="form-group">
                <label class="checkbox-label">
                    <input type="checkbox" name="aceptaTerminos" value="si" required autocomplete="off" />
                    <span>Acepto los <a href="#" style="color:#c9a84c;">términos y condiciones</a> del servicio <span class="required">*</span></span>
                </label>
            </div>

            <!-- Tratamiento de datos personales -->
            <div class="form-group">
                <label class="checkbox-label">
                    <input type="checkbox" name="aceptaDatos" value="si" required autocomplete="off" />
                    <span>Autorizo el tratamiento de mis datos personales conforme a la
                    <a href="#" style="color:#c9a84c;">Ley 1581 de 2012</a> (Habeas Data) <span class="required">*</span></span>
                </label>
            </div>

            <!-- Política de cancelación -->
            <div class="form-group">
                <label class="checkbox-label">
                    <input type="checkbox" name="aceptaCancelacion" value="si" required autocomplete="off" />
                    <span>Acepto la <a href="#" style="color:#c9a84c;">política de cancelación</a> del servicio <span class="required">*</span></span>
                </label>
            </div>

            <p class="nota" style="margin-top:10px;">
                Los campos marcados con <span style="color:#c9a84c;">*</span> son obligatorios para procesar su solicitud.
            </p>

        </div>
        <!-- FIN SECCIÓN 8 -->

        <button type="submit" class="btn-submit">Enviar solicitud &#9670;</button>

    </form>

</div>

<script>
    // Contador de paradas para nombres únicos
    var contadorParadas = 0;

    function manejarTipoServicio() {
        var tipo = document.getElementById('tipoServicio').value;
        var grupoDestino = document.getElementById('grupoDestino');
        var grupoDuracion = document.getElementById('grupoDuracion');
        var grupoOtro = document.getElementById('grupoOtroServicio');
        var inputDestino = document.getElementById('destino');
        var inputOtro = document.getElementById('otroServicio');

        // Destino vs duración
        if (tipo === 'horas') {
            // Por horas: destino es opcional
            inputDestino.removeAttribute('required');
            document.getElementById('destinoRequerido').style.display = 'none';
            document.getElementById('destinoOpcional').style.display = 'inline';
            grupoDuracion.classList.add('visible');
        } else {
            // Otros: destino es requerido
            inputDestino.setAttribute('required', 'required');
            document.getElementById('destinoRequerido').style.display = 'inline';
            document.getElementById('destinoOpcional').style.display = 'none';
            grupoDuracion.classList.remove('visible');
        }

        // Campo "Otro"
        if (tipo === 'otro') {
            grupoOtro.classList.add('visible');
            inputOtro.setAttribute('required', 'required');
        } else {
            grupoOtro.classList.remove('visible');
            inputOtro.removeAttribute('required');
        }
    }

    function manejarTrayecto() {
        var idaVuelta = document.querySelector('input[name="trayecto"]:checked').value;
        var grupoRegreso = document.getElementById('grupoRegreso');

        if (idaVuelta === 'ida_vuelta') {
            grupoRegreso.classList.add('visible');
            document.getElementById('fechaRegreso').setAttribute('required', 'required');
            document.getElementById('horaRegreso').setAttribute('required', 'required');
        } else {
            grupoRegreso.classList.remove('visible');
            document.getElementById('fechaRegreso').removeAttribute('required');
            document.getElementById('horaRegreso').removeAttribute('required');
        }
    }

    function agregarParada() {
        contadorParadas++;
        var lista = document.getElementById('listaParadas');
        var div = document.createElement('div');
        div.className = 'parada-item';
        div.id = 'parada_' + contadorParadas;
        div.innerHTML =
            '<input type="text" name="parada_' + contadorParadas + '" placeholder="Ej: Hotel Tequendama, Bogotá" maxlength="200" />' +
            '<button type="button" class="btn-eliminar" onclick="eliminarParada(' + contadorParadas + ')">✕</button>';
        lista.appendChild(div);
    }

    function eliminarParada(id) {
        var el = document.getElementById('parada_' + id);
        if (el) el.parentNode.removeChild(el);
    }

    // Establecer fecha mínima como hoy
    var hoy = new Date().toISOString().split('T')[0];
    document.getElementById('fechaServicio').setAttribute('min', hoy);
    document.getElementById('fechaRegreso').setAttribute('min', hoy);

    // ── SECCIÓN 7 ──
    function manejarMetodoPago() {
        var val = document.getElementById('metodoPago').value;
        var grupoFacturacion = document.getElementById('grupoFacturacion');
        var grupoCentroCostos = document.getElementById('grupoCentroCostos');

        // Mostrar facturación si no es efectivo
        if (val && val !== 'efectivo') {
            grupoFacturacion.classList.add('visible');
        } else {
            grupoFacturacion.classList.remove('visible');
        }

        // Centro de costos solo si es corporativo
        if (val === 'corporativo') {
            grupoCentroCostos.classList.add('visible');
        } else {
            grupoCentroCostos.classList.remove('visible');
            document.getElementById('centroCostos').value = '';
        }
    }

    // ── SECCIÓN 6 ──
    function manejarOtroIdioma() {
        var val = document.getElementById('idiomaPreferido').value;
        var grupo = document.getElementById('grupoOtroIdioma');
        var input = document.getElementById('otroIdioma');
        if (val === 'otro') {
            grupo.classList.add('visible');
            input.setAttribute('required', 'required');
        } else {
            grupo.classList.remove('visible');
            input.removeAttribute('required');
            input.value = '';
        }
    }

    function manejarBilingue() {
        var val = document.querySelector('input[name="conductorBilingue"]:checked').value;
        var grupo = document.getElementById('grupoIdioma');
        if (val === 'si') {
            grupo.classList.add('visible');
        } else {
            grupo.classList.remove('visible');
            document.getElementById('idiomaPreferido').value = '';
        }
    }

    // ── SECCIÓN 5: MOSTRAR SOLO SI ES AEROPUERTO ──
    // La función manejarTipoServicio ya existe, la extendemos al final del script
    // con un listener adicional
    document.addEventListener('DOMContentLoaded', function() {
        document.getElementById('tipoServicio').addEventListener('change', function() {
            var seccionVuelo = document.getElementById('seccionVuelo');
            if (this.value === 'aeropuerto') {
                seccionVuelo.style.display = 'block';
            } else {
                seccionVuelo.style.display = 'none';
                // Limpiar campos al ocultar
                document.getElementById('numeroVuelo').value = '';
                document.getElementById('aerolinea').value = '';
                document.getElementById('horaVuelo').value = '';
                document.getElementById('tipoVuelo').value = '';
                document.querySelector('input[name="meetGreet"][value="no"]').checked = true;
                document.getElementById('grupoCartel').classList.remove('visible');
            }
        });
    });

    function manejarMeetGreet() {
        var val = document.querySelector('input[name="meetGreet"]:checked').value;
        var grupo = document.getElementById('grupoCartel');
        var input = document.getElementById('nombreCartel');
        if (val === 'si') {
            grupo.classList.add('visible');
            input.setAttribute('required', 'required');
        } else {
            grupo.classList.remove('visible');
            input.removeAttribute('required');
        }
    }

    // ── CAPACIDAD DERIVADA DE PASAJEROS ──
    document.getElementById('numPasajeros').addEventListener('input', function() {
        if (!document.getElementById('editarCapacidad').checked) {
            document.getElementById('capacidadRequerida').value = this.value;
        }
    });

    function manejarCapacidad() {
        var editar = document.getElementById('editarCapacidad').checked;
        var campo = document.getElementById('capacidadRequerida');
        if (editar) {
            campo.removeAttribute('readonly');
            campo.style.backgroundColor = '#111';
            campo.style.color = '#f0e6cc';
        } else {
            campo.setAttribute('readonly', 'readonly');
            campo.style.backgroundColor = '#0d0d0d';
            campo.style.color = '#888';
            campo.value = document.getElementById('numPasajeros').value;
        }
    }

    // Inicializar capacidad con el valor por defecto de pasajeros
    window.addEventListener('DOMContentLoaded', function() {
        document.getElementById('capacidadRequerida').value =
            document.getElementById('numPasajeros').value;
    });

    // ── AUTOCOMPLETADO GEOAPIFY ──
    var GEOAPIFY_KEY = '703fe3d6909d40f182ea23685c0a4714';
    var timeouts = {};
    var indiceActivo = {};

    function buscarLugar(inputId, dropdownId) {
        var input = document.getElementById(inputId);
        var dropdown = document.getElementById(dropdownId);
        var texto = input.value.trim();

        if (timeouts[inputId]) clearTimeout(timeouts[inputId]);

        if (texto.length < 3) {
            cerrarDropdown(dropdown);
            return;
        }

        timeouts[inputId] = setTimeout(function() {
            var url = 'https://api.geoapify.com/v1/geocode/autocomplete'
                    + '?text=' + encodeURIComponent(texto)
                    + '&lang=es&limit=5&apiKey=' + GEOAPIFY_KEY;

            fetch(url)
                .then(function(res) { return res.json(); })
                .then(function(data) {
                    mostrarSugerencias(data.features || [], dropdown, inputId);
                })
                .catch(function() { cerrarDropdown(dropdown); });
        }, 300);
    }

    function mostrarSugerencias(features, dropdown, inputId) {
        dropdown.innerHTML = '';
        indiceActivo[inputId] = -1;

        if (features.length === 0) {
            cerrarDropdown(dropdown);
            return;
        }

        features.forEach(function(feature, i) {
            var props = feature.properties;
            var nombre = props.name || props.street || props.formatted || '';
            var detalle = props.formatted || '';

            var item = document.createElement('div');
            item.className = 'autocomplete-item';
            item.innerHTML =
                '<div class="lugar-nombre">' + nombre + '</div>' +
                '<div class="lugar-detalle">' + detalle + '</div>';

            item.addEventListener('mousedown', function(e) {
                e.preventDefault();
                document.getElementById(inputId).value = props.formatted || nombre;
                cerrarDropdown(dropdown);
            });

            dropdown.appendChild(item);
        });

        dropdown.classList.add('abierto');
    }

    function navegarDropdown(e, dropdownId, inputId) {
        var dropdown = document.getElementById(dropdownId);
        var items = dropdown.querySelectorAll('.autocomplete-item');
        if (!items.length) return;

        if (e.key === 'ArrowDown') {
            e.preventDefault();
            indiceActivo[inputId] = Math.min((indiceActivo[inputId] || -1) + 1, items.length - 1);
        } else if (e.key === 'ArrowUp') {
            e.preventDefault();
            indiceActivo[inputId] = Math.max((indiceActivo[inputId] || 0) - 1, 0);
        } else if (e.key === 'Enter') {
            e.preventDefault();
            if (indiceActivo[inputId] >= 0) {
                items[indiceActivo[inputId]].dispatchEvent(new Event('mousedown'));
            }
            return;
        } else if (e.key === 'Escape') {
            cerrarDropdown(dropdown);
            return;
        }

        items.forEach(function(item, i) {
            item.classList.toggle('seleccionado', i === indiceActivo[inputId]);
        });
    }

    function cerrarDropdown(dropdown) {
        dropdown.innerHTML = '';
        dropdown.classList.remove('abierto');
    }

    // Cerrar dropdowns al hacer click fuera
    document.addEventListener('click', function(e) {
        ['dropdownOrigen', 'dropdownDestino'].forEach(function(id) {
            var dd = document.getElementById(id);
            if (dd && !dd.contains(e.target)) cerrarDropdown(dd);
        });
    });

    // ── SECCIÓN 3 ──
    function manejarMismoSolicitante() {
        var checked = document.getElementById('mismoSolicitante').checked;
        var grupo = document.getElementById('grupoNombreVip');
        var input = document.getElementById('nombreVip');
        if (checked) {
            grupo.classList.remove('visible');
            input.removeAttribute('required');
        } else {
            grupo.classList.add('visible');
            input.setAttribute('required', 'required');
        }
    }

    function manejarSillaNino() {
        var val = document.querySelector('input[name="sillaNino"]:checked').value;
        var grupo = document.getElementById('grupoSillaNino');
        if (val === 'si') {
            grupo.classList.add('visible');
        } else {
            grupo.classList.remove('visible');
        }
    }

    function manejarAccesibilidad() {
        var val = document.querySelector('input[name="accesibilidad"]:checked').value;
        var grupo = document.getElementById('grupoAccesibilidad');
        if (val === 'si') {
            grupo.classList.add('visible');
        } else {
            grupo.classList.remove('visible');
        }
    }
</script>

</body>
</html>
