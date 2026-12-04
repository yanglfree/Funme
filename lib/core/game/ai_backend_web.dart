import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';

import 'ai_reply.dart';

/// Web AI backend: runs the pure rules/AI code in a dedicated Worker so the
/// 1.5 s hard-level search never freezes the board animations.
///
/// `compute()` does not spawn a thread on Web, so without this the whole UI
/// stalls for the AI's time budget. The worker script is compiled by
/// `tool/build_web.sh`; when it is missing (e.g. `flutter run -d chrome`) the
/// bridge falls back to `compute` on the main thread.
Future<AiReply> askAi(String game, List<Object?> args) => _webAi.ask(game, args);

@JS('Worker')
extension type _Worker._(JSObject _) implements JSObject {
  external factory _Worker(String scriptUrl);
  external void postMessage(JSAny? message);
  external set onmessage(JSFunction? handler);
  external set onerror(JSFunction? handler);
  external void terminate();
}

extension type _MessageEvent._(JSObject _) implements JSObject {
  external JSAny? get data;
}

final _WebAi _webAi = _WebAi._();

class _WebAi {
  _WebAi._();

  _Worker? _worker;
  bool _broken = false;
  int _nextId = 1;
  final Map<int, Completer<AiReply>> _pending = {};

  Future<AiReply> ask(String game, List<Object?> args) {
    if (_broken) return Future<AiReply>.value(const AiReply.unavailable());
    final worker = _ensureWorker();
    if (worker == null) return Future<AiReply>.value(const AiReply.unavailable());

    final id = _nextId++;
    final completer = Completer<AiReply>();
    _pending[id] = completer;
    try {
      worker.postMessage(
        jsonEncode({'id': id, 'game': game, 'args': args}).toJS,
      );
    } catch (_) {
      _pending.remove(id);
      _failAll();
      return Future<AiReply>.value(const AiReply.unavailable());
    }

    // A wedged worker must not stall the game forever; drop it and let the
    // caller retry on the main thread.
    return completer.future.timeout(
      const Duration(seconds: 20),
      onTimeout: () {
        _pending.remove(id);
        _failAll();
        return const AiReply.unavailable();
      },
    );
  }

  _Worker? _ensureWorker() {
    final existing = _worker;
    if (existing != null) return existing;
    try {
      final worker = _Worker(Uri.base.resolve('ai_worker.dart.js').toString());
      worker.onmessage = ((JSAny event) {
        _onMessage(_MessageEvent._(event as JSObject));
      }).toJS;
      worker.onerror = ((JSAny event) {
        _failAll();
        return true.toJS;
      }).toJS;
      _worker = worker;
      return worker;
    } catch (_) {
      _broken = true;
      return null;
    }
  }

  void _onMessage(_MessageEvent event) {
    final data = event.data;
    if (data is! JSString) return;
    final Object? decoded;
    try {
      decoded = jsonDecode(data.toDart);
    } catch (_) {
      return;
    }
    if (decoded is! Map<String, dynamic>) return;
    final id = decoded['id'];
    if (id is! int) return;
    final completer = _pending.remove(id);
    if (completer == null || completer.isCompleted) return;
    if (decoded.containsKey('error')) {
      completer.complete(const AiReply.unavailable());
    } else {
      completer.complete(AiReply.result(decoded['result']));
    }
  }

  void _failAll() {
    _broken = true;
    _worker?.terminate();
    _worker = null;
    final pending = _pending.values.toList();
    _pending.clear();
    for (final completer in pending) {
      if (!completer.isCompleted) completer.complete(const AiReply.unavailable());
    }
  }
}
