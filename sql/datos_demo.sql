-- =====================================================================
-- T30 (TC-32): Datos para la demostración final de TutorConnect
-- Proyecto: TutorConnect - TecNM Campus Pachuca
--
-- QUÉ PREPARA ESTE SCRIPT (para los pasos del guion docs/guion_demo.md):
--   Paso 2 · Una postulación PENDIENTE de estudiante5@pachuca.tecnm.mx como
--            tutor par en «Cálculo Integral», para que el
--            coordinador la apruebe en vivo.
--   Paso 6 · Una cita ACEPTADA de estudiante3 con profesor1 (Bases de Datos)
--            para MAÑANA a las 12:00: faltan menos de 48 h, así que el botón
--            «Cancelar» aparece bloqueado.
--   Paso 7 · Una cita ACEPTADA de estudiante3 con profesor1 que terminó AYER
--            a las 17:00: el asesor la puede marcar como Realizada y luego el
--            estudiante la califica.
--   Los pasos 1, 3, 4, 5 y 8 se hacen en vivo y no necesitan datos previos;
--   el reporte (paso 8) usa el historial que ya existe en la base.
--
-- REQUISITOS Y EJECUCIÓN:
--   - Ejecutar en el SQL Editor de Supabase con el rol postgres, el mismo día
--     de la demostración (las fechas se calculan a partir de hoy, hora de
--     Ciudad de México). Si la demo es otro día, volver a ejecutarlo.
--   - Usa cuentas de prueba que ya existen: profesor1, estudiante3, estudiante5
--     y coordinacion. No crea usuarios ni contiene contraseñas.
--   - Es idempotente: primero borra lo que haya dejado una ejecución anterior
--     (franjas con ubicación 'DEMO ·%' y sus solicitudes).
--   - No toca los datos de ESC3 ni de CP06.
-- =====================================================================

BEGIN;

-- 1. Limpieza de ejecuciones anteriores
--    (al borrar la solicitud se borra en cascada su evaluación, si la hubo)
DELETE FROM public.solicitud_asesoria
WHERE id_disponibilidad IN (
  SELECT id_disponibilidad FROM public.franja_disponibilidad
  WHERE ubicacion_presencial LIKE 'DEMO ·%'
);

DELETE FROM public.franja_disponibilidad
WHERE ubicacion_presencial LIKE 'DEMO ·%';

-- 2. Postulación pendiente para el paso 2 (si ya existía, vuelve a Pendiente)
INSERT INTO public.asesor_materia (id_asesor, id_materia, estado_autorizacion)
SELECT u.id_usuario, m.id_materia, 'Pendiente'
FROM public.usuario AS u
JOIN public.materia AS m
  ON m.nombre_materia = 'Cálculo Integral'
 AND m.estado_activo
WHERE u.correo_institucional = 'estudiante5@pachuca.tecnm.mx'
ON CONFLICT (id_asesor, id_materia) DO UPDATE
SET estado_autorizacion      = 'Pendiente',
    id_coordinador_aprobador = NULL,
    fecha_dictamen           = NULL,
    fecha_solicitud          = now();

-- 3. Dos franjas presenciales de profesor1 en Bases de Datos
INSERT INTO public.franja_disponibilidad (
  id_asesor, id_materia, fecha, hora_inicio, modalidad, ubicacion_presencial
)
SELECT
  u.id_usuario,
  m.id_materia,
  (now() AT TIME ZONE 'America/Mexico_City')::DATE + datos.dias,
  datos.hora,
  'Presencial',
  datos.etiqueta
FROM (
  VALUES
    ( 1, TIME '12:00', 'DEMO · Edificio K, aula K-3 (cita a menos de 48 h)'),
    (-1, TIME '16:00', 'DEMO · Edificio K, aula K-3 (cita terminada)')
) AS datos(dias, hora, etiqueta)
JOIN public.usuario AS u
  ON u.correo_institucional = 'profesor1@pachuca.tecnm.mx'
JOIN public.asesor_materia AS a
  ON a.id_asesor = u.id_usuario
 AND a.estado_autorizacion = 'Aprobada'
JOIN public.materia AS m
  ON m.id_materia = a.id_materia
 AND m.nombre_materia = 'Bases de Datos'
 AND m.estado_activo
ON CONFLICT (id_asesor, fecha, hora_inicio) DO NOTHING;

-- 4. Una solicitud Aceptada de estudiante3 en cada franja DEMO
INSERT INTO public.solicitud_asesoria (id_estudiante, id_disponibilidad, estado)
SELECT est.id_usuario, f.id_disponibilidad, 'Aceptada'
FROM public.franja_disponibilidad AS f
JOIN public.usuario AS est
  ON est.correo_institucional = 'estudiante3@pachuca.tecnm.mx'
WHERE f.ubicacion_presencial LIKE 'DEMO ·%'
  AND NOT EXISTS (
    SELECT 1 FROM public.solicitud_asesoria AS s
    WHERE s.id_disponibilidad = f.id_disponibilidad
  );

COMMIT;

-- 5. Comprobación vista por el asesor (profesor1): debe devolver 2 filas
--    · cita a menos de 48 h  -> estado Aceptada, puede_cancelar = false
--    · cita terminada        -> estado Aceptada, puede_marcar  = true
BEGIN;

SELECT
  set_config('request.jwt.claims',
             json_build_object('sub', id_usuario::text, 'email', correo_institucional,
                               'role', 'authenticated')::text, true),
  set_config('request.jwt.claim.sub', id_usuario::text, true)
FROM public.usuario
WHERE correo_institucional = 'profesor1@pachuca.tecnm.mx';

SELECT id_solicitud_asesoria, nombre_materia, fecha, hora_inicio,
       ubicacion_presencial, estado, puede_cancelar, puede_marcar
FROM public.v_mis_citas
WHERE ubicacion_presencial LIKE 'DEMO ·%'
ORDER BY fecha DESC;

ROLLBACK;

-- Postulación del paso 2: debe salir 1 fila en estado Pendiente
SELECT u.correo_institucional, m.nombre_materia, a.estado_autorizacion
FROM public.asesor_materia AS a
JOIN public.usuario AS u ON u.id_usuario = a.id_asesor
JOIN public.materia AS m ON m.id_materia = a.id_materia
WHERE u.correo_institucional = 'estudiante5@pachuca.tecnm.mx'
  AND m.nombre_materia = 'Cálculo Integral';
