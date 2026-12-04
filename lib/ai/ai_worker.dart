import 'dart:convert';
import 'dart:js_interop';

import '../games/checkers/checkers_rules.dart';
import '../games/connect4/connect4_rules.dart';
import '../games/gomoku/gomoku_rules.dart';
import '../games/jungle/jungle_rules.dart';
import '../games/junqi/junqi_rules.dart';
import '../games/reversi/reversi_rules.dart';
import '../games/sudoku/sudoku_rules.dart';
import '../games/weiqi/weiqi_rules.dart';
import '../games/xiangqi/xiangqi_rules.dart';

/// Web Worker entry point: runs the pure AI code off the UI thread.
///
/// Compiled by `tool/build_web.sh` to `web/ai_worker.dart.js` (`dart compile
/// js`). Every message is JSON `{id, game, args}`; the answer is
/// `{id, result}` or `{id, error}`.
void main() {
  _scope.onmessage = _handleMessage.toJS;
}

@JS('self')
external _WorkerScope get _scope;

extension type _WorkerScope._(JSObject _) implements JSObject {
  external set onmessage(JSFunction? handler);
  external void postMessage(JSAny? message);
}

extension type _MessageEvent._(JSObject _) implements JSObject {
  external JSAny? get data;
}

void _handleMessage(JSObject rawEvent) {
  final data = _MessageEvent._(rawEvent).data;
  if (data is! JSString) return;
  final Object? request;
  try {
    request = jsonDecode(data.toDart);
  } catch (_) {
    return;
  }
  if (request is! Map<String, dynamic>) return;
  final id = request['id'];
  final game = request['game'];
  if (id is! int || game is! String) return;
  final args = (request['args'] as List?)?.cast<Object?>() ?? const [];

  try {
    final result = _dispatch(game, args);
    _scope.postMessage(jsonEncode({'id': id, 'result': result}).toJS);
  } catch (error) {
    _scope.postMessage(
      jsonEncode({'id': id, 'error': '$error'}).toJS,
    );
  }
}

Object? _dispatch(String game, List<Object?> args) => switch (game) {
      'checkers' => checkersAiEntry(
          (_ints(args[0]), _ints(args[1]), args[2] as int, args[3] as int),
        ),
      'connect4' => connect4AiEntry(
          (_ints(args[0]), args[1] as int, args[2] as int),
        ),
      'gomoku' => gomokuAiEntry((
        _ints(args[0]),
        args[1] as int,
        args[2] as int,
        args[3] as int,
        args[4] as int?,
        args[5] as int,
      )),
      'jungle' => jungleAiEntry(
          (_ints(args[0]), args[1] as int, args[2] as int),
        ),
      'junqi' => junqiAiEntry((
        _ints(args[0]),
        _ints(args[1]),
        args[2] as int,
        _ints(args[3]),
        args[4] as int,
      )),
      'reversi' => reversiAiEntry(
          (_ints(args[0]), args[1] as int, args[2] as int),
        ),
      'sudoku' => Sudoku.generateEntry((args[0] as int, args[1] as int)),
      'weiqi' => weiqiAiEntry((
        _ints(args[0]),
        args[1] as int,
        args[2] as int,
        args[3] as int,
        args[4] as int?,
        _ints(args[5]),
        args[6] as int,
        args[7] as int?,
        args[8] as int,
      )),
      'xiangqi' => xiangqiAiEntryWithHistory((
        _ints(args[0]),
        args[1] as int,
        args[2] as int,
        _ints(args[3]),
      )),
      _ => throw ArgumentError('unknown game "$game"'),
    };

List<int> _ints(Object? value) =>
    value is List ? value.cast<int>() : const <int>[];
