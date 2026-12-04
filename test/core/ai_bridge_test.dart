import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/game/ai_bridge.dart';

/// The bridge has two backends: a Web Worker on Web and "unavailable" (which
/// means "use compute") everywhere else. These tests run on the VM, so they
/// cover the fallback contract: every call must still return the caller's
/// result when no worker exists.
void main() {
  test('runAiInt falls back to compute when no worker backend exists', () async {
    var called = false;
    final value = await runAiInt('gomoku', [1, 2, 3], () async {
      called = true;
      return 42;
    });
    expect(called, isTrue);
    expect(value, 42);
  });

  test('runAiInts falls back to compute when no worker backend exists', () async {
    final value = await runAiInts('checkers', const [], () async => [1, 2, 3]);
    expect(value, [1, 2, 3]);
  });

  test('call-site arguments survive the worker JSON round trip', () {
    // The worker receives arguments as JSON; records or typed lists would
    // silently break it, so this documents the contract each call site keeps.
    final args = <Object?>[
      List<int>.filled(9, 0),
      9,
      1,
      2,
      null,
      0,
    ];
    final decoded = jsonDecode(jsonEncode(args)) as List<dynamic>;
    expect(decoded[0], isA<List<dynamic>>());
    expect((decoded[0] as List<dynamic>).cast<int>(), List<int>.filled(9, 0));
    expect(decoded[4], isNull);
  });
}
