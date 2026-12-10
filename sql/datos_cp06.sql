-- =====================================================================
-- TC-51: Datos de prueba reproducibles para CP-06 (HU-009 · Calificar)
-- Proyecto: TutorConnect - TecNM Campus Pachuca
--
-- QUÉ CREA ESTE SCRIPT:
--   1. Dos franjas pasadas de profesor1@pachuca.tecnm.mx en Bases de Datos
--      (a las 09:00, hora de Ciudad de México):
--      - Hace 3 días (dentro del plazo vigente de 7 días para calificar).
--      - Hace 8 días (plazo de 7 días expirado).
--   2. Dos solicitudes de estudiante3@pachuca.tecnm.mx en estado 'Realizada',
--      sin filas en la tabla evaluacion.
--
-- REQUISITOS Y EJECUCIÓN:
--   - Ejecutar en el SQL Editor de Supabase con el rol postgres.
--   - Haber ejecutado previamente esquema.sql y datos_prueba.sql.
--   - Es idempotente: limpia primero los registros 'CP06 ·%' anteriores.
--
-- CÓMO COMPROBARLO:
--   - La consulta final sobre v_mis_citas (simulando a estudiante3) debe
--     devolver exactamente 2 filas:
--       * Hace 3 días -> estado: Realizada | estado_mostrado: Realizada | puede_calificar: true
--       * Hace 8 días -> estado: Realizada | estado_mostrado: Cerrada sin evaluar | puede_calificar: false
-- =====================================================================

BEGIN;

-- 1. Limpieza idempotente de ejecuciones previas de CP-06
-- (Al borrar solicitud_asesoria se elimina en cascada cualquier fila en evaluacion)
DELETE FROM public.solicitud_asesoria
WHERE id_disponibilidad IN (
  SELECT id_disponibilidad
  FROM public.franja_disponibilidad
  WHERE ubicacion_presencial LIKE 'CP06 ·%'
);

DELETE FROM public.franja_disponibilidad
WHERE ubicacion_presencial LIKE 'CP06 ·%';

-- 2. Insertar las 2 franjas pasadas (hace 3 días y hace 8 días a las 09:00)
INSERT INTO public.franja_disponibilidad (
  id_asesor,
  id_materia,
  fecha,
  hora_inicio,
  modalidad,
  ubicacion_presencial
)
SELECT
  u.id_usuario,
  m.id_materia,
  (now() AT TIME ZONE 'America/Mexico_City')::DATE - datos.dias_atras,
  TIME '09:00',
  'Presencial',
  datos.etiqueta
FROM (
  VALUES
    (3, 'CP06 · Realizada hace 3 días'),
    (8, 'CP06 · Realizada hace 8 días')
) AS datos(dias_atras, etiqueta)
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

-- 3. Insertar una solicitud 'Realizada' de estudiante3 por cada franja (sin evaluación)
INSERT INTO public.solicitud_asesoria (
  id_estudiante,
  id_disponibilidad,
  estado
)
SELECT
  est.id_usuario,
  f.id_disponibilidad,
  'Realizada'
FROM public.franja_disponibilidad AS f
JOIN public.usuario AS u
  ON u.id_usuario = f.id_asesor
  AND u.correo_institucional = 'profesor1@pachuca.tecnm.mx'
JOIN public.usuario AS est
  ON est.correo_institucional = 'estudiante3@pachuca.tecnm.mx'
WHERE f.ubicacion_presencial LIKE 'CP06 ·%'
  AND NOT EXISTS (
    SELECT 1
    FROM public.solicitud_asesoria AS s
    WHERE s.id_disponibilidad = f.id_disponibilidad
  );

COMMIT;

-- 4. Comprobación en v_mis_citas simulando la sesión de estudiante3@pachuca.tecnm.mx
BEGIN;

SELECT
  set_config(
    'request.jwt.claims',
    json_build_object(
      'sub', id_usuario::text,
      'email', correo_institucional,
      'role', 'authenticated'
    )::text,
    true
  ),
  set_config('request.jwt.claim.sub', id_usuario::text, true)
FROM public.usuario
WHERE correo_institucional = 'estudiante3@pachuca.tecnm.mx';

SELECT
  id_solicitud_asesoria,
  nombre_materia,
  fecha,
  hora_inicio,
  ubicacion_presencial,
  estado,
  estado_mostrado,
  puede_calificar,
  puntuacion
FROM public.v_mis_citas
WHERE ubicacion_presencial LIKE 'CP06 ·%'
ORDER BY fecha DESC;

COMMIT;