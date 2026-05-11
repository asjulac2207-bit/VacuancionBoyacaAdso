<%@ page language="java" contentType="text/html; charset=UTF-8" isErrorPage="true"%>
<!DOCTYPE html><html lang="es"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>500 — SaludBoyacá</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="${pageContext.request.contextPath}/resources/css/saludboyaca.css" rel="stylesheet">
<style>
  body { min-height:100vh; display:flex; align-items:center; justify-content:center; background:linear-gradient(135deg,#0A1628,#1565C0); margin:0; }
  .err-card { background:#fff; border-radius:24px; padding:3rem 2.5rem; max-width:440px; width:90%; box-shadow:0 20px 60px rgba(0,0,0,0.35); text-align:center; }
  .err-code { font-family:"Space Grotesk",sans-serif; font-size:5rem; font-weight:900; color:#0A1628; line-height:1; margin-bottom:0.5rem; }
  .err-title { font-size:1.3rem; font-weight:700; color:#0A1628; margin-bottom:0.8rem; }
  .err-msg { color:#6B7C99; font-size:0.95rem; margin-bottom:1.5rem; }
  .err-link { display:inline-flex; align-items:center; gap:6px; background:linear-gradient(135deg,#1565C0,#26C6DA); color:#fff; text-decoration:none; padding:0.6rem 1.8rem; border-radius:10px; font-weight:600; font-size:0.92rem; transition:opacity .2s; }
  .err-link:hover { opacity:0.87; color:#fff; }
</style>
</head>
<body>
<div class="err-card">
  <div style="font-size:3.5rem;margin-bottom:0.8rem;">⚠️</div>
  <div class="err-code">500</div>
  <div class="err-title">Error del servidor</div>
  <p class="err-msg">Ocurrió un error interno. Por favor intenta de nuevo.</p>
  <a href="${pageContext.request.contextPath}/dashboard" class="err-link">← Volver al inicio</a>
</div>
</body></html>
