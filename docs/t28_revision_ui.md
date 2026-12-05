# T28 · TC-44, TC-45 y TC-46

Base inicial: qa, commit 5011eef507a2c3b3982836d83195e0d4aa1dad87. Posteriormente se integraron actualizaciones de qa en la rama EdgarCharrez/t28.

## Cambios

- TC-44: aviso de conexión con icono, colores institucionales y un solo mensaje al fallar el inicio de sesión. Reintentar consulta la conexión sin volver a enviar credenciales ni registrar cuentas. La recuperación conserva los campos. También se aplica el estilo al error de consulta de carreras del registro.
- TC-45: se conserva un único título principal en Solicitudes y se distinguen las secciones «Como estudiante» y «Como asesor» mediante subtítulos de menor jerarquía.
- TC-46: iconos SVG decorativos con texto visible, opción activa y foco visibles en las navegaciones de las siete pantallas protegidas. Se conservan los atributos de autorización y las rutas existentes.

## Verificación local (25/11/2026)

Chrome automatizado, respuestas de Supabase y roles simulados. No son pruebas de permisos de la base de datos ni evidencia final sobre GitHub Pages.

- Sintaxis de los dos archivos JavaScript modificados/agregados.
- Login: fallo de red, un único aviso, Reintentar, recuperación, conservación del correo y ausencia de reenvío automático de credenciales.
- Login: un intento posterior con credenciales inválidas oculta el aviso anterior y muestra el error de credenciales.
- Registro: fallo de consulta de carreras y recuperación por Reintentar.
- Solicitudes: título principal único, iconos y enlaces restringidos ocultos para tres roles simulados.
- Navegación de Panel, Buscar, Agenda, Perfil, Postulación y Administración: iconos y ausencia de desbordamiento horizontal.
- Anchos comprobados: 360, 768 y 1440 px.
- Contraste calculado de texto/fondo: navegación 9.26:1, hover 8.80:1, opción activa 11.41:1, aviso 9.90:1 y recuperación 8.70:1.

## Validación manual en Codespace

Ambiente: vista previa del Codespace, puerto 8000, rama `EdgarCharrez/t28`.
Estas evidencias corresponden a la vista previa de la rama; no acreditan un despliegue en GitHub Pages.
Dimensiones utilizadas: 360 × 900, 768 × 900 y 1440 × 900 px.

### TC-44 · Aviso flotante de conexión

Se ejecutó un intento de inicio de sesión con una cuenta de prueba y la red en Offline.
El aviso flotante se muestra completo en los tres tamaños, con texto legible y botón Reintentar.
Las capturas de 768 y 1440 muestran el mensaje posterior a reintentar sin conexión.
Al volver a No throttling y pulsar Reintentar, aparece el mensaje verde de conexión recuperada.
El formulario conserva sus campos y permanece en Inicio de sesión.

| Evidencia | Captura |
|---|---|
| Aviso flotante, 360 | [Ver captura](capturas/t28/TC-44-aviso-flotante-360.png) |
| Reintento sin conexión, 768 | [Ver captura](capturas/t28/TC-44-aviso-flotante-768.png) |
| Reintento sin conexión, 1440 | [Ver captura](capturas/t28/TC-44-aviso-flotante-1440.png) |
| Recuperación, 1440 | [Ver captura](capturas/t28/TC-44-recuperacion-1440.png) |

`t24Recargar()` en Index consulta las carreras del formulario de Registro.
La evidencia de TC-44 se obtuvo mediante el botón Iniciar sesión en Offline.

Registro: Edgar comprobó manualmente el fallo de consulta de carreras
con Offline mediante t24Recargar(). Al volver a No throttling y pulsar
Reintentar, desapareció el error y el selector Carrera volvió a mostrar
opciones. No se envió el formulario.

### TC-45 · Títulos en Solicitudes

Las capturas muestran un único título principal y los subtítulos visibles
«Como estudiante» y «Como asesor».
Se revisaron ambas secciones en los tres anchos.
La comprobación `document.documentElement.scrollWidth > window.innerWidth`
mostró `false` en las capturas.

| Ancho | Como estudiante | Como asesor |
|---|---|---|
| 360 | [Captura](capturas/t28/TC-45-solicitudes-360.png) | [Captura](capturas/t28/TC-45-solicitudes-asesor-360.png) |
| 768 | [Captura](capturas/t28/TC-45-solicitudes-768.png) | [Captura](capturas/t28/TC-45-solicitudes-asesor-768.png) |
| 1440 | [Captura](capturas/t28/TC-45-solicitudes-1440.png) | [Captura](capturas/t28/TC-45-solicitudes-asesor-1440.png) |

### TC-46 · Navegación por rol

Se capturó Inicio (`panel.html`) con cuentas de Estudiante, Profesor y Coordinador.
Las imágenes muestran iconos con texto, Inicio resaltado y el menú móvil abierto.
La comprobación de desbordamiento horizontal mostró `false` en los tres tamaños.
Edgar confirmó que el enlace Administración abre la pantalla correspondiente
y que Administración queda resaltada al acceder.

Las capturas de Coordinador corresponden a Inicio, no a `admin.html`.
Estas evidencias visuales no constituyen una prueba de permisos del servidor.

| Rol | 360 | Menú abierto, 360 | 768 | 1440 |
|---|---|---|---|---|
| Estudiante | [Captura](capturas/t28/TC-46-estudiante-360.png) | [Captura](capturas/t28/TC-46-estudiante-menu-360.png) | [Captura](capturas/t28/TC-46-estudiante-768.png) | [Captura](capturas/t28/TC-46-estudiante-1440.png) |
| Profesor | [Captura](capturas/t28/TC-46-profesor-360.png) | [Captura](capturas/t28/TC-46-profesor-menu-360.png) | [Captura](capturas/t28/TC-46-profesor-768.png) | [Captura](capturas/t28/TC-46-profesor-1440.png) |
| Coordinador | [Captura](capturas/t28/TC-46-coordinador-panel-360.png) | [Captura](capturas/t28/TC-46-coordinador-panel-menu-360.png) | [Captura](capturas/t28/TC-46-coordinador-panel-768.png) | [Captura](capturas/t28/TC-46-coordinador-panel-1440.png) |
Verificación funcional confirmada por Edgar con Estudiante, Profesor y
Coordinador: el menú móvil abre y cierra, los enlaces llevan al destino
correcto, Tab y Shift+Tab recorren los controles con foco visible, Enter
activa las opciones y los enlaces ocultos no reciben foco.

## Estado de la entrega

Validación manual completada para TC-44, TC-45 y TC-46 en la vista previa
del Codespace. Se incluyen 22 capturas con enlaces verificados.

Pendiente:
- Enlazar las evidencias en Jira y actualizar el PR #41.
- Obtener la revisión y aprobación del PR hacia qa.
- Completar la integración qa → main y verificar GitHub Pages después
  del despliegue.

No se declara publicado el cambio ni cerradas las subtareas antes de
la revisión e integración.