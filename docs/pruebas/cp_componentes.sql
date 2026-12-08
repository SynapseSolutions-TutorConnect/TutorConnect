-- TutorConnect · Tema 4 · Práctica 1 · Pruebas de componentes CP-01, CP-02 y CP-03
-- Ejecuta las funciones RPC simulando al usuario (request.jwt.claims).
-- Todo el trabajo ocurre dentro de un bloque que se revierte al final:
-- no quedan franjas, solicitudes ni notificaciones en la base.
-- Los usuarios se buscan por correo; no se escriben UUID ni contraseñas.

create or replace function pg_temp.como(p_correo text) returns void language plpgsql as $f$
declare v uuid;
begin
  select id_usuario into v from usuario where correo_institucional = p_correo;
  perform set_config('request.jwt.claims', json_build_object('sub', v, 'role', 'authenticated')::text, true);
  perform set_config('request.jwt.claim.sub', v::text, true);
end $f$;

create or replace function pg_temp.intentar(q text) returns text language plpgsql as $f$
declare r text;
begin
  execute q into r;
  return 'OK' || coalesce(' (' || nullif(r, '') || ')', '');
exception when others then
  return 'ERROR: ' || sqlerrm;
end $f$;

-- primer bloque válido (07:00–20:00, en punto) en o después / antes de un instante, libre para los asesores dados
create or replace function pg_temp.bloque(p_desde timestamptz, p_hacia_atras boolean, p_asesores uuid[]) returns timestamp language plpgsql as $f$
declare t timestamp := date_trunc('hour', p_desde at time zone 'America/Mexico_City') + case when p_hacia_atras then interval '0 h' else interval '1 h' end;
begin
  loop
    if extract(hour from t) between 7 and 20
       and not exists (select 1 from franja_disponibilidad f where f.id_asesor = any(p_asesores) and f.fecha = t::date and f.hora_inicio = t::time)
       and (p_hacia_atras = false or timezone('America/Mexico_City', t) < p_desde)
       and (p_hacia_atras = true  or timezone('America/Mexico_City', t) >= p_desde) then
      return t;
    end if;
    t := t + case when p_hacia_atras then interval '-1 h' else interval '1 h' end;
  end loop;
end $f$;

create or replace function pg_temp.componentes()
returns table(caso text, paso text, esperado text, obtenido text, estado text)
language plpgsql as $f$
declare
  e2 uuid; e3 uuid; p1 uuid; tu uuid;
  mat_bd bigint; mat_fp bigint;
  tA timestamp; tB timestamp; tX timestamp; tY timestamp; tV timestamp;
  fA bigint; fB bigint; fC bigint; fV bigint; fX bigint; fY bigint;
  sV bigint; sX bigint; sY bigint; sA bigint;
  r text; n int;
