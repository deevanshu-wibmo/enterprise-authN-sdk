window.addEventListener('message', (e) => {
  if (e.data && e.data.type === 'set-theme') {
    document.documentElement.setAttribute('data-theme', e.data.theme);
  }
});
if (window.parent && window.parent !== window) {
  window.parent.postMessage({type: 'request-theme'}, '*');
}