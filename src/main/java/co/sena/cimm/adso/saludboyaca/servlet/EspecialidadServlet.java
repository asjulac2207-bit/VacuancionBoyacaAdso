package co.sena.cimm.adso.saludboyaca.servlet;

import co.sena.cimm.adso.saludboyaca.dao.EspecialidadDAO;
import co.sena.cimm.adso.saludboyaca.dto.Especialidad;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/especialidades")
public class EspecialidadServlet extends HttpServlet {

    private final EspecialidadDAO dao = new EspecialidadDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String accion = req.getParameter("accion");
        if ("eliminar".equals(accion)) {
            String rol = (String) req.getSession().getAttribute("usuarioRol");
            if ("ADMIN".equals(rol)) {
                dao.eliminar(Integer.parseInt(req.getParameter("id")));
            }
            resp.sendRedirect(req.getContextPath() + "/especialidades?ok=1");
            return;
        }
        req.setAttribute("especialidades", dao.listarTodas());
        req.getRequestDispatcher("/views/especialidades.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String rol = (String) req.getSession().getAttribute("usuarioRol");
        if (!"ADMIN".equals(rol)) { resp.sendRedirect(req.getContextPath() + "/dashboard"); return; }
        req.setCharacterEncoding("UTF-8");
        Especialidad e = new Especialidad();
        e.setNombre(req.getParameter("nombre"));
        e.setDescripcion(req.getParameter("descripcion"));
        e.setIcono(req.getParameter("icono"));
        dao.crear(e);
        resp.sendRedirect(req.getContextPath() + "/especialidades?ok=1");
    }
}
