package co.sena.cimm.adso.saludboyaca.servlet;

import co.sena.cimm.adso.saludboyaca.dao.CitaDAO;
import co.sena.cimm.adso.saludboyaca.dto.Notificacion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/notificaciones")
public class NotificacionesServlet extends HttpServlet {

    private final CitaDAO citaDAO = new CitaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Integer userId = (Integer) req.getSession().getAttribute("usuarioId");
        if (userId == null) { resp.sendRedirect(req.getContextPath() + "/login"); return; }

        // Cargar TODAS las notificaciones (no solo sin leer)
        List<Notificacion> todas = citaDAO.listarTodasNotificaciones(userId);
        req.setAttribute("notificaciones", todas);
        req.getRequestDispatcher("/views/notificaciones.jsp").forward(req, resp);
    }
}
