(() => {
  const toggle = document.querySelector('.menu-toggle');
  const menu = document.querySelector('.mega-menu');
  const header = document.querySelector('.site-header');

  const setMenu = (open, returnFocus = false) => {
    if (!toggle || !menu) return;
    toggle.setAttribute('aria-expanded', String(open));
    toggle.setAttribute('aria-label', open ? 'Close project menu' : 'Open project menu');
    menu.hidden = !open;
    document.body.classList.toggle('menu-open', open && window.matchMedia('(max-width: 760px)').matches);
    if (open) {
      const firstLink = menu.querySelector('a[href]');
      if (window.matchMedia('(max-width: 760px)').matches && firstLink) firstLink.focus({preventScroll:true});
    } else if (returnFocus) {
      toggle.focus({preventScroll:true});
    }
  };

  if (toggle && menu) {
    toggle.addEventListener('click', () => {
      setMenu(toggle.getAttribute('aria-expanded') !== 'true');
    });
    document.addEventListener('keydown', event => {
      if (event.key === 'Escape' && toggle.getAttribute('aria-expanded') === 'true') {
        setMenu(false, true);
      }
    });
    document.addEventListener('click', event => {
      if (toggle.getAttribute('aria-expanded') === 'true' && header && !header.contains(event.target)) {
        setMenu(false);
      }
    });
    menu.querySelectorAll('a').forEach(link => link.addEventListener('click', () => setMenu(false)));
    window.addEventListener('resize', () => {
      if (toggle.getAttribute('aria-expanded') === 'true') {
        document.body.classList.toggle('menu-open', window.matchMedia('(max-width: 760px)').matches);
      }
    });
  }

  const current = location.pathname.split('/').pop() || 'index.html';
  document.querySelectorAll('.mega-menu a[href]').forEach(link => {
    if (link.getAttribute('href') === current) {
      link.setAttribute('aria-current', 'page');
      link.closest('.mega-link, .resource-tile')?.classList.add('is-current');
    }
  });
  document.querySelectorAll('[data-year]').forEach(node => {
    node.textContent = String(new Date().getFullYear());
  });
})();