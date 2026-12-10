// =====================================================================
// js/t28-erizo.js · Propuesta visual · Mascota de TutorConnect (erizo)
// Solo presentación: no consulta la base de datos ni cambia funciones.
//   - Login/registro: el erizo saluda, mira lo que escribes en el correo
//     y se tapa los ojos mientras escribes la contraseña.
//   - Inicio: el erizo saluda junto al «Hola».
//   - Estados vacíos («No tienes…», «No hay…»): un erizo dormido.
// Estilos en css/t28-visual.css. Respeta «reducir movimiento».
// =====================================================================
(function () {
  const NS = 'http://www.w3.org/2000/svg';

  // Púas en abanico alrededor de la cabeza
  function puas(cx, cy, interior, exterior, n) {
    const puntos = [];
    const inicio = 200;
    const fin = -20;
    for (let i = 0; i <= n * 2; i += 1) {
      const ang = ((inicio + ((fin - inicio) * i) / (n * 2)) * Math.PI) / 180;
      const r = i % 2 === 0 ? interior : exterior;
      puntos.push(`${(cx + r * Math.cos(ang)).toFixed(1)},${(cy - r * Math.sin(ang)).toFixed(1)}`);
    }
    puntos.push(`${cx + interior * 0.6},${cy + 30}`, `${cx - interior * 0.6},${cy + 30}`);
    return puntos.join(' ');
  }

  // modo: 'despierto' (ojos abiertos) · 'dormido' (ojos cerrados, zZ)
  function crearErizo(modo = 'despierto', etiqueta = '') {
    const svg = document.createElementNS(NS, 'svg');
    svg.setAttribute('viewBox', '0 0 160 140');
    svg.setAttribute('class', `t28-erizo t28-erizo--${modo}`);
    if (etiqueta) {
      svg.setAttribute('role', 'img');
      svg.setAttribute('aria-label', etiqueta);
    } else {
      svg.setAttribute('aria-hidden', 'true');
    }
    const ojos = modo === 'dormido'
      ? `<g class="t28-ojos-cerrados" fill="none" stroke="#1E293B" stroke-width="3" stroke-linecap="round">
           <path d="M57 85 q7 6 14 0"/><path d="M89 85 q7 6 14 0"/>
         </g>
         <g class="t28-zz" fill="#1B396A" font-family="system-ui, sans-serif" font-weight="800">
           <text x="122" y="40" font-size="16">z</text><text x="134" y="24" font-size="12">z</text>
         </g>`
      : `<g class="t28-ojos">
           <g class="t28-pupilas">
             <circle cx="64" cy="84" r="7.5" fill="#1E293B"/><circle cx="96" cy="84" r="7.5" fill="#1E293B"/>
             <circle cx="66.5" cy="81.5" r="2.4" fill="#fff"/><circle cx="98.5" cy="81.5" r="2.4" fill="#fff"/>
           </g>
         </g>`;
    svg.innerHTML = `
      <polygon class="t28-puas" points="${puas(80, 80, 50, 70, 13)}" fill="#1B396A" stroke="#14305A" stroke-width="2" stroke-linejoin="round"/>
      <polygon points="${puas(80, 80, 40, 56, 13)}" fill="#2D5596" opacity=".55"/>
      <g class="t28-lapiz" transform="rotate(32 128 38)">
        <rect x="122" y="18" width="10" height="34" rx="2" fill="#FBBF24" stroke="#B45309" stroke-width="1.5"/>
        <rect x="122" y="14" width="10" height="7" rx="2" fill="#F9A8D4" stroke="#B45309" stroke-width="1.5"/>
        <polygon points="122,52 132,52 127,62" fill="#FDE68A" stroke="#B45309" stroke-width="1.5" stroke-linejoin="round"/>
        <polygon points="125.3,58.6 128.7,58.6 127,62" fill="#1E293B"/>
      </g>
      <circle cx="50" cy="56" r="10" fill="#F3DFC6" stroke="#D9BC97" stroke-width="2"/>
      <circle cx="110" cy="56" r="10" fill="#F3DFC6" stroke="#D9BC97" stroke-width="2"/>
      <circle cx="50" cy="57" r="5" fill="#F9B4B4"/><circle cx="110" cy="57" r="5" fill="#F9B4B4"/>
      <ellipse cx="80" cy="90" rx="44" ry="38" fill="#F3DFC6" stroke="#D9BC97" stroke-width="2"/>
      <ellipse cx="54" cy="100" rx="7" ry="4" fill="#F9A8B4" opacity=".7"/>
      <ellipse cx="106" cy="100" rx="7" ry="4" fill="#F9A8B4" opacity=".7"/>
      ${ojos}
      <ellipse cx="80" cy="99" rx="6.5" ry="5" fill="#1E293B"/>
      <circle cx="78" cy="97.5" r="1.6" fill="#fff" opacity=".8"/>
      <path class="t28-boca" d="M73 108 q7 6 14 0" fill="none" stroke="#1E293B" stroke-width="2.5" stroke-linecap="round"/>
      <ellipse cx="62" cy="128" rx="11" ry="6" fill="#E9CFAF" stroke="#D9BC97" stroke-width="2"/>
      <ellipse cx="98" cy="128" rx="11" ry="6" fill="#E9CFAF" stroke="#D9BC97" stroke-width="2"/>
      <g class="t28-pata t28-pata--izq"><ellipse cx="56" cy="118" rx="13" ry="10" fill="#E8C49A" stroke="#B98B5E" stroke-width="2"/><path d="M51 112 v4 M56 111 v4 M61 112 v4" stroke="#B98B5E" stroke-width="1.8" stroke-linecap="round"/></g>
      <g class="t28-pata t28-pata--der"><ellipse cx="104" cy="118" rx="13" ry="10" fill="#E8C49A" stroke="#B98B5E" stroke-width="2"/><path d="M99 112 v4 M104 111 v4 M109 112 v4" stroke="#B98B5E" stroke-width="1.8" stroke-linecap="round"/></g>`;
    return svg;
  }

  // -------------------------------------------------------------------
  // Login y registro: saluda, mira el correo y se tapa los ojos
  // -------------------------------------------------------------------
  function montarLogin() {
    const login = document.getElementById('seccion-login');
    if (!login) return;
    const contenedor = login.parentElement;
    const caja = document.createElement('div');
    caja.className = 't28-erizo-login';
    const erizo = crearErizo('despierto', 'Erizo, mascota de TutorConnect');
    erizo.classList.add('t28-saluda');
    caja.append(erizo);
    contenedor.prepend(caja);
    setTimeout(() => erizo.classList.remove('t28-saluda'), 2600);

    const pupilas = erizo.querySelector('.t28-pupilas');
    const contrasenas = ['login-password', 'reg-password', 'reg-password2']
      .map((id) => document.getElementById(id)).filter(Boolean);
    const correos = ['login-correo', 'reg-correo']
      .map((id) => document.getElementById(id)).filter(Boolean);

    contrasenas.forEach((campo) => {
      campo.addEventListener('focus', () => erizo.classList.add('t28-tapado'));
      campo.addEventListener('blur', () => erizo.classList.remove('t28-tapado'));
    });
    // Las pupilas siguen el texto del correo (de izquierda a derecha)
    correos.forEach((campo) => {
      const mirar = () => {
        const x = Math.min(campo.value.length, 28) / 28 * 7 - 3.5;
        pupilas.style.transform = `translate(${x.toFixed(1)}px, 2px)`;
      };
      campo.addEventListener('input', mirar);
      campo.addEventListener('focus', mirar);
      campo.addEventListener('blur', () => { pupilas.style.transform = ''; });
    });
  }

  // -------------------------------------------------------------------
  // Inicio: el erizo saluda junto al «Hola»
  // -------------------------------------------------------------------
  function montarPanel() {
    const saludo = document.getElementById('saludo');
    if (!saludo) return;
    const tarjeta = saludo.parentElement;
    tarjeta.classList.add('t28-tarjeta-saludo');
    const erizo = crearErizo('despierto');
    erizo.classList.add('t28-erizo-panel', 't28-saluda');
    tarjeta.prepend(erizo);
  }

  // -------------------------------------------------------------------
  // Estados vacíos: erizo dormido sobre el mensaje
  // -------------------------------------------------------------------
  const VACIO = /^(No tienes|No hay|Aún no|Tu historial está vacío)/i;

  function decorarVacio(el) {
    if (!(el instanceof HTMLElement) || el.dataset.t28Erizo) return;
    if (['OPTION', 'SELECT', 'SCRIPT', 'BUTTON', 'A', 'LABEL'].includes(el.tagName)) return;
    if (!/(text-center|p-8|py-6)/.test(el.className)) return;
    if (el.querySelector('*:not(br)')) return;
    const texto = el.textContent.trim();
    if (!VACIO.test(texto)) return;
    el.dataset.t28Erizo = '1';
    const pequeno = el.tagName === 'LI';
    el.classList.add('t28-vacio');
    if (pequeno) el.classList.add('t28-vacio--pequeno');
    const mensaje = document.createElement('span');
    mensaje.textContent = texto;
    el.replaceChildren(crearErizo('dormido'), mensaje);
  }

  function revisar(raiz) {
    if (!(raiz instanceof HTMLElement)) return;
    decorarVacio(raiz);
    raiz.querySelectorAll('div, li, p').forEach(decorarVacio);
  }

  function iniciar() {
    montarLogin();
    montarPanel();
    revisar(document.body);
    new MutationObserver((cambios) => {
      cambios.forEach((c) => {
        c.addedNodes.forEach(revisar);
        if (c.type === 'characterData' || (c.target && c.target.nodeType === 1 && c.addedNodes.length)) {
          revisar(c.target.nodeType === 1 ? c.target : c.target.parentElement);
        }
      });
    }).observe(document.body, { childList: true, subtree: true });
  }

  window.T28Erizo = { crearErizo };
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', iniciar);
  else iniciar();
}());
