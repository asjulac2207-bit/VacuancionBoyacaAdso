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
    <title>Mi Perfil — SaludBoyacá</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;600;700&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/resources/css/saludboyaca.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body { background: var(--fondo-body, #f4f8f6); font-family: "DM Sans", sans-serif; }
        body.dark-mode { --fondo-body:#060E1C; --fondo-card:#0A1628; --texto-normal:#C5D8F0; --texto-titulo:#E8F4FF; --borde-card:rgba(38,198,218,0.12); }
        .page-wrap { max-width: 900px; margin: 2rem auto; padding: 0 1rem 3rem; }
        .perfil-card { border-radius: 20px; overflow: hidden; box-shadow: 0 10px 40px rgba(21,101,192,0.18); background: var(--fondo-card, #fff); border: 1px solid var(--borde-card, #dee2e6); }
        .perfil-header { background: linear-gradient(135deg, #0A1628 0%, #1565C0 100%); color: #fff; padding: 2.5rem 1.5rem; text-align: center; position: relative; }
        body.dark-mode .perfil-header { background: linear-gradient(135deg, #020810 0%, #0a3a7a 100%); }
        .avatar { width: 110px; height: 110px; border-radius: 50%; background: linear-gradient(135deg, #26C6DA, #1565C0); display: flex; align-items: center; justify-content: center; font-size: 3rem; margin: 0 auto 1rem; border: 5px solid rgba(255,255,255,0.35); box-shadow: 0 5px 20px rgba(0,0,0,0.25); }
        .avatar img { width: 100%; height: 100%; border-radius: 50%; object-fit: cover; }
        .section-title { font-family: "Space Grotesk", sans-serif; font-weight: 700; font-size: 1rem; color: var(--texto-titulo, #0A1628); border-bottom: 2px solid #1565C0; padding-bottom: 8px; margin-bottom: 1.2rem; display: flex; align-items: center; gap: 8px; }
        body.dark-mode .section-title { color: #26C6DA; border-color: #26C6DA; }
        .form-control, .form-select { background: var(--fondo-input, #f0f4f8); color: var(--texto-normal, #1c2b22); border: 1.5px solid var(--borde-input, #ccd9d1); border-radius: 10px; font-size: 0.91rem; }
        body.dark-mode .form-control, body.dark-mode .form-select { background: #0F2040; color: #C5D8F0; border-color: rgba(38,198,218,0.2); }
        .form-control:focus, .form-select:focus { border-color: #1565C0; box-shadow: 0 0 0 3px rgba(21,101,192,0.15); }
        body.dark-mode .form-control:focus, body.dark-mode .form-select:focus { border-color: #26C6DA; box-shadow: 0 0 0 3px rgba(38,198,218,0.15); }
        .form-control[readonly] { opacity: 0.6; cursor: not-allowed; }
        .form-label { font-weight: 600; font-size: 0.84rem; color: var(--texto-normal, #495057); margin-bottom: 4px; }
        body.dark-mode .form-label { color: #7A96B8; }
        .card-body { padding: 2rem 2.5rem; color: var(--texto-normal, #1c2b22); }
        .btn-guardar { background: linear-gradient(135deg, #1565C0, #26C6DA); color: #fff; border: none; border-radius: 12px; padding: 0.6rem 2rem; font-weight: 600; font-size: 0.95rem; transition: opacity 0.2s; }
        .btn-guardar:hover { opacity: 0.88; color: #fff; }
        .preview-img { max-width: 200px; max-height: 200px; border-radius: 12px; border: 3px solid #1565C0; margin-top: 8px; }
        .alert { border-radius: 12px; font-size: 0.9rem; }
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
    <div class="perfil-card">
        <!-- Header -->
        <div class="perfil-header">
            <div class="avatar">
                <c:choose>
                    <c:when test="${not empty usuario.foto}">
                        <img src="${usuario.foto}" alt="Foto" onerror="this.parentElement.textContent='${usuario.nombres != null ? usuario.nombres.substring(0,1).toUpperCase() : "U"}'">
                    </c:when>
                    <c:otherwise>${usuario.nombres != null ? usuario.nombres.substring(0,1).toUpperCase() : 'U'}</c:otherwise>
                </c:choose>
            </div>
            <h4 class="mb-1">${usuario.nombres} ${usuario.apellidos}</h4>
            <span style="opacity:0.7;font-size:0.88rem;">${usuario.rol}</span>
        </div>

        <div class="card-body">

            <c:if test="${not empty mensaje}">
                <div class="alert alert-success mb-3"><i class="fas fa-check-circle me-2"></i>${mensaje}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-danger mb-3"><i class="fas fa-exclamation-circle me-2"></i>${error}</div>
            </c:if>

            <!-- FORMULARIO PERFIL -->
            <form action="${pageContext.request.contextPath}/perfil" method="post">
                <input type="hidden" name="accion" value="actualizarPerfil">

                <div class="section-title"><i class="fas fa-user"></i> Información Personal</div>

                <div class="row g-3 mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Nombres</label>
                        <input type="text" name="nombres" class="form-control" value="${usuario.nombres}" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Apellidos</label>
                        <input type="text" name="apellidos" class="form-control" value="${usuario.apellidos}" required>
                    </div>
                </div>

                <div class="row g-3 mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Documento <small class="text-muted">(no editable)</small></label>
                        <input type="text" class="form-control" value="${usuario.documento}" readonly>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Fecha de Nacimiento <small class="text-muted">(no editable)</small></label>
                        <input type="date" class="form-control" value="${usuario.fechaNacimiento}" readonly>
                    </div>
                </div>

                <div class="row g-3 mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Correo Electrónico</label>
                        <input type="email" name="email" class="form-control" value="${usuario.email}" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Nombre de Usuario</label>
                        <input type="text" name="username" class="form-control" value="${usuario.username}" required>
                    </div>
                </div>

                <div class="row g-3 mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Teléfono</label>
                        <input type="text" name="telefono" class="form-control" value="${usuario.telefono}">
                    </div>
                    <!-- EPS solo para PACIENTE -->
                    <c:if test="${sessionScope.usuarioRol == 'PACIENTE'}">
                    <div class="col-md-6">
                        <label class="form-label">EPS</label>
                        <input type="text" name="eps" class="form-control" value="${usuario.eps}">
                    </div>
                    </c:if>
                    <!-- Vereda solo para PACIENTE -->
                    <c:if test="${sessionScope.usuarioRol == 'PACIENTE'}">
                    <div class="col-12">
                        <label class="form-label">Vereda / Barrio</label>
                        <input type="text" name="veredaBarrio" class="form-control" value="${usuario.veredaBarrio}">
                    </div>
                    </c:if>
                </div>

                <!-- Especialidad solo para MEDICO o ENFERMERO -->
                <c:if test="${sessionScope.usuarioRol == 'MEDICO' || sessionScope.usuarioRol == 'ENFERMERO'}">
                <div class="mb-3">
                    <label class="form-label">Especialidad / Título</label>
                    <select name="idEspecialidad" class="form-select">
                        <option value="">Sin especialidad asignada</option>
                        <c:forEach var="esp" items="${especialidades}">
                            <option value="${esp.id}" ${usuario.idEspecialidad == esp.id ? 'selected' : ''}>${esp.nombre}</option>
                        </c:forEach>
                    </select>
                </div>
                </c:if>

                <!-- Foto de perfil -->
                <div class="mb-4">
                    <label class="form-label">Foto de Perfil (URL)</label>
                    <input type="url" name="foto" id="fotoUrl" class="form-control"
                           value="${usuario.foto}" placeholder="https://ejemplo.com/mi-foto.jpg">
                    <div class="mt-2">
                        <img id="preview" src="${usuario.foto}"
                             class="preview-img" style="display:${not empty usuario.foto ? 'block' : 'none'};"
                             onerror="this.style.display='none'" alt="Vista previa">
                    </div>
                </div>

                <button type="submit" class="btn btn-guardar">
                    <i class="fas fa-save me-2"></i>Guardar Cambios
                </button>
            </form>

            <hr class="my-4" style="opacity:0.15;">

            <!-- CAMBIO DE CONTRASEÑA -->
            <div class="section-title"><i class="fas fa-key"></i> Cambiar Contraseña</div>
            <form action="${pageContext.request.contextPath}/perfil" method="post">
                <input type="hidden" name="accion" value="cambiarPassword">
                <div class="row g-3 align-items-end">
                    <div class="col-md-3">
                        <button type="button" class="btn btn-outline-primary w-100" onclick="enviarOTP()">
                            <i class="fas fa-paper-plane me-1"></i> Enviar OTP
                        </button>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Código OTP</label>
                        <input type="text" name="otp" class="form-control" placeholder="123456" maxlength="6">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Nueva Contraseña</label>
                        <input type="password" name="nuevaPassword" class="form-control" placeholder="Nueva contraseña">
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-danger w-100">
                            <i class="fas fa-lock"></i>
                        </button>
                    </div>
                </div>
            </form>

        </div><!-- /card-body -->
    </div><!-- /perfil-card -->
</div>

<script>
document.getElementById('fotoUrl').addEventListener('input', function () {
    const preview = document.getElementById('preview');
    if (this.value) { preview.src = this.value; preview.style.display = 'block'; }
    else preview.style.display = 'none';
});

function enviarOTP() {
    fetch('${pageContext.request.contextPath}/perfil?accion=enviarOTP')
        .then(() => Swal.fire({ title: 'Código enviado', text: 'Revisa tu correo electrónico', icon: 'success', timer: 2500, showConfirmButton: false }));
}
</script>
</body>
</html>