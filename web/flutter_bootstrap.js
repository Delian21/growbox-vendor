{{flutter_js}}
{{flutter_build_config}}

// Removes the HTML loading screen (#growbox-loader in index.html) once Flutter
// has painted its first frame. The screen is part of index.html, so it adds no
// network requests, and it is hidden exactly once from whichever signal comes
// first: the engine's first-frame event, or runApp() completing.
(function () {
  var splash = document.getElementById('growbox-loader');
  var hidden = false;

  function hideSplash() {
    if (hidden || !splash) return;
    hidden = true;
    splash.classList.add('is-hidden');
    setTimeout(function () {
      if (splash.parentNode) splash.parentNode.removeChild(splash);
    }, 260);
  }

  window.addEventListener('flutter-first-frame', hideSplash);

  _flutter.loader.load({
    serviceWorker: {
      serviceWorkerVersion: {{flutter_service_worker_version}},
    },
    onEntrypointLoaded: async function (engineInitializer) {
      var appRunner = await engineInitializer.initializeEngine();
      await appRunner.runApp();
      // Backstop: if no first-frame event arrives, never leave the screen up.
      setTimeout(hideSplash, 600);
    },
  });
})();
