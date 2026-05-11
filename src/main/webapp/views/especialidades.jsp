<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn"  uri="jakarta.tags.functions" %>
<fmt:setLocale value="${not empty sessionScope.lang ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>
<!DOCTYPE html>
<html lang="${not empty sessionScope.lang ? sessionScope.lang : 'es'}">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
    <title>Especialidades — SaludBoyacá</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;600;700&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/resources/css/saludboyaca.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body{background:var(--fondo-body,#EDF4FF);font-family:"DM Sans",sans-serif;}
        .main-content{padding:1.75rem;max-width:1100px;margin:0 auto;}
        .page-title{font-family:"Space Grotesk",sans-serif;font-size:1.55rem;font-weight:700;color:var(--texto-titulos,#0A1628);display:flex;align-items:center;gap:10px;margin:0;}
        .card-sb{background:var(--fondo-card,#fff);border-radius:16px;box-shadow:0 2px 16px rgba(21,101,192,.10);padding:1.4rem;margin-bottom:1.2rem;border:1px solid rgba(21,101,192,.06);}
        .esp-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(240px,1fr));gap:1rem;}
        .esp-card{background:var(--fondo-card,#fff);border-radius:14px;padding:1.3rem;border:1.5px solid rgba(21,101,192,.1);transition:all .2s;display:flex;align-items:flex-start;gap:1rem;}
        .esp-card:hover{border-color:#1565C0;box-shadow:0 4px 16px rgba(21,101,192,.12);transform:translateY(-2px);}
        .esp-icon{font-size:2rem;line-height:1;flex-shrink:0;}
        .esp-nombre{font-family:"Space Grotesk",sans-serif;font-weight:700;font-size:.95rem;color:var(--texto-titulos,#0A1628);}
        .esp-desc{font-size:.82rem;color:#6B7C99;margin-top:2px;}
        .btn-sb{background:linear-gradient(135deg,#1565C0,#1E88E5);color:#fff;border:none;border-radius:10px;padding:.5rem 1.2rem;font-weight:600;font-size:.88rem;cursor:pointer;display:inline-flex;align-items:center;gap:6px;box-shadow:0 2px 10px rgba(21,101,192,.22);transition:all .2s;text-decoration:none;}
        .btn-sb:hover{opacity:.87;color:#fff;}
        body.dark-mode .card-sb,.esp-card{background:#0A1628;border-color:rgba(38,198,218,.12);}
        body.dark-mode .esp-nombre{color:#E8F4FF;}
        body.dark-mode .esp-desc{color:#7A96B8;}
        body.dark-mode .page-title{color:#E8F4FF;}
        body.dark-mode .form-control,.form-select{background:#0F2040;color:#C5D8F0;border-color:rgba(38,198,218,.2);}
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
    </style>
</head>
<body>
<%@ include file="/views/templates/header.jsp" %>

<div class="main-content">
    <div class="d-flex align-items-center justify-content-between mb-4">
        <h1 class="page-title"><i class="fas fa-stethoscope" style="color:#1E88E5"></i> Especialidades</h1>
        <c:if test="${sessionScope.usuarioRol == 'ADMIN'}">
            <button class="btn-sb" onclick="new bootstrap.Modal(document.getElementById('modalEsp')).show()">
                <i class="fas fa-plus"></i> Nueva Especialidad
            </button>
        </c:if>
    </div>

    <c:if test="${not empty param.ok}">
        <div class="alert alert-success border-0 rounded-3 mb-3"><i class="fas fa-check-circle me-2"></i>Operación realizada.</div>
    </c:if>

    <div class="esp-grid">
        <c:forEach var="e" items="${especialidades}">
            <div class="esp-card">
                <div class="esp-icon">${not empty e.icono ? e.icono : '🏥'}</div>
                <div style="flex:1;">
                    <div class="esp-nombre">${e.nombre}</div>
                    <div class="esp-desc">${e.descripcion}</div>
                </div>
                <c:if test="${sessionScope.usuarioRol == 'ADMIN'}">
                    <button class="btn btn-sm btn-outline-danger" style="border-radius:8px;font-size:.72rem;"
                            onclick="eliminarEsp(${e.id},'${e.nombre}')">
                        <i class="fas fa-trash-alt"></i>
                    </button>
                </c:if>
            </div>
        </c:forEach>
        <c:if test="${empty especialidades}">
            <p style="color:#6B7C99;grid-column:1/-1;text-align:center;padding:2rem 0;">
                No hay especialidades registradas.
            </p>
        </c:if>
    </div>
</div>

<!-- Modal nueva especialidad -->
<c:if test="${sessionScope.usuarioRol == 'ADMIN'}">
<div class="modal fade" id="modalEsp" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content" style="border-radius:16px;">
      <div class="modal-header" style="background:linear-gradient(135deg,#0A1628,#1565C0);border:none;">
        <h5 class="modal-title text-white"><i class="fas fa-stethoscope me-2"></i>Nueva Especialidad</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body p-4">
        <form action="${pageContext.request.contextPath}/especialidades" method="post">
            <div class="mb-3">
                <label class="form-label fw-bold">Nombre *</label>
                <input type="text" name="nombre" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-bold">Descripción</label>
                <textarea name="descripcion" class="form-control" rows="2"></textarea>
            </div>
            <div class="mb-4">
                <label class="form-label fw-bold">Ícono (emoji)</label>
                <input type="text" name="icono" class="form-control" placeholder="🏥" maxlength="5">
            </div>
            <button type="submit" class="btn btn-primary w-100 fw-bold" style="border-radius:10px;">
                <i class="fas fa-save me-2"></i>Guardar
            </button>
        </form>
      </div>
    </div>
  </div>
</div>
<script>
function eliminarEsp(id, nombre) {
    Swal.fire({
        title: '¿Desactivar "' + nombre + '"?',
        icon: 'warning', showCancelButton: true,
        confirmButtonColor: '#E53935', confirmButtonText: 'Sí, desactivar', cancelButtonText: 'Cancelar',
        background: document.body.classList.contains('dark-mode') ? '#0A1628' : '#fff',
        color: document.body.classList.contains('dark-mode') ? '#C5D8F0' : '#0A1628'
    }).then(r => { if (r.isConfirmed) location.href='${pageContext.request.contextPath}/especialidades?accion=eliminar&id='+id; });
}
</script>
</c:if>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>