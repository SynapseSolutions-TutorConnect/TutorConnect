# TutorConnect · Guion de la demostración final (T30 · TC-32)

- **Sitio:** https://tutorconnect-27df0.web.app (versión `qa 7d2a2ad`)
- **Duración:** 9 min de demostración + 1 min de margen (máximo 10 min)
- **Presentación:** `docs/presentacion/TutorConnect_Presentacion_Final.pptx` (y su PDF)
- **Datos previos:** ejecutar `sql/datos_demo.sql` en el SQL Editor de Supabase **el mismo día** de la demo y revisar que su comprobación devuelva lo esperado.
- **Cuentas:** solo cuentas de prueba ficticias. Las contraseñas **no** van en este documento ni en pantalla: se comparten por el chat privado del equipo y cada presentador inicia sesión antes de su turno.

## Preparación (antes de empezar)

| Qué | Cómo |
|---|---|
| Navegador A | Chrome, sesión de **coordinacion@pachuca.tecnm.mx** |
| Navegador B | Chrome en otra ventana o perfil, sesión de **profesor1@pachuca.tecnm.mx** |
| Navegador C | Firefox, sesión de **estudiante5@pachuca.tecnm.mx** |
| Navegador D | Edge, sesión de **estudiante2@pachuca.tecnm.mx** (para la doble reserva) |
| Paso 1 | Una ventana privada sin sesión, en la pantalla de registro |
| Pasos 6 y 7 | **estudiante3@pachuca.tecnm.mx** en otra ventana privada |
| Zoom | 110 % en todas las ventanas, para que se lea en el proyector |

## Guion

| # | Minuto | Presenta | Qué se muestra | Usuario | Requisito | Probado |
|---|---|---|---|---|---|---|
| 1 | 0:00 – 1:00 | Carlos | Registro con un correo `@gmail.com`: aparece «Acceso restringido a cuentas institucionales». Después, registro correcto con un correo `@pachuca.tecnm.mx` nuevo y llegada al panel. | Ventana privada | RN-01, RF-001 | ☐ |
| 2 | 1:00 – 2:15 | Gamaliel | Administración → Catálogo: agregar una materia. Postulaciones: aprobar la de estudiante5 en «Cálculo Integral». | coordinacion | RF-002, RF-003 | ☐ |
| 3 | 2:15 – 3:15 | Edgar | Mi agenda → «+ Publicar nuevo horario»: un bloque **presencial** (con aula) y uno **virtual**, ambos dentro de más de 24 h. | profesor1 | RF-004 | ☐ |
| 4 | 3:15 – 4:45 | Ximena | Buscar → Bases de Datos: aparece el bloque virtual. En los navegadores C y D se pulsa «Confirmar solicitud» casi al mismo tiempo: uno queda Pendiente y el otro ve «Este horario ya fue reservado». | estudiante5 y estudiante2 | RF-005, RN-04 | ☐ |
| 5 | 4:45 – 5:45 | Edgar | Mis solicitudes → Como asesor → Pendientes: «Aceptar y adjuntar enlace» con un enlace `https://`. El estudiante ve la cita en Próximas con el enlace y el aviso en la campana. | profesor1 → estudiante5 | RF-006, RF-011 | ☐ |
| 6 | 5:45 – 6:30 | Yael | Mis solicitudes → Próximas: la cita «DEMO · … (cita a menos de 48 h)» tiene el botón Cancelar bloqueado; se explica la regla de 48 h. | estudiante3 | RF-008, RN-06 | ☐ |
| 7 | 6:30 – 8:00 | Yael | El asesor marca como **Realizada** la cita «DEMO · … (cita terminada)». El estudiante, en Completadas, la califica con **4 estrellas** y se ve el promedio actualizado del asesor. | profesor1 → estudiante3 | RF-009, RF-010 | ☐ |
| 8 | 8:00 – 9:00 | Gamaliel | Administración → Reporte de asesorías: «Este mes» → «Generar reporte»; se leen las tarjetas y la tabla por materia. | coordinacion | RF-012 | ☐ |
| — | 9:00 – 10:00 | Todos | Margen para preguntas o para repetir un paso. | — | — | — |

> La columna **Probado** se marca con ✔ y la fecha solo después de recorrer ese paso en el ensayo con los datos de `sql/datos_demo.sql`.

## Reparto de la presentación (13 diapositivas)

| Diapositivas | Presenta |
|---|---|
| 1 Portada · 2 Problema · 3 Encuesta | Gamaliel |
| 4 Objetivos · 5 Proceso TO-BE | Ximena |
| 6 Alcance · 7 Arquitectura | Edgar |
| 8 Modelo de datos · 9 Scrum y Jira | Carlos |
| 10 Resultados de pruebas | Yael |
| 11 Entrega, capacitación y documentación | Ximena |
| 12 Limitaciones y trabajo futuro · 13 Cierre y preguntas | Yael |

Durante la revisión, Gamaliel llena el **formato de registro de la revisión** (`docs/presentacion/TutorConnect_Registro_Revision.pdf`): preguntas del docente, observaciones, decisión de aceptación y pendientes.

## Plan B (si falla internet, Firebase o Supabase)

1. **Sin sitio:** mostrar las capturas reales de cada flujo, que ya están en el repositorio:
   - Búsqueda, solicitud, aceptación con enlace, cancelación y calificación: `docs/capturas/TC-56/` (regresión del 08/12/2026, 16 capturas).
   - Los mismos flujos en Firefox, Chrome y Edge, incluido el panel de administración y el reporte: `docs/capturas/TC-47/` (31 capturas).
2. **Video de respaldo:** grabar el ensayo completo de los 8 pasos (5 a 10 min) y dejar el enlace en un comentario de TC-32. *Pendiente: se graba en el ensayo, con las sesiones iniciadas por el equipo.*
3. **Si falla un solo paso:** decir qué se esperaba, mostrar su captura y seguir con el siguiente sin intentar arreglarlo en vivo.

## Después de la demo

- Si se quiere dejar limpio el ambiente: volver a ejecutar solo el bloque 1 de `sql/datos_demo.sql` (limpieza de `DEMO ·`).
- La materia agregada en el paso 2 y la cuenta creada en el paso 1 se desactivan o se dejan como datos de prueba, según decida el equipo.
