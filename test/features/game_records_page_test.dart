import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/layout/adaptive_scale.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/core/storage/record_file_transfer.dart';
import 'package:funme/core/theme/fun_theme.dart';
import 'package:funme/features/records/game_records_page.dart';
import 'package:funme/games/catalog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funme/l10n/gen/app_localizations_en.dart';
import 'package:funme/l10n/l10n.dart';

Widget _app(Widget home) => MaterialApp(
      locale: const Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: buildFunTheme(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) =>
          AdaptiveScale(child: child ?? const SizedBox.shrink()),
      home: home,
    );

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  const channel = MethodChannel('funme/record_files');

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStore.load();
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  testWidgets('renders empty state cleanly when a game has no records',
      (tester) async {
    await tester
        .pumpWidget(_app(const GameRecordsPage(info: GameCatalog.snake)));
    await _settle(tester);

    expect(find.text('贪吃蛇纪录'), findsWidgets);
    expect(find.text('还没有最佳纪录哦'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('records-tab-history')));
    await _settle(tester);
    expect(find.text('还没有对局纪录'), findsOneWidget);
  });

  testWidgets('renders podium for top 3, #4-10 list, and full round history',
      (tester) async {
    final store = AppStore.instance;
    for (var i = 1; i <= 12; i++) {
      store.submit(
        GameCatalog.snake.id,
        stars: i >= 10 ? 3 : (i >= 5 ? 2 : 1),
        win: true,
        score: i * 100,
        mode: '经典·标准',
        summary: '水果 $i · 长度 ${i + 3}',
        playedAt: DateTime(2026, 11, 29, 9, i),
      );
    }

    await tester
        .pumpWidget(_app(const GameRecordsPage(info: GameCatalog.snake)));
    await _settle(tester);

    expect(find.byKey(const ValueKey('records-podium')), findsOneWidget);
    expect(find.text('冠亚季领奖台'), findsOneWidget);
    expect(find.text('冠军'), findsWidgets);
    expect(find.text('亚军'), findsWidgets);
    expect(find.text('季军'), findsWidgets);
    expect(find.text('1200 分'), findsWidgets);
    expect(find.text('1100 分'), findsWidgets);
    expect(find.text('1000 分'), findsWidgets);

    // Scroll down to verify Top 3 detail and #4-10 sections.
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('records-top4to10-list')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await _settle(tester);
    expect(find.text('第 4 – 10 名'), findsOneWidget);
    expect(find.text('#4'), findsOneWidget);
    expect(find.text('900 分'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('#10'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await _settle(tester);
    expect(find.text('#10'), findsOneWidget);
    expect(find.text('300 分'), findsOneWidget);
    // 11th & 12th scores (200, 100) are not in Top 10 best list.
    expect(find.text('100 分'), findsNothing);

    // Switch to per-round history tab: all 12 rounds should exist.
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('records-tab-history')),
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    await _settle(tester);
    await tester.tap(find.byKey(const ValueKey('records-tab-history')));
    await _settle(tester);

    expect(find.text('每局结果纪录'), findsOneWidget);
    expect(find.text('共 12 局'), findsOneWidget);
  });

  testWidgets('supports JSON export and import via file bridge and text dialog',
      (tester) async {
    final store = AppStore.instance;
    store.submit(
      GameCatalog.merge2048.id,
      stars: 3,
      win: true,
      score: 4096,
      mode: '4×4',
      summary: '最大方块 2048',
      playedAt: DateTime(2026, 11, 29, 14, 0),
    );
    final exported = store.exportRecordsJson(gameId: GameCatalog.merge2048.id);

    String? savedFileName;
    String? savedContent;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'exportJson') {
        final args = call.arguments as Map;
        savedFileName = args['fileName'] as String?;
        savedContent = args['content'] as String?;
        return true;
      }
      if (call.method == 'importJson') {
        return {
          'content': exported,
          'fileName': 'backup_2048.json',
        };
      }
      return null;
    });

    await tester.pumpWidget(
      _app(const GameRecordsPage(info: GameCatalog.merge2048)),
    );
    await _settle(tester);

    // Test export dialog + native save file button.
    await tester.tap(find.byKey(const ValueKey('records-export-json')));
    await _settle(tester);
    expect(find.text('导出 JSON 纪录'), findsOneWidget);
    await tester.tap(find.text('保存文件'));
    await _settle(tester);
    expect(savedFileName, startsWith('funme_records_merge2048_'));
    expect(savedContent, contains('"score": 4096'));
    await tester.tap(find.byIcon(Icons.close_rounded));
    await _settle(tester);

    // Clear records, then re-import via native file picker button.
    await store.clearGameRecords(GameCatalog.merge2048.id);
    await _settle(tester);
    expect(find.text('还没有最佳纪录哦'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('records-import-json')));
    await _settle(tester);
    await tester.tap(find.text('选择文件'));
    await _settle(tester);
    expect(find.textContaining('校验通过'), findsOneWidget);

    await tester.tap(find.text('确认导入'));
    await _settle(tester);

    expect(store.bestRecords(GameCatalog.merge2048.id).first.score, 4096);
    expect(find.text('4096 分'), findsWidgets);
  });

  test(
      'RecordFileTransfer returns unsupported gracefully when no plugin exists',
      () async {
    final l10n = AppLocalizationsEn();
    final exp = await RecordFileTransfer.exportJsonFile(
      fileName: 'test.json',
      content: '{}',
      l10n: l10n,
    );
    expect(exp.status, FileTransferStatus.unsupported);

    final imp = await RecordFileTransfer.importJsonFile(l10n: l10n);
    expect(imp.status, FileTransferStatus.unsupported);
  });

  for (final size in const [
    Size(360, 640),
    Size(844, 390),
    Size(1180, 820),
  ]) {
    testWidgets('GameRecordsPage lays out cleanly on $size', (tester) async {
      tester.view.devicePixelRatio = 2;
      tester.view.physicalSize = size * 2;
      addTearDown(tester.view.reset);

      final store = AppStore.instance;
      store.submit('gomoku',
          stars: 3, win: true, score: 15, moves: 15, mode: '人机·困难');
      store.submit('gomoku',
          stars: 2, win: true, score: 21, moves: 21, mode: '人机·普通');

      await tester
          .pumpWidget(_app(const GameRecordsPage(info: GameCatalog.gomoku)));
      await _settle(tester);
      expect(tester.takeException(), isNull);
    });
  }
}
