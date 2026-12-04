{{flutter_js}}
{{flutter_build_config}}

// Funme web bootstrap.
//
// CanvasKit defaults to https://www.gstatic.com/flutter-canvaskit/<revision>/,
// which is slow or unreachable on many networks. The engine revision's copy is
// shipped with the build (`build/web/canvaskit/`), so point the loader at it.
_flutter.loader.load({
  config: {
    canvasKitBaseUrl: "canvaskit/",
  },
  serviceWorkerSettings: {
    serviceWorkerVersion: {{flutter_service_worker_version}},
  },
});
