'use strict';
// Solo navegación y control de barra lateral. Las autorizaciones siguen a cargo de sesion.js y la base de datos.
(() => {
  const CLAVE_SIDEBAR = 't24_sidebar_contraida';

  document.documentElement.classList.add('t24-html');
  try {
    if (document.body && localStorage.getItem(CLAVE_SIDEBAR) === '1') {
      document.body.classList.add('t24-sidebar-contraida');
    }
  } catch (_) { /* almacenamiento opcional */ }

  document.addEventListener('DOMContentLoaded', () => {
    const boton = document.getElementById('t24-menu-boton');
    const menu = document.getElementById('t24-menu');
    const header = document.querySelector('.t24-lote > header');

    // Mantiene sincronizada la altura del encabezado fijo para que el contenido nunca quede debajo
    if (header) {
      document.body.classList.add('t24-con-header');
      const actualizarAlturaHeader = () => {
        document.documentElement.style.setProperty('--t24-header-h', `${header.offsetHeight}px`);
      };
      actualizarAlturaHeader();
      if (typeof ResizeObserver === 'function') {
        new ResizeObserver(actualizarAlturaHeader).observe(header);
      } else {
        window.addEventListener('resize', actualizarAlturaHeader);
      }
    }

    if (boton && menu) {
      const cerrar = (foco = false) => {
        menu.classList.add('hidden');
        boton.setAttribute('aria-expanded', 'false');
        boton.setAttribute('aria-label', 'Abrir menú');
        if (foco) boton.focus();
      };
      boton.addEventListener('click', () => {
        const abrir = boton.getAttribute('aria-expanded') !== 'true';
        menu.classList.toggle('hidden', !abrir);
        boton.setAttribute('aria-expanded', String(abrir));
        boton.setAttribute('aria-label', abrir ? 'Cerrar menú' : 'Abrir menú');
      });
      document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape' && boton.getAttribute('aria-expanded') === 'true') cerrar(true);
      });
      window.matchMedia('(min-width:768px)').addEventListener('change', (e) => {
        if (e.matches) cerrar();
      });
      menu.querySelectorAll('a').forEach((a) => {
        if (new URL(a.href).pathname === location.pathname) a.setAttribute('aria-current', 'page');
      });
    }

    // Controles de barra lateral desplegable en escritorio (≥ 1024px)
    if (menu && header && document.body.classList.contains('t24-lote')) {
      const bloqueLogo = header.querySelector(':scope > div > div:first-child');
      let btnAbrir = document.getElementById('t24-sidebar-abrir');

      if (bloqueLogo && !btnAbrir) {
        btnAbrir = document.createElement('button');
        btnAbrir.type = 'button';
        btnAbrir.id = 't24-sidebar-abrir';
        btnAbrir.className = 't24-sidebar-abrir';
        btnAbrir.setAttribute('aria-label', 'Mostrar barra lateral');
        btnAbrir.setAttribute('aria-controls', 't24-menu');
        btnAbrir.title = 'Mostrar menú lateral';
        btnAbrir.innerHTML =
          '<svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24" aria-hidden="true">' +
            '<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>' +
          '</svg>';
        bloqueLogo.prepend(btnAbrir);
      }

      let btnCerrar = document.getElementById('t24-sidebar-cerrar');
      if (!btnCerrar) {
        const cabeceraSidebar = document.createElement('div');
        cabeceraSidebar.className = 't24-sidebar-cabecera';
        cabeceraSidebar.innerHTML =
          '<span class="text-xs font-bold uppercase tracking-wider text-blue-200">Menú</span>' +
          '<button type="button" id="t24-sidebar-cerrar" class="t24-sidebar-cerrar" aria-label="Ocultar barra lateral" aria-controls="t24-menu" title="Ocultar menú lateral">' +
            '<svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24" aria-hidden="true">' +
              '<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 19l-7-7 7-7m8 14l-7-7 7-7"></path>' +
            '</svg>' +
          '</button>';
        menu.prepend(cabeceraSidebar);
        btnCerrar = cabeceraSidebar.querySelector('#t24-sidebar-cerrar');
      }

      const aplicarEstadoSidebar = (contraida, moverFoco = false) => {
        document.body.classList.toggle('t24-sidebar-contraida', contraida);
        if (btnAbrir) btnAbrir.setAttribute('aria-expanded', String(!contraida));
        if (btnCerrar) btnCerrar.setAttribute('aria-expanded', String(!contraida));

        try {
          if (contraida) localStorage.setItem(CLAVE_SIDEBAR, '1');
          else localStorage.removeItem(CLAVE_SIDEBAR);
        } catch (_) { /* almacenamiento opcional */ }

        if (moverFoco) {
          if (contraida && btnAbrir) btnAbrir.focus();
          else if (!contraida && btnCerrar) btnCerrar.focus();
        }
      };

      const estadoInicialContraida = (() => {
        try { return localStorage.getItem(CLAVE_SIDEBAR) === '1'; }
        catch (_) { return false; }
      })();
      aplicarEstadoSidebar(estadoInicialContraida, false);

      if (btnCerrar) {
        btnCerrar.addEventListener('click', () => aplicarEstadoSidebar(true, true));
      }
      if (btnAbrir) {
        btnAbrir.addEventListener('click', () => aplicarEstadoSidebar(false, true));
      }
    }
  });
})();