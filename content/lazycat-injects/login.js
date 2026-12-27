// React controls these inputs. Only act on the workbench authentication form.
(() => {
  if (ctx.runtime?.executedBefore || location.pathname !== '/') return;
  const set = Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set;
  function fill(field, value) {
    set.call(field, value);
    field.dispatchEvent(new Event('input', { bubbles: true }));
  }
  const seen = new WeakSet();
  function update() {
    const form = document.querySelector('main.auth-screen form');
    if (!form) return;
    const token = form.querySelector('input[name="setup_token"]');
    if (token && !seen.has(token)) {
      seen.add(token);
      fill(token, 'lazycat-initialize'); // Substituted server-side only for authenticated requests.
      const field = token.closest('label') || token.parentElement;
      field.hidden = true;
      field.style.display = 'none';
      const help = form.querySelector('.auth-help');
      if (help) help.hidden = true;
    }
    const pass = form.querySelector('input[autocomplete="current-password"]');
    const user = form.querySelector('input[name="username"]');
    if (!user || !pass || seen.has(pass)) return;
    seen.add(pass);
    if (!user.value && !pass.value && ctx.params.user && ctx.params.pass) {
      fill(user, ctx.params.user);
      fill(pass, ctx.params.pass);
    }
  }
  new MutationObserver(update).observe(document.documentElement, {
    childList: true, subtree: true, attributes: true, attributeFilter: ['autocomplete']
  });
  update();
})();
