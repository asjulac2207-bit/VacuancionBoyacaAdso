package co.sena.cimm.adso.saludboyaca.servlet;

import co.sena.cimm.adso.saludboyaca.dao.HorarioDAO;
import co.sena.cimm.adso.saludboyaca.dao.UsuarioDAO;
import co.sena.cimm.adso.saludboyaca.dto.Horario;
import co.sena.cimm.adso.saludboyaca.dto.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

/**
 * HorarioServlet — Horarios médicos
 * ADMIN: CRUD completo
 * MEDICO/ENFERMERO/RECEPCIONISTA: solo lectura
 */
@WebServlet(name = "HorarioServlet", urlPatterns = {"/horarios", "/horarios/*"})
public class HorarioServlet extends HttpServlet {

    private final HorarioDAO horarioDAO = new HorarioDAO();
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        String rol = (String) session.getAttribute("usuarioRol");

        String accion = req.getParameter("accion");

        // ADMIN: eliminar horario
        if ("ADMIN".equals(rol) && "eliminar".equals(accion)) {
            int id = parseSafe(req.getParameter("id"));
            horarioDAO.eliminar(id);
            res.sendRedirect(req.getContextPath() + "/horarios?ok=eliminado");
            return;
        }

        List<Horario> horarios = new ArrayList<>();

        if ("MEDICO".equals(rol)) {
            int uid = (int) session.getAttribute("usuarioId");
            horarios = horarioDAO.listarPorMedico(uid);
        } else if ("ADMIN".equals(rol)) {
            horarios = horarioDAO.listarTodos();
        } else {
            // ENFERMERO, RECEPCIONISTA: todos los horarios
            List<Usuario> medicos = usuarioDAO.listarMedicos();
            for (Usuario m : medicos) horarios.addAll(horarioDAO.listarPorMedico(m.getId()));
        }

        req.setAttribute("horarios", horarios);
        req.setAttribute("medicos", horarioDAO.listarMedicos());
        req.getRequestDispatcher("/views/horarios/lista.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        String rol = (String) session.getAttribute("usuarioRol");
        if (!"ADMIN".equals(rol)) {
            res.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");

        Horario h = new Horario();
        h.setId(parseSafe(req.getParameter("id")));
        h.setIdMedico(parseSafe(req.getParameter("idMedico")));
        h.setDiaSemana(parseSafe(req.getParameter("diaSemana")));
        h.setHoraInicio(LocalTime.parse(req.getParameter("horaInicio")));
        h.setHoraFin(LocalTime.parse(req.getParameter("horaFin")));
        h.setMaxCitas(parseSafe(req.getParameter("maxCitas")));

        if ("crear".equals(accion)) {
            horarioDAO.crear(h);
        } else if ("editar".equals(accion)) {
            horarioDAO.actualizar(h);
        }

        res.sendRedirect(req.getContextPath() + "/horarios?ok=guardado");
    }

    private int parseSafe(String s) {
        try { return Integer.parseInt(s == null ? "0" : s.trim()); } catch (NumberFormatException e) { return 0; }
    }
}
