# Ficha de Resultados de Pruebas — T27 (Yael)

- **Sitio evaluado:** https://synapsesolutions-tutorconnect.github.io/TutorConnect/
- **Ejecutor:** Yael Hernández Jiménez
- **Declaración de revisión cruzada:** Confirmo que no programé ni implementé ninguna de las funciones del sistema evaluadas en estas pruebas.

---

## 1. ESC-002 — Solicitud sobre bloque libre
- **Estado:** ✅ Aprobada
- **Fecha real de ejecución:** 24/11/2026
- **Usuarios de prueba:**
  - Asesor: `profesor1@pachuca.tecnm.mx`
  - Estudiante 1 (solicitante): `estudiante2@pachuca.tecnm.mx`
  - Estudiante 2 (búsqueda simultánea): `estudiante3@pachuca.tecnm.mx`
- **IDs utilizados:** Franja ID `141` | Solicitud ID `137` (`Bases de Datos`, `26/11/2026`, `07:00 - 08:00`, Virtual)
- **Pasos ejecutados:**
  1. Como asesor (`profesor1`), se publicó una franja libre con más de 24 horas de anticipación.
  2. Como `estudiante2`, con la pestaña *Network* abierta (`Keep log`), se buscó la materia y se confirmó la solicitud sobre la franja `141`.
  3. Se verificó el estado en *Mis solicitudes* (`estudiante2`), en *Mi agenda* (`profesor1`) y en *Buscar asesoría* iniciando sesión con `estudiante3`.
- **Resultado obtenido:** La solicitud `137` se creó en estado `Pendiente`; en la agenda del asesor la franja `141` cambió de `Libre` a `Congelado` y dejó de mostrarse en los resultados de búsqueda para `estudiante3`. La petición `rpc/solicitar_asesoria` respondió en **172 ms** (≤ 2000 ms).
- **Evidencias:** `ESC-002-01-franja-libre.jpeg`, `ESC-002-02-solicitud-pendiente.jpeg`, `ESC-002-03-franja-congelada.jpeg`, `ESC-002-04-no-disponible-segundo-estudiante.jpeg`, `ESC-002-05-tiempo-network.jpeg`.

---

## 2. RN-04 — Doble reserva y liberación por rechazo y cancelación
- **Estado:** ✅ Aprobada
- **Fecha real de ejecución:** 24/11/2026 (concurrencia) y 03/12/2026 (liberación por rechazo y cancelación sobre la misma franja)
- **Usuarios de prueba:**
  - Asesores de prueba: `profesor1@pachuca.tecnm.mx` (`Profesor de prueba 1`) y `profesor 3`
  - Estudiantes de prueba: `estudiante2@pachuca.tecnm.mx` y `estudiante3@pachuca.tecnm.mx`
- **IDs y estados confirmados:**
  - *Concurrencia (doble reserva):* Franja ID `153` (`Calculo diferencial`, Materia ID `39`, `Profesor de prueba 1`, `26/11/2026`, `08:00 - 09:00`, Virtual).
  - *Liberación por rechazo:* Franja ID `172` (`Base de Datos`, `profesor 3`, `05/12/2026`, `16:00 - 17:00`, Virtual) / Solicitud ID `145` → tras ser rechazada por el asesor (estado `Rechazada`), la franja `172` volvió a estar disponible (`1 horario disponible`) en *Buscar asesoría*.
  - *Liberación por cancelación:* Misma Franja ID `172` (`Base de Datos`, `profesor 3`, `05/12/2026`, `16:00 - 17:00`, Virtual) / Solicitud ID `146` → tras reservarse nuevamente y retirarse por el estudiante (estado `Cancelada`), la misma franja `172` volvió a quedar disponible (`1 horario disponible`) en *Buscar asesoría*.
- **Pasos ejecutados:**
  1. Se abrió *Buscar asesoría* simultáneamente en dos navegadores (`estudiante2` y `estudiante3`) sobre la misma franja libre `153` (`26/11/2026`, `08:00 - 09:00`).
  2. `estudiante2` confirmó primero la reserva; sin recargar la página, `estudiante3` intentó confirmar el mismo horario.
  3. Sobre la Franja `172` (`05/12/2026`, `16:00 - 17:00`), un estudiante envió la solicitud `145` y el asesor (`profesor 3`) la rechazó; se comprobó en paralelo la tarjeta en estado `Rechazada` y la disponibilidad inmediata de la franja en *Buscar asesoría*.
  4. Sobre esa misma Franja `172`, se generó la solicitud `146`, el estudiante la canceló desde *Mis solicitudes* y se comprobó en paralelo la tarjeta en estado `Cancelada` junto con la reaparición del horario en *Buscar asesoría*.
