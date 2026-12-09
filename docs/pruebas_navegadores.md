# T28 · TC-47 · Pruebas en Firefox, Chrome y Edge

## Datos de la prueba

- Proyecto: TutorConnect.
- Responsable: Ximena Alcántara Omaña.
- Rama: `Ximena/Sp1` (PR a `qa`).
- Versión probada: `qa`, commit **`ae333f7`** (merge del PR #49). Todas las pruebas se hicieron sobre esa misma versión.
- Entorno: Firebase Hosting, https://tutorconnect-27df0.web.app
- Fecha: 08/12/2026, de 20:28 a 21:21 (hora de Pachuca).
- Equipo: laptop con Windows, ventana maximizada (1389 × 868 px de pantalla, escritorio).
- Estado: **ejecutada**.

## Navegadores

| Navegador | Versión | Sistema operativo |
|---|---|---|
| Firefox | 162.0 (64 bits) | Windows |
| Chrome | 158.0.8127.108 (64 bits) | Windows |
| Edge | 158.0.4370.61 | Windows |

Brave no está instalado en el equipo; el SM pidió «Brave/Chrome», así que se usó Chrome.

## Flujos recorridos

| # | Pantalla / flujo | Usuario | Qué se comprueba |
|---|---|---|---|
| 1 | Inicio de sesión | estudiante3 | Formulario, erizo (se tapa los ojos en la contraseña), error con contraseña incorrecta y acceso al panel |
| 2 | Buscar y solicitar | estudiante3 | Tarjeta del horario del 11/12 12:00 (Virtual), ventana de confirmación y solicitud en Pendientes |
| 3 | Mis solicitudes | estudiante3 | Pestañas, filtro de mes en Historial, «Retirar solicitud» con «No, mantener» y luego «Sí, retirar» |
| 4 | Calificar | estudiante3 | Pestaña Completadas con citas Evaluadas y sus estrellas |
| 5 | Campana de avisos | estudiante3 | Lista de avisos y contador |
| 6 | Panel de administración | coordinación | Reporte de asesorías, pestañas y catálogo de materias |

En cada navegador la solicitud del paso 2 se retiró en el paso 3, así que el horario quedó libre para el siguiente navegador.

## Resultados por navegador

Resultado: ✅ funciona igual que en los demás · ⚠️ funciona con diferencias · ❌ no funciona.

### Firefox 162.0

| # | Pantalla | Resultado | Observación | Evidencia |
|---|---|---|---|---|
| 1 | Inicio de sesión | ✅ | «Correo o contraseña incorrectos» y acceso al panel | TC47-firefox-1a-login-error.png, TC47-firefox-1b-panel.png |
| 2 | Buscar y solicitar | ✅ | Confirmación y solicitud Pendiente con su plazo | TC47-firefox-2a-confirmar.png, TC47-firefox-2b-pendiente.png |
| 3 | Mis solicitudes | ⚠️ | Funciona; los filtros Mes, Estado y Materia se muestran **apilados en una columna** (en Chrome y Edge salen en 3 columnas). «No, mantener» y «Sí, retirar» funcionan | TC47-firefox-3a-historial-filtro-mes.png, TC47-firefox-3b-retirar-modal.png, TC47-firefox-3c-retirada.png |
| 4 | Calificar | ✅ | Citas Evaluadas con estrellas (ver nota 1) | TC47-firefox-4-completadas.png |
| 5 | Campana de avisos | ✅ | Lista de avisos; el contador se limpia al abrirla | TC47-firefox-5-campana.png |
| 6 | Panel de administración | ✅ | Reporte y catálogo cargan; «Administración» en un renglón | TC47-firefox-6a-admin-reporte.png, TC47-firefox-6b-admin-catalogo.png |

### Chrome 158.0.8127.108

| # | Pantalla | Resultado | Observación | Evidencia |
|---|---|---|---|---|
| 1 | Inicio de sesión | ✅ | Error con contraseña incorrecta; el erizo se tapa los ojos | TC47-chrome-1a-login-error.png, TC47-chrome-1b-panel.png |
| 2 | Buscar y solicitar | ✅ | Igual que en Firefox | TC47-chrome-2a-confirmar.png, TC47-chrome-2b-pendiente.png |
| 3 | Mis solicitudes | ✅ | Filtros en 3 columnas; retirar funciona | TC47-chrome-3a-historial-filtro-mes.png, TC47-chrome-3b-retirada.png |
| 4 | Calificar | ✅ | Citas Evaluadas con estrellas (ver nota 1) | TC47-chrome-4-completadas.png |
| 5 | Campana de avisos | ✅ | Lista de avisos | TC47-chrome-5-campana.png |
| 6 | Panel de administración | ✅ | Reporte y catálogo cargan | TC47-chrome-6a-admin-reporte.png, TC47-chrome-6b-admin-catalogo.png |

### Edge 158.0.4370.61

| # | Pantalla | Resultado | Observación | Evidencia |
|---|---|---|---|---|
| 1 | Inicio de sesión | ✅ | Error con contraseña incorrecta y acceso al panel | TC47-edge-1a-login-error.png, TC47-edge-1b-panel.png |
| 2 | Buscar y solicitar | ✅ | Igual que en Firefox y Chrome | TC47-edge-2a-confirmar.png, TC47-edge-2b-pendiente.png |
| 3 | Mis solicitudes | ✅ | Filtros en 3 columnas; retirar funciona | TC47-edge-3a-historial-filtro-mes.png, TC47-edge-3b-retirada.png |
| 4 | Calificar | ✅ | Citas Evaluadas con estrellas (ver nota 1) | TC47-edge-4-completadas.png |
| 5 | Campana de avisos | ✅ | Lista de avisos | TC47-edge-5-campana.png |
| 6 | Panel de administración | ✅ | Reporte y catálogo cargan | TC47-edge-6a-admin-reporte.png, TC47-edge-6b-admin-catalogo.png |

## Diferencias encontradas

| # | Navegador | Pantalla | Qué pasa | Responsable avisado | Estado |
|---|---|---|---|---|---|
| 1 | Firefox | Mis solicitudes (filtros) | Los filtros Mes, Estado y Materia se apilan en una columna; en Chrome y Edge salen en 3 columnas. Es solo visual: los tres filtros funcionan. | SM (Gamaliel), 08/12/2026 | Reportada; sin cambios hasta que el SM decida |
| 2 | Los tres | Panel de administración → Reporte | Los encabezados de la tabla se parten a media palabra («Solicita / das», «Cancela / das»). No depende del navegador. | SM (Gamaliel), 08/12/2026 | Reportada; sin cambios hasta que el SM decida |

## Notas

1. En los tres navegadores estudiante3 no tenía ninguna cita pendiente de calificar (la cita de prueba de CP-06 ya estaba evaluada), así que en el flujo 4 se revisó la vista de citas Evaluadas. La acción de calificar se probó después en CP-06 de la TC-56, tras recrear los datos con `sql/datos_cp06.sql` (ver `docs/regresion_tc56.md`).
2. Los números del Reporte suben en 1 entre navegadores (Solicitadas 97 → 98 → 99; Canceladas 24 → 25 → 26) porque cuentan la solicitud que se hizo y se retiró en cada navegador. Es el comportamiento esperado.
3. Las sesiones usan `sessionStorage`, así que cada navegador inició sesión por separado.
4. Las contraseñas no se incluyen en este documento ni en las capturas.
5. Las capturas están en `docs/capturas/TC-47/`.