begin
  select id_usuario into e2 from usuario where correo_institucional = 'estudiante2@pachuca.tecnm.mx';
  select id_usuario into e3 from usuario where correo_institucional = 'estudiante3@pachuca.tecnm.mx';
  select id_usuario into p1 from usuario where correo_institucional = 'profesor1@pachuca.tecnm.mx';
  select id_usuario into tu from usuario where correo_institucional = 'tutor1@pachuca.tecnm.mx';
  select id_materia into mat_bd from materia where nombre_materia = 'Bases de Datos' order by id_materia desc limit 1;
  select id_materia into mat_fp from materia where nombre_materia = 'Fundamentos de Programación' limit 1;

  begin  -- todo lo de aquí se revierte con la excepción final
    -- ---------------- CP-01 · solicitar_asesoria ----------------
    tA := pg_temp.bloque(now() + interval '72 h', false, array[p1, tu]);
    tB := pg_temp.bloque(now() + interval '2 h', false, array[p1]);
    if timezone('America/Mexico_City', tB) > now() + interval '24 h' then tB := pg_temp.bloque(now() + interval '24 h', true, array[p1]); end if;
    insert into franja_disponibilidad (id_asesor, id_materia, fecha, hora_inicio, modalidad) values (p1, mat_bd, tA::date, tA::time, 'Virtual') returning id_disponibilidad into fA;
    insert into franja_disponibilidad (id_asesor, id_materia, fecha, hora_inicio, modalidad) values (p1, mat_bd, tB::date, tB::time, 'Virtual') returning id_disponibilidad into fB;
    insert into franja_disponibilidad (id_asesor, id_materia, fecha, hora_inicio, modalidad) values (tu, mat_fp, tA::date, tA::time, 'Virtual') returning id_disponibilidad into fC;
    perform pg_temp.como('estudiante2@pachuca.tecnm.mx');

    r := pg_temp.intentar(format('select solicitar_asesoria(%s)::text', fB));
    caso:='CP-01'; paso:='1. Solicitar franja B (' || to_char(tB,'DD/MM HH24:MI') || ', ≤ 24 h)'; esperado:='Solo puedes solicitar horarios con más de 24 horas de anticipación.'; obtenido:=r;
    estado:=case when r like '%' || esperado || '%' then 'Aprobado' else 'Fallido' end; return next;

    r := pg_temp.intentar(format('select solicitar_asesoria(%s)::text', fA));
    sA := nullif(substring(r from '\((\d+)\)'), '')::bigint;
    caso:='CP-01'; paso:='2. Solicitar franja A (' || to_char(tA,'DD/MM HH24:MI') || ', > 24 h)'; esperado:='OK (devuelve el id de la solicitud)'; obtenido:=r;
    estado:=case when r like 'OK (%' then 'Aprobado' else 'Fallido' end; return next;

    select s.estado::text || ' · franja A en v_franjas_disponibles: ' || (select count(*) from v_franjas_disponibles v where v.id_disponibilidad = fA)
      into r from solicitud_asesoria s where s.id_solicitud_asesoria = sA;
    caso:='CP-01'; paso:='3. Estado de la solicitud y disponibilidad de A'; esperado:='Pendiente · franja A en v_franjas_disponibles: 0'; obtenido:=coalesce(r,'sin solicitud');
    estado:=case when r = esperado then 'Aprobado' else 'Fallido' end; return next;

    r := pg_temp.intentar(format('select solicitar_asesoria(%s)::text', fC));
    caso:='CP-01'; paso:='4. Solicitar franja C (otro asesor, misma hora que A)'; esperado:='Ya tienes un compromiso agendado a esa misma hora.'; obtenido:=r;
    estado:=case when r like '%' || esperado || '%' then 'Aprobado' else 'Fallido' end; return next;

    -- ---------------- CP-02 · resolver_solicitud ----------------
    tV := pg_temp.bloque(now() + interval '96 h', false, array[p1]);
    insert into franja_disponibilidad (id_asesor, id_materia, fecha, hora_inicio, modalidad) values (p1, mat_bd, tV::date, tV::time, 'Virtual') returning id_disponibilidad into fV;
    insert into solicitud_asesoria (id_estudiante, id_disponibilidad) values (e3, fV) returning id_solicitud_asesoria into sV;

    perform pg_temp.como('profesor2@pachuca.tecnm.mx');
    r := pg_temp.intentar(format('select resolver_solicitud(%s, true, %L)::text', sV, 'https://meet.google.com/abc-defg-hij'));
    caso:='CP-02'; paso:='1. profesor2 intenta aceptar una solicitud de profesor1'; esperado:='Esta solicitud no es tuya.'; obtenido:=r;
    estado:=case when r like '%' || esperado || '%' then 'Aprobado' else 'Fallido' end; return next;

    perform pg_temp.como('profesor1@pachuca.tecnm.mx');
    r := pg_temp.intentar(format('select resolver_solicitud(%s, true, null)::text', sV));
    caso:='CP-02'; paso:='2. Aceptar virtual sin enlace (NULL)'; esperado:='Debes ingresar el enlace de acceso virtual (https://...).'; obtenido:=r;
    estado:=case when r like '%' || esperado || '%' then 'Aprobado' else 'Fallido' end; return next;

    r := pg_temp.intentar(format('select resolver_solicitud(%s, true, %L)::text', sV, 'http://meet.google.com/abc'));
    caso:='CP-02'; paso:='3. Aceptar con «http://meet.google.com/abc»'; esperado:='Debes ingresar el enlace de acceso virtual (https://...).'; obtenido:=r;
    estado:=case when r like '%' || esperado || '%' then 'Aprobado' else 'Fallido' end; return next;

    r := pg_temp.intentar(format('select resolver_solicitud(%s, true, %L)::text', sV, 'https://'));
    caso:='CP-02'; paso:='4. Aceptar con «https://» (límite: sin dirección)'; esperado:='Debes ingresar el enlace de acceso virtual (https://...).'; obtenido:=r;
    estado:=case when r like '%' || esperado || '%' then 'Aprobado' else 'Fallido' end; return next;

    r := pg_temp.intentar(format('select resolver_solicitud(%s, true, %L)::text', sV, 'https://meet.google.com/abc-defg-hij'));
    caso:='CP-02'; paso:='5. Aceptar con «https://meet.google.com/abc-defg-hij»'; esperado:='OK'; obtenido:=r;
    estado:=case when r like 'OK%' then 'Aprobado' else 'Fallido' end; return next;

    select s.estado || ' · ' || coalesce(s.url_videollamada, 'sin enlace') into r from solicitud_asesoria s where s.id_solicitud_asesoria = sV;
    caso:='CP-02'; paso:='6. Estado y enlace guardados'; esperado:='Aceptada · https://meet.google.com/abc-defg-hij'; obtenido:=r;
    estado:=case when r = esperado then 'Aprobado' else 'Fallido' end; return next;

    -- ---------------- CP-03 · cancelar_asesoria (límite de 48 h) ----------------
    tX := pg_temp.bloque(now() + interval '48 h', true,  array[p1]);
    tY := pg_temp.bloque(now() + interval '48 h', false, array[p1]);
    insert into franja_disponibilidad (id_asesor, id_materia, fecha, hora_inicio, modalidad) values (p1, mat_bd, tX::date, tX::time, 'Virtual') returning id_disponibilidad into fX;
    insert into franja_disponibilidad (id_asesor, id_materia, fecha, hora_inicio, modalidad) values (p1, mat_bd, tY::date, tY::time, 'Virtual') returning id_disponibilidad into fY;
    insert into solicitud_asesoria (id_estudiante, id_disponibilidad, estado, url_videollamada) values (e3, fX, 'Aceptada', 'https://meet.google.com/abc-defg-hij') returning id_solicitud_asesoria into sX;
    insert into solicitud_asesoria (id_estudiante, id_disponibilidad, estado, url_videollamada) values (e3, fY, 'Aceptada', 'https://meet.google.com/abc-defg-hij') returning id_solicitud_asesoria into sY;
    select count(*) into n from notificacion where id_usuario = p1;

    perform pg_temp.como('estudiante3@pachuca.tecnm.mx');
    r := pg_temp.intentar(format('select cancelar_asesoria(%s)::text', sX));
    caso:='CP-03'; paso:='1. Cancelar cita X (' || to_char(tX,'DD/MM HH24:MI') || ', faltan ' || (floor(extract(epoch from timezone('America/Mexico_City', tX) - now())/3600))::int || ' h ' || lpad(((extract(epoch from timezone('America/Mexico_City', tX) - now())::int % 3600)/60)::text, 2, '0') || ' min' || ')'; esperado:='Solo se puede cancelar con al menos 48 horas de anticipación.'; obtenido:=r;
    estado:=case when r like '%' || esperado || '%' then 'Aprobado' else 'Fallido' end; return next;

    r := pg_temp.intentar(format('select cancelar_asesoria(%s)::text', sY));
    caso:='CP-03'; paso:='2. Cancelar cita Y (' || to_char(tY,'DD/MM HH24:MI') || ', faltan ' || (floor(extract(epoch from timezone('America/Mexico_City', tY) - now())/3600))::int || ' h ' || lpad(((extract(epoch from timezone('America/Mexico_City', tY) - now())::int % 3600)/60)::text, 2, '0') || ' min' || ')'; esperado:='OK'; obtenido:=r;
    estado:=case when r like 'OK%' then 'Aprobado' else 'Fallido' end; return next;

    select (select sa.estado from solicitud_asesoria sa where sa.id_solicitud_asesoria = sY) || ' · X sigue ' || (select sa.estado from solicitud_asesoria sa where sa.id_solicitud_asesoria = sX)
      || ' · Y libre en búsqueda: ' || (select count(*) from v_franjas_disponibles v where v.id_disponibilidad = fY)
      || ' · avisos nuevos a profesor1: ' || ((select count(*) from notificacion where id_usuario = p1) - n)
      into r;
    caso:='CP-03'; paso:='3. Estados, franja liberada y aviso a la otra parte'; esperado:='Cancelada · X sigue Aceptada · Y libre en búsqueda: 1 · avisos nuevos a profesor1: 1'; obtenido:=r;
    estado:=case when r = esperado then 'Aprobado' else 'Fallido' end; return next;

    select mensaje into r from notificacion where id_usuario = p1 order by id_notificacion desc limit 1;
    caso:='CP-03'; paso:='4. Texto del aviso a profesor1'; esperado:='La asesoría del … fue cancelada.'; obtenido:=r;
    estado:=case when r like 'La asesoría del % fue cancelada.' then 'Aprobado' else 'Fallido' end; return next;

    raise exception 'REVERTIR';
  exception when others then
    if sqlerrm <> 'REVERTIR' then
      caso:='—'; paso:='Error inesperado'; esperado:='—'; obtenido:=sqlerrm; estado:='Bloqueado'; return next;
    end if;
  end;
  caso:='—'; paso:='Datos de prueba revertidos'; esperado:='0 filas de prueba en la base';
  obtenido:='franjas de prueba restantes: ' || (select count(*) from franja_disponibilidad where id_disponibilidad in (fA, fB, fC, fV, fX, fY));
  estado:=case when obtenido like '%: 0' then 'Aprobado' else 'Fallido' end; return next;
end $f$;

select caso, estado, paso, obtenido from pg_temp.componentes();
