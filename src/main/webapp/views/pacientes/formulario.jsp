<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn"  uri="jakarta.tags.functions" %>
<fmt:setLocale value="${not empty sessionScope.lang ? sessionScope.lang : 'es'}"/>
<fmt:setBundle basename="messages"/>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Mis Citas - SaludBoyacá</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/resources/css/saludboyaca.css" rel="stylesheet">
    
    <style>
        .cita-card {
            transition: all 0.3s ease;
            border: none;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(21, 101, 192, 0.12);
        }
        .cita-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(21, 101, 192, 0.25);
        }
        .estado-pendiente { background: #fff3cd; color: #856404; }
        .estado-confirmada { background: #d4edda; color: #155724; }
        .estado-atendida { background: #cce5ff; color: #004085; }
        .estado-cancelada { background: #f8d7da; color: #721c24; }
        .estado-rechazada { background: #f8d7da; color: #721c24; }

        .cita-fecha {
            font-size: 1.1rem;
            font-weight: 700;
            color: #0A1628;
        }
        .hora-badge {
            font-size: 1rem;
            padding: 6px 14px;
            border-radius: 50px;
            background: linear-gradient(135deg, #1565C0, #26C6DA);
            color: white;
            font-weight: 600;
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
    </style>
</head>
<body>
<%@ include file="/views/templates/header.jsp" %>

<div class="main-content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="page-title">
            <i class="fas fa-calendar-check text-primario"></i> 
            Mis Citas Médicas
        </h1>
        <button class="btn-saludboyaca" onclick="abrirModalCita()">
            <i class="fas fa-plus"></i> Nueva Cita
        </button>
    </div>

    <!-- Filtros -->
    <div class="card-sb mb-4">
        <div class="card-body">
            <form method="get" action="${pageContext.request.contextPath}/citas" class="row g-3">
                <div class="col-md-4">
                    <input type="text" name="q" class="form-control" placeholder="Buscar paciente o médico..." value="${param.q}">
                </div>
                <div class="col-md-3">
                    <select name="estado" class="form-select">
                        <option value="">Todos los estados</option>
                        <option value="PENDIENTE" ${param.estado=='PENDIENTE' ? 'selected' : ''}>Pendiente</option>
                        <option value="CONFIRMADA" ${param.estado=='CONFIRMADA' ? 'selected' : ''}>Confirmada</option>
                        <option value="ATENDIDA" ${param.estado=='ATENDIDA' ? 'selected' : ''}>Atendida</option>
                        <option value="CANCELADA" ${param.estado=='CANCELADA' ? 'selected' : ''}>Cancelada</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <input type="date" name="fecha" class="form-control" value="${param.fecha}">
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-primary w-100">
                        <i class="fas fa-filter"></i> Filtrar
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- Lista de Citas en Cards -->
    <div class="row g-4">
        <c:forEach var="c" items="${citas}">
            <div class="col-lg-6 col-xl-4">
                <div class="cita-card h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <span class="hora-badge">${c.horaCita}</span>
                            </div>
                            <span class="badge estado-${c.estado.toLowerCase()} fs-6">
                                ${c.estado}
                            </span>
                        </div>

                        <h5 class="mt-3 mb-1 cita-fecha">
                            <fmt:formatDate value="${c.fechaCita}" pattern="dd MMMM yyyy"/>
                        </h5>

                        <p class="text-muted mb-2">
                            <i class="fas fa-user-md"></i> Dr. ${c.nombreMedico}
                        </p>
                        <p class="mb-3">
                            <strong>${c.nombreEspecialidad}</strong>
                        </p>

                        <div class="border-top pt-3">
                            <small class="text-muted">Paciente:</small><br>
                            <strong>${c.nombrePaciente}</strong>
                        </div>

                        <c:if test="${not empty c.motivo}">
                            <div class="mt-3">
                                <small class="text-muted">Motivo:</small>
                                <p class="mb-0 text-secondary small">${c.motivo}</p>
                            </div>
                        </c:if>
                    </div>

                    <div class="card-footer bg-light d-flex gap-2 p-3">
                        <button class="btn btn-sm btn-outline-primary flex-fill" onclick="verCita(${c.id})">
                            <i class="fas fa-eye"></i> Ver
                        </button>
                        
                        <c:if test="${sessionScope.usuarioRol == 'ADMIN' || sessionScope.usuarioRol == 'RECEPCIONISTA'}">
                            <c:if test="${c.estado == 'PENDIENTE'}">
                                <button class="btn btn-sm btn-success flex-fill" onclick="cambiarEstado(${c.id}, 'CONFIRMADA')">
                                    Confirmar
                                </button>
                            </c:if>
                        </c:if>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- Mensaje si no hay citas -->
    <c:if test="${empty citas}">
        <div class="text-center py-5">
            <i class="fas fa-calendar-times fa-5x text-muted mb-3"></i>
            <h4>No tienes citas registradas</h4>
            <button class="btn-saludboyaca mt-3" onclick="abrirModalCita()">
                <i class="fas fa-plus"></i> Agendar Primera Cita
            </button>
        </div>
    </c:if>
</div>

<%@ include file="/views/templates/footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
function verCita(id) {
    // Implementa según tu lógica actual
    alert("Ver detalle de cita #" + id);
}

function cambiarEstado(id, estado) {
    Swal.fire({
        title: '¿Estás seguro?',
        icon: 'question',
        showCancelButton: true,
        confirmButtonText: 'Sí, confirmar'
    }).then(result => {
        if (result.isConfirmed) {
            window.location.href = `${pageContext.request.contextPath}/citas?accion=estado&id=${id}&estado=${estado}`;
        }
    });
}
</script>
</body>
</html>