# TC-56 · Regresión después de la corrección TC-61

## Datos

- Responsable: Ximena Alcántara Omaña · Revisor: Gamaliel Jiménez Oropeza.
- Versión probada: `qa`, commit **`ae333f7`** (merge del PR #49, corrección de la TC-61).
- Entorno: Firebase Hosting, https://tutorconnect-27df0.web.app
- Fecha: 08/12/2026, de 20:12 a 20:26 (hora de Pachuca).
- Navegador: navegador integrado (Chromium), ventana de 1280 × 800 px; la revisión de «Administración» se hizo en 1440 × 900 px.
- Cuentas: estudiante2 (asesora), estudiante3 (estudiante) y coordinación.

## Datos de prueba creados

- Franja nueva publicada por estudiante2: **viernes 11/12/2026, 12:00–13:00, Estructuras de Datos, Virtual**. Se usó un día con más de 48 h de anticipación para poder cancelar. Los horarios del 9/12 ya no servían porque faltaban menos de 24 h.
- Al terminar, la franja quedó **Libre** otra vez.

## Matriz de regresión

| Caso | Paso | Usuario | Resultado esperado | Resultado obtenido | Estado | Evidencia |
|---|---|---|---|---|---|---|
| Preparación | Publicar franja virtual 11/12 12:00 | estudiante2 | Se publica con más de 24 h | «Horario publicado exitosamente»; aparece Libre en Mi agenda | ✅ | TC56-00-publicar-franja-virtual.jpg |
| CP-04 | Buscar | estudiante3 | La franja aparece en Buscar; las de 24 h o menos no | 1 horario disponible: 11/12 12:00 Virtual (las del 9/12 ya no aparecen) | ✅ | TC56-01-buscar.jpg |
| CP-04 | Solicitar | estudiante3 | Resumen y «Confirmar solicitud» | «Solicitud enviada. El asesor tiene hasta 24 h antes de la cita para responder.» | ✅ | TC56-02-confirmar-solicitud.jpg |
| CP-04 | Ver solicitud | estudiante3 | Queda Pendiente con su plazo | Pendiente · «Quedan 1 día para que el asesor responda · hasta el jue 10 de dic, 12:00 p.m.» | ✅ | TC56-03-solicitud-pendiente.jpg |
| CP-05 | Aceptar con enlace | estudiante2 | Pide URL https:// y confirma | Enlace `https://meet.google.com/tc5-6reg-ae3` con vista previa; «Asesoría aceptada» | ✅ | TC56-04-aceptar-con-enlace.jpg |
| CP-05 | Cita aceptada (asesor) | estudiante2 | Aparece en Próximas como Aceptada | Próximas (1): Aceptada, estudiante3, 11/12 12:00 | ✅ | TC56-05-aceptada-asesor.jpg |
| CP-05 | Enlace visible (estudiante) | estudiante3 | El estudiante ve el enlace | «Enlace: https://meet.google.com/tc5-6reg-ae3» en Próximas | ✅ | TC56-06-enlace-visible-estudiante.jpg |
| CP-05 | Cancelar con más de 48 h | estudiante3 | Permite cancelar (faltaban ≈ 64 h) | Ventana «¿Deseas cancelar esta asesoría?» → «Asesoría cancelada» | ✅ | TC56-07-asesoria-cancelada.jpg |
| CP-05 | Franja liberada | estudiante3 | La franja vuelve a estar disponible | La franja del 11/12 12:00 vuelve a aparecer en Buscar | ✅ | TC56-08-franja-liberada.jpg |
| TC-61 | «Administración» en el menú lateral | coordinación | Un solo renglón en escritorio | 1440 px: Inicio, Administración y Perfil en 1 renglón y alineados | ✅ | TC56-09-administracion-1-renglon-1440.jpg |
| CP-06 | Calificar | estudiante3 | Calificar dentro de 7 días; fuera de plazo no | **Pendiente**: la cita de prueba de CP-06 ya estaba evaluada; falta recrear los datos con `sql/datos_cp06.sql` (se pidió OK al SM) | ⏳ | — |

## Flujo relacionado en navegadores

Los mismos flujos de búsqueda, solicitud, retiro, campana y administración se repitieron sobre `ae333f7` en Firefox 162, Chrome 158 y Edge 158 como parte de la TC-47. Ver `docs/pruebas_navegadores.md`.

## Resultado

- **10 de 11 pasos aprobados** sobre `ae333f7`; ningún defecto nuevo en los casos afectados.
- CP-06 queda pendiente de los datos de prueba.
- Observaciones no bloqueantes reportadas al SM: filtros apilados en Firefox y encabezados del Reporte partidos a media palabra (ver TC-47).

Las capturas están en `docs/capturas/TC-56/`. No se incluyen contraseñas.
