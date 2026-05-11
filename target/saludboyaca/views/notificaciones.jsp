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
    <title>Historial de Notificaciones — SaludBoyacá</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;600;700&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/resources/css/saludboyaca.css" rel="stylesheet">
    <style>
        body { background: var(--fondo-body, #f4f8f6); }
        body.dark-mode { --fondo-body:#060E1C; --fondo-card:#0A1628; --texto-normal:#C5D8F0; }
        .page-wrap { max-width: 820px; margin: 2rem auto; padding: 0 1rem 3rem; }
        .notif-item { background: var(--fondo-card, #fff); border-radius: 14px; padding: 1rem 1.3rem; margin-bottom: 0.75rem; border-left: 4px solid #26C6DA; box-shadow: 0 2px 10px rgba(0,0,0,0.06); display: flex; align-items: flex-start; gap: 1rem; }
        .notif-item.leida { opacity: 0.6; border-left-color: #6c757d; }
        body.dark-mode .notif-item { background: #0A1628; }
        .notif-icon { font-size: 1.4rem; margin-top: 2px; }
        .notif-titulo { font-weight: 700; font-size: 0.93rem; color: var(--texto-normal, #0A1628); }
        body.dark-mode .notif-titulo { color: #E8F4FF; }
        .notif-msg { font-size: 0.85rem; color: #6c757d; margin-top: 2px; }
        body.dark-mode .notif-msg { color: #7A96B8; }
        .notif-fecha { font-size: 0.78rem; color: #aaa; margin-top: 4px; }
        .page-title { font-family: "Space Grotesk", sans-serif; font-size: 1.5rem; font-weight: 700; color: var(--texto-normal, #0A1628); margin-bottom: 1.5rem; display: flex; align-items: center; gap: 10px; }
        body.dark-mode .page-title { color: #E8F4FF; }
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
<div class="page-wrap">
    <div class="page-title">
        <i class="fas fa-bell" style="color:#26C6DA;"></i> Historial de Notificaciones
    </div>
    <c:choose>
        <c:when test="${empty notificaciones}">
            <div class="text-center py-5" style="color:#6c757d;">
                <i class="fas fa-bell-slash" style="font-size:3rem;opacity:0.3;"></i>
                <p class="mt-3">No tienes notificaciones.</p>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="n" items="${notificaciones}">
                <div class="notif-item ${n.leida ? 'leida' : ''}">
                    <div class="notif-icon">
                        <c:choose>
                            <c:when test="${n.leida}">🔔</c:when>
                            <c:otherwise>🔔</c:otherwise>
                        </c:choose>
                    </div>
                    <div style="flex:1;">
                        <div class="notif-titulo">${n.titulo}</div>
                        <div class="notif-msg">${n.mensaje}</div>
                        <div class="notif-fecha">${n.createdAt}</div>
                    </div>
                    <c:if test="${not n.leida}">
                        <span class="badge" style="background:#26C6DA;color:#000;font-size:0.72rem;border-radius:8px;padding:3px 8px;">Nueva</span>
                    </c:if>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
