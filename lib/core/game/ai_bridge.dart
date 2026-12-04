import 'dart:async';

import 'ai_backend_stub.dart'
    if (dart.library.js_interop) 'ai_backend_web.dart' as backend;

/// Runs one of the pure AI entry points in `*_rules.dart` off the UI thread.
///
/// * Native: the backend reports itself unavailable and [fallback] (usually
///   `compute`) runs on a real isolate.
/// * Web: the same code runs in `ai_worker.dart.js`; only when the worker is
///   missing or dies does it fall back to a main-thread `compute`.
///
/// `game` is the key used by the worker to pick the entry point, and `args`
/// must stay JSON-encodable (lists of ints and nullable ints).
Future<int?> runAiInt(
  String game,
  List<Object?> args,
  Future<int?> Function() fallback,
) async {
  final reply = await backend.askAi(game, args);
  if (!reply.available) return fallback();
  final value = reply.value;
  return value is int ? value : null;
}

Future<List<int>?> runAiInts(
  String game,
  List<Object?> args,
  Future<List<int>?> Function() fallback,
) async {
  final reply = await backend.askAi(game, args);
  if (!reply.available) return fallback();
  final value = reply.value;
  if (value is! List) return null;
  return List<int>.from(value);
}
