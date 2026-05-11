<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn"  uri="jakarta.tags.functions" %>
<fmt:setLocale value="${not empty sessionScope.lang ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>
<!DOCTYPE html>
<html lang="${not empty sessionScope.lang ? sessionScope.lang : 'es'}">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><fmt:message key="nav.horarios"/> — SaludBoyacá</title>

  <!-- Bootstrap & Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;600;700&family=DM+Sans:wght@400;500&family=Noto+Sans:wght@400;600&family=Noto+Sans+SC&family=Noto+Sans+JP&family=Noto+Sans+KR&display=swap" rel="stylesheet">

  <!-- CSS global del proyecto -->
  <link href="${pageContext.request.contextPath}/resources/css/saludboyaca.css" rel="stylesheet">

  <style>
    /* ══════════════════════════════════════════════════════
       HORARIOS — estilos específicos de esta vista
    ══════════════════════════════════════════════════════ */

    body { background: var(--fondo-body); }

    /* ── Título de página ──────────────────────────────── */
    .page-title {
      font-family: 'Space Grotesk', sans-serif;
      font-size: 1.6rem; font-weight: 700;
      color: var(--texto-titulos);
      display: flex; align-items: center; gap: 10px;
      margin-bottom: 1.5rem;
    }
    .page-title i { color: #1E88E5; font-size: 1.3rem; }

    /* ── NAVBAR VISIBLE Y LLAMATIVA ──────────────────────────── */
.navbar-saludboyaca {
    background: linear-gradient(135deg, #0A1628 0%, #0D3B6E 60%, #0A1628 100%) !important;
    backdrop-filter: blur(16px);
    -webkit-backdrop-filter: blur(16px);
    border-bottom: 2px solid rgba(38,198,218,0.4);
    box-shadow: 0 4px 30px rgba(38,198,218,0.15), 0 2px 8px rgba(0,0,0,0.5);
    min-height: 64px;
    transition: box-shadow 0.3s ease;
    position: sticky !important;
    top: 0 !important;
    z-index: 1050 !important;
}
.navbar-saludboyaca .navbar-brand {
    font-family: 'Space Grotesk', sans-serif;
    font-weight: 800;
    font-size: 1.25rem;
    color: #fff !important;
    text-shadow: 0 0 20px rgba(38,198,218,0.6);
    transition: text-shadow 0.3s;
}
.navbar-saludboyaca .navbar-brand:hover {
    text-shadow: 0 0 35px rgba(38,198,218,1);
}
.navbar-saludboyaca .nav-link {
    color: rgba(197,216,240,0.85) !important;
    font-weight: 500;
    font-size: 0.88rem;
    padding: 0.45rem 0.9rem !important;
    border-radius: 8px;
    transition: all 0.25s ease;
    position: relative;
}
.navbar-saludboyaca .nav-link::after {
    content: '';
    position: absolute;
    bottom: 2px; left: 50%;
    width: 0; height: 2px;
    background: #26C6DA;
    border-radius: 2px;
    transition: all 0.25s ease;
    transform: translateX(-50%);
}
.navbar-saludboyaca .nav-link:hover,
.navbar-saludboyaca .nav-link.active {
    color: #26C6DA !important;
    background: rgba(38,198,218,0.1);
}
.navbar-saludboyaca .nav-link:hover::after,
.navbar-saludboyaca .nav-link.active::after { width: 60%; }
.navbar-saludboyaca .dropdown-menu {
    background: #0A1628;
    border: 1px solid rgba(38,198,218,0.2);
    border-radius: 14px;
    box-shadow: 0 8px 32px rgba(0,0,0,0.45);
    animation: fadeDropDown 0.2s ease;
}
@keyframes fadeDropDown {
    from { opacity:0; transform:translateY(-8px); }
    to   { opacity:1; transform:translateY(0); }
}
.navbar-saludboyaca .dropdown-item {
    color: #C5D8F0;
    border-radius: 8px;
    margin: 2px 6px;
    padding: 8px 12px;
    transition: all 0.2s;
    font-size: 0.88rem;
}
.navbar-saludboyaca .dropdown-item:hover {
    background: rgba(38,198,218,0.12);
    color: #26C6DA;
    transform: translateX(4px);
}
body:not(.dark-mode) .navbar-saludboyaca {
    background: linear-gradient(135deg, #0D2B55 0%, #1565C0 60%, #0D2B55 100%) !important;
    border-bottom: 2px solid rgba(38,198,218,0.5);
}

/* ── ANIMACIONES GLOBALES ─────────────────────────────────── */
.card-sb, .card-stat, .esp-card, .notif-item {
    transition: transform 0.25s ease, box-shadow 0.25s ease, border-color 0.25s ease;
}
.card-sb:hover {
    transform: translateY(-4px);
    box-shadow: 0 12px 40px rgba(21,101,192,0.18) !important;
    border-color: rgba(38,198,218,0.3) !important;
}
.card-stat:hover {
    transform: translateY(-3px) scale(1.02);
    box-shadow: 0 8px 28px rgba(21,101,192,0.22) !important;
}
.tabla-sb tbody tr {
    transition: background 0.18s ease, transform 0.18s ease;
}
.tabla-sb tbody tr:hover {
    background: rgba(38,198,218,0.06) !important;
    transform: translateX(3px);
}
.btn-saludboyaca, .btn-sb {
    position: relative;
    overflow: hidden;
    transition: all 0.25s ease !important;
}
.btn-saludboyaca:hover, .btn-sb:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(21,101,192,0.35) !important;
}
.btn-saludboyaca:active, .btn-sb:active { transform: translateY(0); }
.page-title { animation: slideInLeft 0.4s ease; }
@keyframes slideInLeft {
    from { opacity:0; transform:translateX(-20px); }
    to   { opacity:1; transform:translateX(0); }
}
/* Fade-up entrada de secciones */
.main-content > *, .page-wrap > * {
    animation: fadeUp 0.4s ease both;
}
.main-content > *:nth-child(2) { animation-delay: 0.08s; }
.main-content > *:nth-child(3) { animation-delay: 0.16s; }
.main-content > *:nth-child(4) { animation-delay: 0.24s; }
@keyframes fadeUp {
    from { opacity:0; transform:translateY(18px); }
    to   { opacity:1; transform:translateY(0); }
}

    /* ── Tarjeta de día ────────────────────────────────── */
    .card-sb {
      background: var(--fondo-card);
      border-radius: 16px;
      box-shadow: var(--sombra-card);
      padding: 1.4rem 1.4rem 1rem;
      border: 1px solid rgba(21,101,192,0.06);
      transition: box-shadow 0.22s ease, transform 0.22s ease;
    }
    .card-sb:hover { box-shadow: var(--sombra-hover); transform: translateY(-2px); }

    .card-sb-header {
      display: flex; align-items: center;
      margin-bottom: 1rem;
      padding-bottom: 0.75rem;
      border-bottom: 1.5px solid rgba(21,101,192,0.07);
    }
    .card-sb-header h5 {
      font-family: 'Space Grotesk', sans-serif;
      font-size: 0.97rem; font-weight: 700;
      color: var(--texto-titulos);
      margin: 0;
      display: flex; align-items: center; gap: 8px;
    }

    /* ── Fila de horario individual ────────────────────── */
    .horario-item {
      display: flex; align-items: center;
      justify-content: space-between;
      padding: 0.6rem 0.8rem;
      margin-bottom: 0.5rem;
      background: var(--fondo-body);
      border-radius: 10px;
      border-left: 3px solid rgba(21,101,192,0.25);
      transition: background 0.18s, border-left-color 0.18s;
    }
    .horario-item:hover {
      background: rgba(21,101,192,0.04);
      border-left-color: #1565C0;
    }
    .horario-item:last-child { margin-bottom: 0; }

    .horario-medico {
      font-weight: 600;
      font-size: 0.88rem;
      color: var(--texto-titulos);
      display: flex; align-items: center; gap: 6px;
    }
    .horario-medico i { color: #1565C0; font-size: 0.85rem; }

    .horario-tiempo {
      font-size: 0.82rem;
      color: var(--texto-suave);
      margin-top: 2px;
      display: flex; align-items: center; gap: 5px;
    }
    .horario-tiempo i { color: #26C6DA; font-size: 0.78rem; }

    /* ── Badge de máx. citas ───────────────────────────── */
    .badge-max {
      background: rgba(0,191,165,0.13);
      color: #00574A;
      border: 1px solid rgba(0,191,165,0.3);
      font-size: 0.72rem; font-weight: 700;
      padding: 3px 10px; border-radius: 20px;
      white-space: nowrap;
    }

    /* ── Estado vacío ──────────────────────────────────── */
    .horario-vacio {
      text-align: center;
      padding: 1.5rem 0.5rem;
      color: var(--texto-suave);
    }
    .horario-vacio i {
      font-size: 1.8rem;
      opacity: 0.25;
      display: block;
      margin-bottom: 0.4rem;
    }
    .horario-vacio span { font-size: 0.85rem; }

    /* ── Scroll reveal ─────────────────────────────────── */
    .sb-reveal {
      opacity: 0; transform: translateY(18px);
      transition: opacity 0.45s ease, transform 0.45s ease;
    }
    .sb-reveal.visible { opacity: 1; transform: none; }
    .sb-reveal.delay-1 { transition-delay: 0.08s; }
    .sb-reveal.delay-2 { transition-delay: 0.16s; }
    .sb-reveal.delay-3 { transition-delay: 0.24s; }
    .sb-reveal.delay-4 { transition-delay: 0.32s; }

    /* ── Layout ────────────────────────────────────────── */
    .main-content {
      padding: 1.75rem;
      max-width: 1360px; margin: 0 auto;
    }

    /* ── Footer ────────────────────────────────────────── */
    footer {
      text-align: center; padding: 1.4rem;
      font-size: 0.85rem; color: var(--texto-suave);
      border-top: 1px solid rgba(21,101,192,0.1);
      margin-top: 2rem; background: var(--fondo-card);
    }

    /* ── Responsive ────────────────────────────────────── */
    @media (max-width: 768px) {
      .main-content { padding: 1rem; }
      .page-title { font-size: 1.3rem; }
    }
  
    body.dark-mode { background: #060E1C !important; }
    body.dark-mode .card-sb { background: #0A1628 !important; border-color: rgba(38,198,218,0.12) !important; }
    body.dark-mode .horario-card { background: #0F2040 !important; border-color: rgba(38,198,218,0.15) !important; }
    body.dark-mode .page-title, body.dark-mode .horario-doctor,
    body.dark-mode .horario-franja { color: #C5D8F0 !important; }
    body.dark-mode .dia-label { color: #26C6DA !important; }
    body.dark-mode .modal-content { background: #0A1628; color: #C5D8F0; }
    body.dark-mode .form-control, body.dark-mode .form-select { background: #0F2040 !important; color: #C5D8F0 !important; border-color: rgba(38,198,218,0.2) !important; }
    body.dark-mode .form-label { color: #7A96B8 !important; }
</style>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>

<%@ include file="/views/templates/header.jsp" %>

<div class="main-content">

  <!-- Título -->
  <h1 class="page-title">
    <i class="fas fa-clock"></i>
    <fmt:message key="nav.horarios"/>
  </h1>

  <!-- Grid de días -->
  <div class="row g-3">

    <c:forEach begin="1" end="5" var="dia" varStatus="loop">
      <div class="col-12 col-md-6 col-lg-4 sb-reveal delay-${loop.index - 1}">
        <div class="card-sb h-100">

          <!-- Encabezado del día -->
          <div class="card-sb-header">
            <h5>
              <i class="fas fa-calendar-day" style="color:#1565C0;"></i>
              <c:choose>
                <c:when test="${dia == 1}">Lunes</c:when>
                <c:when test="${dia == 2}">Martes</c:when>
                <c:when test="${dia == 3}">Miércoles</c:when>
                <c:when test="${dia == 4}">Jueves</c:when>
                <c:when test="${dia == 5}">Viernes</c:when>
              </c:choose>
              <%-- Subtítulo en idioma secundario según preferencia --%>
              <span style="font-weight:400;font-size:0.78rem;color:var(--texto-suave);margin-left:4px;">
                <c:choose>
                  <c:when test="${dia == 1}">Monday</c:when>
                  <c:when test="${dia == 2}">Tuesday</c:when>
                  <c:when test="${dia == 3}">Wednesday</c:when>
                  <c:when test="${dia == 4}">Thursday</c:when>
                  <c:when test="${dia == 5}">Friday</c:when>
                </c:choose>
              </span>
            </h5>
          </div>

          <%-- Horarios de este día --%>
          <c:set var="hayHorarios" value="false"/>
          <c:forEach var="h" items="${horarios}">
            <c:if test="${h.diaSemana == dia}">
              <c:set var="hayHorarios" value="true"/>
              <div class="horario-item">
                <div>
                  <div class="horario-medico">
                    <i class="fas fa-user-md"></i>
                    <c:out value="${h.nombreMedico}"/>
                  </div>
                  <div class="horario-tiempo">
                    <i class="fas fa-clock"></i>
                    <c:out value="${h.horaInicio}"/> — <c:out value="${h.horaFin}"/>
                  </div>
                </div>
                <span class="badge-max">Máx. ${h.maxCitas}</span>
              </div>
            </c:if>
          </c:forEach>

          <%-- Estado vacío --%>
          <c:if test="${not hayHorarios}">
            <div class="horario-vacio">
              <i class="fas fa-calendar-times"></i>
              <span>Sin horarios asignados</span>
            </div>
          </c:if>

        </div>
      </div>
    </c:forEach>

  </div><%-- /row --%>
</div><%-- /main-content --%>

<footer>
  <fmt:message key="app.footer"/>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Scroll reveal
  const observer = new IntersectionObserver(entries => {
    entries.forEach(e => { if (e.isIntersecting) e.target.classList.add('visible'); });
  }, { threshold: 0.1 });
  document.querySelectorAll('.sb-reveal').forEach(el => observer.observe(el));
</script>

<%-- Panel Admin: botón + modal CRUD --%>
<c:if test="${sessionScope.usuarioRol == 'ADMIN'}">
<div class="main-content" style="max-width:1200px;margin:0 auto;padding:0 1.75rem 2rem;">
    <div class="d-flex justify-content-end mb-3">
        <button class="btn-saludboyaca" onclick="abrirModalHorario(0)">
            <i class="fas fa-plus"></i> Nuevo Horario
        </button>
    </div>
    <c:if test="${not empty param.ok}">
        <div class="alerta-sb exito"><i class="fas fa-check-circle"></i> Operación realizada correctamente.</div>
    </c:if>
</div>

<!-- Modal Horario -->
<div class="modal fade" id="modalHorario" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content" style="border-radius:16px;">
      <div class="modal-header" style="background:linear-gradient(135deg,#0A1628,#1565C0);border:none;">
        <h5 class="modal-title text-white"><i class="fas fa-clock me-2"></i>Horario Médico</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body p-4">
        <form id="formHorario" action="${pageContext.request.contextPath}/horarios" method="post">
            <input type="hidden" name="accion" id="hAccion" value="crear">
            <input type="hidden" name="id" id="hId" value="0">
            <div class="mb-3">
                <label class="form-label fw-bold">Médico</label>
                <select name="idMedico" class="form-select" required>
                    <option value="">Seleccionar médico…</option>
                    <c:forEach var="m" items="${medicos}">
                        <option value="${m.id}">${m.nombres} ${m.apellidos}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="row g-3 mb-3">
                <div class="col-6">
                    <label class="form-label fw-bold">Día Semana</label>
                    <select name="diaSemana" class="form-select" required>
                        <option value="1">Lunes</option><option value="2">Martes</option>
                        <option value="3">Miércoles</option><option value="4">Jueves</option>
                        <option value="5">Viernes</option><option value="6">Sábado</option>
                        <option value="7">Domingo</option>
                    </select>
                </div>
                <div class="col-6">
                    <label class="form-label fw-bold">Máx. Citas</label>
                    <input type="number" name="maxCitas" class="form-control" value="8" min="1" max="30" required>
                </div>
            </div>
            <div class="row g-3 mb-4">
                <div class="col-6">
                    <label class="form-label fw-bold">Hora Inicio</label>
                    <input type="time" name="horaInicio" class="form-control" required>
                </div>
                <div class="col-6">
                    <label class="form-label fw-bold">Hora Fin</label>
                    <input type="time" name="horaFin" class="form-control" required>
                </div>
            </div>
            <button type="submit" class="btn btn-primary w-100 fw-bold" style="border-radius:10px;">
                <i class="fas fa-save me-2"></i>Guardar Horario
            </button>
        </form>
      </div>
    </div>
  </div>
</div>

<script>
function abrirModalHorario(id) {
    document.getElementById('hId').value = id;
    document.getElementById('hAccion').value = id > 0 ? 'editar' : 'crear';
    new bootstrap.Modal(document.getElementById('modalHorario')).show();
}
function eliminarHorario(id) {
    Swal.fire({
        title: '¿Eliminar horario?', icon: 'warning', showCancelButton: true,
        confirmButtonColor: '#E53935', confirmButtonText: 'Sí, eliminar', cancelButtonText: 'Cancelar',
        background: document.body.classList.contains('dark-mode') ? '#0A1628' : '#fff',
        color: document.body.classList.contains('dark-mode') ? '#C5D8F0' : '#0A1628'
    }).then(r => { if (r.isConfirmed) window.location.href = '${pageContext.request.contextPath}/horarios?accion=eliminar&id=' + id; });
}
</script>
</c:if>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