- **Resultado obtenido:** El segundo navegador recibió el bloqueo *«Este horario ya no está disponible.»*. Tanto tras el rechazo del asesor como tras la cancelación del estudiante, exactamente la misma Franja `172` se liberó y volvió a mostrarse disponible para reservar.
- **Evidencias:** `RN-04-01-primera-reserva.jpeg`, `RN-04-02-segunda-reserva-rechazada.jpeg`, `RN-04-03-franja-liberada-por-rechazo.jpeg`, `RN-04-04-franja-liberada-por-cancelacion.jpeg`.

---

## 3. RN-09 / RN-10 — Cita sin cierre a las 48 h y ventana mínima de 24 h
- **Estado:** ✅ Aprobada
- **Fecha real de ejecución:** 25/11/2026 y 03/12/2026
- **Usuarios de prueba:**
  - Asesor: `profesor1@pachuca.tecnm.mx`
  - Estudiante: `estudiante2@pachuca.tecnm.mx`
- **IDs y datos utilizados:**
  - *RN-09 (Cierre > 48 h):* Cita pasada (`Base de Datos`, `Profesor de prueba 1`, fecha `10/11/2026`, `18:00 - 19:00`, Presencial), comprobada el `03/12/2026` a las `17:40 h` en *Mis solicitudes → Historial*.
  - *RN-10 (Publicación < 24 h):* Ejecutada el `25/11/2026` a las `20:15 h` intentando publicar un bloque para el `26/11/2026` de `09:00 - 10:00 h` (**`12 h 45 min` de anticipación**, `Calculo diferencial`, Materia ID `39`, Virtual).
  - *RN-10 (Solicitud < 24 h):* Ejecutada el `03/12/2026` a las `17:22:40 h` sobre la Franja ID `171` (`Base de Datos`, Materia ID `36`, programada para el `04/12/2026` a las `17:00 h`, a `23 h 37 min` de anticipación).
- **Pasos ejecutados:**
  1. Se verificó en *Mis solicitudes → Historial* (con la sección *Horario y detalles* desplegada y la hora del sistema visible) el estado de una cita cuya hora de finalización superó las 48 horas sin cierre.
  2. Como asesor (`profesor1`), se intentó publicar un horario para el `26/11/2026` de `09:00 - 10:00` con menos de 24 horas de anticipación.
  3. Como estudiante (`estudiante2`), se filtró la materia y fecha `04/12/2026` en *Buscar asesoría* y se ejecutó `db.rpc('solicitar_asesoria', { p_id_disponibilidad: 171 })` desde la consola del sitio publicado.
- **Resultado obtenido:**
  - **RN-09:** La cita vencida aparece registrada automáticamente con estado `Sin registro` al haber transcurrido más de 48 horas desde su finalización.
  - **RN-10:** Se bloqueó la publicación con menos de 24 horas (*«Publica tus horarios con más de 24 horas de anticipación.»*); en *Buscar asesoría* la Franja `171` quedó oculta (`0 horarios disponibles`) y el intento directo vía RPC fue rechazado con HTTP `400` y el mensaje *«Solo puedes solicitar horarios con más de 24 horas de anticipación.»*.
- **Evidencias:** `RN-09-01-cita-sin-registro.jpeg`, `RN-10-01-publicacion-menor-24h.jpeg`, `RN-10-02-solicitud-menor-24h.jpeg`.

---

## 4. RNF-002 — Cumplimiento responsive (Matriz T24)
- **Estado:** ✅ Aprobada
- **Fecha real de ejecución:** 25/11/2026
- **Usuarios de prueba:** `estudiante2@pachuca.tecnm.mx`
- **Pasos ejecutados:** Se inspeccionaron las vistas publicadas en GitHub Pages utilizando DevTools en resolución móvil (`360 x 800 px`), tablet (`768 px`) y escritorio (`1440 px`).
- **Resultado obtenido:** Diseño adaptable sin desbordamientos horizontales; menús colapsables y tarjetas correctamente apiladas en pantalla móvil.
- **Evidencia:** `RNF-002-01-responsive-movil.jpeg`.

---

## 5. RNF-003 — Tiempo de respuesta de operaciones (≤ 2000 ms)
- **Estado:** ⏳ Parcial (a la espera de los tiempos de ESC-003, ESC-004 y ESC-005 para consolidar la tabla completa)
- **Fecha real de ejecución:** 24/11/2026
- **Medición aportada (ESC-002):**
  - Operación: `rpc/solicitar_asesoria` (Solicitud ID `137`, Franja ID `141`)
  - Estado HTTP: `200` / `204`
  - Tiempo registrado en *Network → Time*: **172 ms** (Cumple ≤ 2000 ms)