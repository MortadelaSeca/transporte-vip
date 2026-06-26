package com.vip.transportevip.controller;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class SolicitudController {

    // Mostrar el formulario
    @GetMapping("/")
    public String mostrarFormulario() {
        return "solicitud-vip";
    }

    // Procesar el formulario
    @PostMapping("/procesar")
    public String procesarSolicitud(HttpServletRequest request, Model model) {

        // Sección 1
        model.addAttribute("nombreCompleto",   param(request, "nombreCompleto"));
        model.addAttribute("codigoPais",       param(request, "codigoPais"));
        model.addAttribute("telefono",         param(request, "telefono"));
        model.addAttribute("correo",           param(request, "correo"));
        model.addAttribute("empresa",          param(request, "empresa"));
        model.addAttribute("tipoDocumento",    param(request, "tipoDocumento"));
        model.addAttribute("numeroDocumento",  param(request, "numeroDocumento"));

        // Sección 2
        model.addAttribute("tipoServicio",     param(request, "tipoServicio"));
        model.addAttribute("otroServicio",     param(request, "otroServicio"));
        model.addAttribute("fechaServicio",    param(request, "fechaServicio"));
        model.addAttribute("horaRecogida",     param(request, "horaRecogida"));
        model.addAttribute("origen",           param(request, "origen"));
        model.addAttribute("destino",          param(request, "destino"));
        model.addAttribute("duracionHoras",    param(request, "duracionHoras"));
        model.addAttribute("trayecto",         param(request, "trayecto"));
        model.addAttribute("fechaRegreso",     param(request, "fechaRegreso"));
        model.addAttribute("horaRegreso",      param(request, "horaRegreso"));

        // Sección 3
        model.addAttribute("numPasajeros",         param(request, "numPasajeros"));
        model.addAttribute("mismoSolicitante",      param(request, "mismoSolicitante"));
        model.addAttribute("nombreVip",             param(request, "nombreVip"));
        model.addAttribute("maletasGrandes",        param(request, "maletasGrandes"));
        model.addAttribute("maletasMano",           param(request, "maletasMano"));
        model.addAttribute("equipajeEspecial",      param(request, "equipajeEspecial"));
        model.addAttribute("sillaNino",             param(request, "sillaNino"));
        model.addAttribute("cantidadSillas",        param(request, "cantidadSillas"));
        model.addAttribute("edadNino",              param(request, "edadNino"));
        model.addAttribute("accesibilidad",         param(request, "accesibilidad"));
        model.addAttribute("detalleAccesibilidad",  param(request, "detalleAccesibilidad"));

        // Sección 4
        model.addAttribute("categoriaVehiculo",    param(request, "categoriaVehiculo"));
        model.addAttribute("capacidadRequerida",   param(request, "capacidadRequerida"));
        model.addAttribute("marcaPreferida",       param(request, "marcaPreferida"));
        model.addAttribute("colorPreferido",       param(request, "colorPreferido"));
        model.addAttribute("caracteristicas",      request.getParameterValues("caracteristicas"));

        // Sección 5
        model.addAttribute("numeroVuelo",   param(request, "numeroVuelo"));
        model.addAttribute("aerolinea",     param(request, "aerolinea"));
        model.addAttribute("tipoVuelo",     param(request, "tipoVuelo"));
        model.addAttribute("horaVuelo",     param(request, "horaVuelo"));
        model.addAttribute("meetGreet",     param(request, "meetGreet"));
        model.addAttribute("nombreCartel",  param(request, "nombreCartel"));

        // Sección 6
        model.addAttribute("conductorBilingue",  param(request, "conductorBilingue"));
        model.addAttribute("idiomaPreferido",    param(request, "idiomaPreferido"));
        model.addAttribute("otroIdioma",         param(request, "otroIdioma"));
        model.addAttribute("seguridad",          param(request, "seguridad"));
        model.addAttribute("amenidades",         request.getParameterValues("amenidades"));
        model.addAttribute("preferenciaMusica",  param(request, "preferenciaMusica"));
        model.addAttribute("temperaturaAC",      param(request, "temperaturaAC"));
        model.addAttribute("notasEspeciales",    param(request, "notasEspeciales"));

        // Sección 7
        model.addAttribute("metodoPago",            param(request, "metodoPago"));
        model.addAttribute("razonSocial",           param(request, "razonSocial"));
        model.addAttribute("nitFiscal",             param(request, "nitFiscal"));
        model.addAttribute("direccionFacturacion",  param(request, "direccionFacturacion"));
        model.addAttribute("centroCostos",          param(request, "centroCostos"));
        model.addAttribute("codigoPromo",           param(request, "codigoPromo"));

        return "procesarSolicitud";
    }

    // Helper para evitar null
    private String param(HttpServletRequest request, String name) {
        String val = request.getParameter(name);
        return (val != null) ? val.trim() : "";
    }
}
