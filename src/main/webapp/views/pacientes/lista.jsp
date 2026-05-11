<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn"  uri="jakarta.tags.functions" %>
<fmt:setLocale value="${not empty sessionScope.lang ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>
<!DOCTYPE html>
<html lang="${not empty sessionScope.lang ? sessionScope.lang : 'es'}">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Pacientes — SaludBoyacá</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;600;700&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/resources/css/saludboyaca.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body{background:var(--fondo-body,#EDF4FF);font-family:"DM Sans",sans-serif;}
        .main-content{padding:1.75rem;max-width:1300px;margin:0 auto;}
        .page-title{font-family:"Space Grotesk",sans-serif;font-size:1.55rem;font-weight:700;color:var(--texto-titulos,#0A1628);display:flex;align-items:center;gap:10px;margin:0;}
        .card-sb{background:var(--fondo-card,#fff);border-radius:16px;box-shadow:0 2px 16px rgba(21,101,192,.10);padding:1.4rem;margin-bottom:1.2rem;border:1px solid rgba(21,101,192,.06);}
        .tabla-sb{width:100%;border-collapse:collapse;font-size:.9rem;}
        .tabla-sb thead th{background:linear-gradient(90deg,#0D2B55,#1565C0);color:#fff;padding:.75rem 1rem;font-weight:600;font-size:.76rem;text-transform:uppercase;letter-spacing:.05em;border:none;}
        .tabla-sb thead th:first-child{border-radius:10px 0 0 10px;}
        .tabla-sb thead th:last-child{border-radius:0 10px 10px 0;}
        .tabla-sb tbody tr{border-bottom:1px solid rgba(21,101,192,.06);transition:background .18s;}
        .tabla-sb tbody tr:hover{background:rgba(30,136,229,.04);}
        .tabla-sb tbody td{padding:.75rem 1rem;vertical-align:middle;color:var(--texto-normal,#1A2B4A);}
        .avatar-sm{width:34px;height:34px;border-radius:9px;background:linear-gradient(135deg,#1565C0,#26C6DA);display:flex;align-items:center;justify-content:center;color:#fff;font-weight:700;font-size:.82rem;flex-shrink:0;}
        .btn-sb{background:linear-gradient(135deg,#1565C0,#1E88E5);color:#fff;border:none;border-radius:10px;padding:.5rem 1.2rem;font-weight:600;font-size:.88rem;cursor:pointer;display:inline-flex;align-items:center;gap:6px;box-shadow:0 2px 10px rgba(21,101,192,.22);transition:all .2s;text-decoration:none;}
        .btn-sb:hover{opacity:.87;color:#fff;transform:translateY(-1px);}
        .btn-sb.outline{background:transparent;border:1.5px solid #1565C0;color:#1565C0;box-shadow:none;}
        .btn-sb.outline:hover{background:rgba(21,101,192,.07);transform:none;}
        body.dark-mode .card-sb{background:#0A1628;border-color:rgba(38,198,218,.12);}
        body.dark-mode .tabla-sb tbody td{color:#C5D8F0;}
        body.dark-mode .tabla-sb tbody tr{border-color:rgba(38,198,218,.08);}
        body.dark-mode .tabla-sb tbody tr:hover{background:rgba(38,198,218,.04);}
        body.dark-mode .page-title{color:#E8F4FF;}
        body.dark-mode .form-control{background:#0F2040;color:#C5D8F0;border-color:rgba(38,198,218,.2);}
        /* Animación de entrada para secciones */
.main-content > *,
.page-wrap > * {
    animation: fadeUp 0.4s ease both;
}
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
.main-content > *:nth-child(2) { animation-delay: 0.08s; }
.main-content > *:nth-child(3) { animation-delay: 0.16s; }
.main-content > *:nth-child(4) { animation-delay: 0.24s; }

@keyframes fadeUp {
    from { opacity: 0; transform: translateY(18px); }
    to   { opacity: 1; transform: translateY(0); }
}
    </style>
</head>
<body>
<%@ include file="/views/templates/header.jsp" %>

<div class="main-content">
    <div class="d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3">
        <h1 class="page-title">
            <i class="fas fa-users" style="color:#1E88E5"></i> Pacientes
            <span class="badge ms-2" style="background:rgba(21,101,192,.1);color:#1565C0;font-size:.72rem;padding:3px 10px;border-radius:20px;">${totalPacientes}</span>
        </h1>
        <c:if test="${sessionScope.usuarioRol != 'ENFERMERO'}">
        <a href="${pageContext.request.contextPath}/pacientes?accion=nuevo" class="btn-sb">
            <i class="fas fa-user-plus"></i> Nuevo Paciente
        </a>
        </c:if>
    </div>

    <c:if test="${not empty mensajeExito}">
        <div class="alert alert-success border-0 rounded-3 mb-3"><i class="fas fa-check-circle me-2"></i>${mensajeExito}</div>
    </c:if>
    <c:if test="${not empty mensajeError}">
        <div class="alert alert-danger border-0 rounded-3 mb-3"><i class="fas fa-exclamation-circle me-2"></i>${mensajeError}</div>
    </c:if>

    <!-- Búsqueda -->
    <div class="card-sb" style="padding:1rem 1.2rem;">
        <form method="get" action="${pageContext.request.contextPath}/pacientes" class="d-flex gap-2 flex-wrap align-items-center">
            <i class="fas fa-search" style="color:#1565C0;"></i>
            <input type="text" name="q" class="form-control" placeholder="Buscar por nombre, apellido o cédula…"
                   value="<c:out value='${q}'/>" style="max-width:320px;">
            <button type="submit" class="btn-sb" style="padding:.48rem 1rem;">
                <i class="fas fa-filter"></i> Filtrar
            </button>
            <a href="${pageContext.request.contextPath}/pacientes" class="btn-sb outline" style="padding:.48rem 1rem;">
                <i class="fas fa-times"></i> Limpiar
            </a>
        </form>
    </div>

    <!-- Tabla -->
    <div class="card-sb">
        <c:choose>
            <c:when test="${not empty pacientes}">
                <div class="table-responsive">
                    <table class="tabla-sb">
                        <thead>
                            <tr>
                                <th>Paciente</th>
                                <th>Documento</th>
                                <th>Correo</th>
                                <th>Teléfono</th>
                                <th>EPS</th>
                                <th>Estado</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${pacientes}">
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="avatar-sm">${fn:substring(p.nombres,0,1)}</div>
                                            <div>
                                                <div style="font-weight:600;">${p.nombres} ${p.apellidos}</div>
                                                <div style="font-size:.78rem;color:#6B7C99;">${p.veredaBarrio}</div>
                                            </div>
                                        </div>
                                    </td>
                                    <td>${p.documento}</td>
                                    <td style="font-size:.85rem;">${p.email}</td>
                                    <td>${p.telefono}</td>
                                    <td>${p.eps}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${p.activo}"><span class="badge bg-success">Activo</span></c:when>
                                            <c:otherwise><span class="badge bg-secondary">Inactivo</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td style="text-align:right;white-space:nowrap;">
                                        <c:if test="${sessionScope.usuarioRol != 'ENFERMERO'}">
                                            <a href="${pageContext.request.contextPath}/pacientes?accion=editar&id=${p.id}"
                                               class="btn btn-sm btn-outline-primary" style="border-radius:8px;font-size:.78rem;">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center py-5" style="color:#6B7C99;">
                    <div style="font-size:3.5rem;opacity:.3;margin-bottom:1rem;">👥</div>
                    <p class="mb-1">No se encontraron pacientes.</p>
                    <c:if test="${not empty q}">
                        <a href="${pageContext.request.contextPath}/pacientes" class="btn-sb outline mt-2">Ver todos</a>
                    </c:if>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>