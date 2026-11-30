import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/core/theme/fun_theme.dart';
import 'package:funme/games/catalog.dart';
import 'package:funme/games/danzhu/danzhu_audio.dart';
import 'package:funme/games/danzhu/danzhu_page.dart';
import 'package:funme/games/danzhu/danzhu_rules.dart';
import 'package:funme/games/danzhu/danzhu_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funme/l10n/l10n.dart';

class _SilentChannel implements AudioChannel {
  @override
  Future<void> dispose() async {}

  @override
  Future<void> play() async {}

  @override
  Future<void> setVolume(double volume) async {}

  @override
  Future<void> stop() async {}
}

class _SilentBackend implements AudioBackend {
  @override
  Future<void> dispose() async {}

  @override
  Future<AudioChannel> open({
    required String asset,
    required double volume,
    required bool loop,
    AudioCompletion? onComplete,
  }) async =>
      _SilentChannel();

  @override
  Future<void> unlock() async {}
}

Future<void> _pumpDanzhu(
  WidgetTester tester, {
  Size size = const Size(390, 844),
  DanzhuDebugController? controller,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: buildFunTheme(),
      home: DanzhuPage(
        debugController: controller,
        audioBackend: _SilentBackend(),
      ),
    ),
  );
  await tester.pump();
}

Future<void> _teardown(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 5));
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStore.load();
  });

  testWidgets('inserting, refunding, arming, launching, and payout flow',
      (tester) async {
    final controller = DanzhuDebugController();
    await _pumpDanzhu(tester, controller: controller);

    expect(find.text('弹珠机'), findsWidgets);
    expect(find.text('500'), findsOneWidget);

    await tester.tap(find.byKey(DanzhuTestInterface.insertFive));
    await tester.pump();
    expect(find.text('495'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(MachineBeadFeeder),
        matching: find.text('5'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.byKey(DanzhuTestInterface.refund));
    await tester.pump();
    expect(find.text('500'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(MachineBeadFeeder),
        matching: find.text('0'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.byKey(DanzhuTestInterface.insertFive));
    await tester.pump();
    await tester.tap(find.byKey(DanzhuTestInterface.start));
    await tester.pump();

    expect(find.text('倍率已锁定'), findsOneWidget);

    await tester.tap(find.byKey(MachinePlungerControlKeyProxy.gesture));
    await tester.pump();
    expect(find.text('运行中'), findsOneWidget);

    for (var i = 0; i < 4000; i++) {
      controller.stepPhysics();
      if (controller.snapshot?.phase == RoundPhase.payout ||
          controller.snapshot?.phase == RoundPhase.complete) {
        break;
      }
    }
    expect(
      controller.snapshot?.phase == RoundPhase.payout ||
          controller.snapshot?.phase == RoundPhase.complete,
      isTrue,
    );

    await _teardown(tester);
  });

  testWidgets('settle button submits score, clears session, and shows overlay',
      (tester) async {
    AppStore.instance.saveSession(
      GameCatalog.danzhu.id,
      const DanzhuSessionData(
        remaining: 640,
        cumulativeCards: 2,
        totalWonBeads: 150,
        roundsPlayed: 3,
      ).toJson(),
    );
    await _pumpDanzhu(tester);

    expect(find.text('640'), findsOneWidget);
    expect(find.text('积分卡 2'), findsOneWidget);
    expect(find.text('赢得 150'), findsOneWidget);

    await tester.tap(find.byKey(DanzhuTestInterface.settle));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('本次收获'), findsWidgets);
    final record = AppStore.instance.record(GameCatalog.danzhu.id);
    expect(record.bestScore, 150);
    expect(record.stars, 2);
    expect(AppStore.instance.session(GameCatalog.danzhu.id), isNull);

    await tester.tap(find.text('再来一局'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('500'), findsOneWidget);
    expect(find.text('赢得 0'), findsOneWidget);

    await _teardown(tester);
  });

  testWidgets('auto-saves session on exit while conserving staked beads',
      (tester) async {
    await _pumpDanzhu(tester);

    await tester.tap(find.byKey(DanzhuTestInterface.insertFive));
    await tester.pump();
    await tester.tap(find.byKey(DanzhuTestInterface.start));
    await tester.pump();

    // App backgrounding should save 495 + 5 = 500 beads and 1 round played.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();

    final saved = DanzhuSessionData.tryFromJson(
      AppStore.instance.session(GameCatalog.danzhu.id),
    );
    expect(saved, isNotNull);
    expect(saved!.remaining, 500);
    expect(saved.roundsPlayed, 1);

    await _teardown(tester);
  });

  testWidgets('lays out cleanly across phone and tablet sizes', (tester) async {
    for (final size in const [
      Size(360, 640),
      Size(390, 844),
      Size(844, 390),
      Size(1180, 820),
    ]) {
      await _pumpDanzhu(tester, size: size);
      expect(tester.takeException(), isNull, reason: 'size $size');
      await _teardown(tester);
    }
  });
}

abstract final class MachinePlungerControlKeyProxy {
  static const gesture = ValueKey<String>('danzhu-plunger-gesture');
}
