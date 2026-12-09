# TC-56 · Regresión después de la corrección TC-61

## Datos

- Responsable: Ximena Alcántara Omaña · Revisor: Gamaliel Jiménez Oropeza.
- Versión probada: `qa`, commit **`ae333f7`** (merge del PR #49, corrección de la TC-61).
- Entorno: Firebase Hosting, https://tutorconnect-27df0.web.app
- Fecha: 08/12/2026, de 20:12 a 20:26 y CP-06 de 21:33 a 21:38 (hora de Pachuca).
- Navegador: navegador integrado (Chromium), ventana de 1280 × 800 px; la revisión de «Administración» se hizo en 1440 × 900 px.
- Cuentas: estudiante2 (asesora), estudiante3 (estudiante) y coordinación.

## Datos de prueba creados

- Franja nueva publicada por estudiante2: **viernes 11/12/2026, 12:00–13:00, Estructuras de Datos, Virtual**. Se usó un día con más de 48 h de anticipación para poder cancelar. Los horarios del 9/12 ya no servían porque faltaban menos de 24 h.
- Al terminar, la franja quedó **Libre** otra vez.
- CP-06: se volvió a correr `sql/datos_cp06.sql` a las 21:33 con autorización del SM. Nuevos IDs: **181** (hace 3 días, se puede calificar) y **180** (hace 8 días, Cerrada sin evaluar). Al borrar las filas anteriores se borró también la calificación previa de CP-06, por eso profesor1 bajó de 10 a 9 evaluaciones; no es un defecto.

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
| CP-06 | Recrear datos con `sql/datos_cp06.sql` (21:33) | postgres (SQL Editor) | 2 filas para estudiante3 | **ID 181** · 05/12/2026 09:00 · Realizada · puede_calificar **true**; **ID 180** · 30/11/2026 09:00 · Cerrada sin evaluar · puede_calificar **false** | ✅ | TC56-10-cp06-datos-recreados.jpg |
| CP-06 | Promedio de profesor1 «antes» | postgres (SQL Editor) | Baja de 10 a 9 evaluaciones al borrar la calificación anterior de CP-06 (aviso del SM) | **4.1** con **9** evaluaciones (4.11) | ✅ | TC56-11-cp06-promedio-antes.jpg |
| CP-06 | Ver plazo y botón | estudiante3 | La cita 181 muestra el plazo y «Calificar asesoría»; la 180 no tiene botón | 181: «Quedan 3 días para calificar · hasta el sáb 12 de dic, 10:00 a.m.» con botón; 180: Cerrada sin evaluar, sin botón | ✅ | TC56-12-cp06-calificar-disponible.jpg |
| CP-06 | Calificar 5 estrellas | estudiante3 | Cuadro de 1 a 5 estrellas sin texto libre | «5 de 5 estrellas» → Enviar calificación | ✅ | TC56-13-cp06-cinco-estrellas.jpg |
| CP-06 | Cita evaluada | estudiante3 | Pasa a Evaluada y ya no deja calificar otra vez | Evaluada ★★★★★, sin botón de calificar | ✅ | TC56-14-cp06-evaluada.jpg |
| CP-06 | Promedio de profesor1 «después» | postgres (SQL Editor) | Sube con la nueva calificación | **4.2** con **10** evaluaciones (4.20) | ✅ | TC56-15-cp06-promedio-despues.jpg |

## Flujo relacionado en navegadores

Los mismos flujos de búsqueda, solicitud, retiro, campana y administración se repitieron sobre `ae333f7` en Firefox 162, Chrome 158 y Edge 158 como parte de la TC-47. Ver `docs/pruebas_navegadores.md`.

## Resultado

- **16 de 16 pasos aprobados** sobre `ae333f7` (CP-04, CP-05, TC-61 y CP-06); ningún defecto nuevo en los casos afectados.
- Observaciones no bloqueantes reportadas al SM: filtros apilados en Firefox y encabezados del Reporte partidos a media palabra (ver TC-47).

Las capturas están en `docs/capturas/TC-56/`. No se incluyen contraseñas.
