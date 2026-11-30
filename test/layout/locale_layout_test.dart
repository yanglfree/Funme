import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/layout/adaptive_scale.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/core/theme/fun_theme.dart';
import 'package:funme/features/home/home_page.dart';
import 'package:funme/features/records/game_records_page.dart';
import 'package:funme/games/catalog.dart';
import 'package:funme/games/gomoku/gomoku_page.dart';
import 'package:funme/l10n/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _locales = <Locale>[
  Locale('en'),
  Locale('ja'),
  Locale('ko'),
  Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
];

const _sizes = <String, Size>{
  'small phone': Size(360, 640),
  'phone': Size(390, 844),
  'tablet landscape': Size(1180, 820),
};

Widget _app(Widget home, Locale locale) => MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: buildFunTheme(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) =>
          AdaptiveScale(child: child ?? const SizedBox.shrink()),
      home: home,
    );

Future<void> _setSize(WidgetTester tester, Size size) async {
  tester.view.devicePixelRatio = 2;
  tester.view.physicalSize = size * 2;
  addTearDown(tester.view.reset);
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

  for (final locale in _locales) {
    final language = locale.toLanguageTag();
    for (final entry in _sizes.entries) {
      testWidgets('$language home lays out on ${entry.key}', (tester) async {
        await _setSize(tester, entry.value);
        await tester.pumpWidget(_app(const HomePage(), locale));
        await tester.pump(const Duration(milliseconds: 1200));
        expect(tester.takeException(), isNull);
        await _teardown(tester);
      });
    }

    testWidgets('$language setup sheet and game board lay out', (tester) async {
      await _setSize(tester, const Size(390, 844));
      await tester.pumpWidget(_app(const GomokuPage(), locale));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 800));
      expect(tester.takeException(), isNull, reason: 'setup sheet');
      final start = tester.widget<MaterialApp>(find.byType(MaterialApp)).locale;
      expect(start, locale);
      final startFinder = find.byType(FilledButton);
      expect(startFinder, findsNothing);
      await _teardown(tester);
    });

    testWidgets('$language records page lays out', (tester) async {
      await _setSize(tester, const Size(390, 844));
      await tester.pumpWidget(
        _app(const GameRecordsPage(info: GameCatalog.merge2048), locale),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull);
      await _teardown(tester);
    });
  }

  testWidgets('English copy is rendered instead of Chinese', (tester) async {
    await _setSize(tester, const Size(390, 844));
    late AppLocalizations l10n;
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) {
            l10n = AppLocalizations.of(context);
            return const HomePage();
          },
        ),
        const Locale('en'),
      ),
    );
    await tester.pump(const Duration(milliseconds: 1200));
    expect(l10n.appTitle, 'Funme');
    expect(find.text('Funme'), findsWidgets);
    expect(find.text('趣玩岛'), findsNothing);
    await _teardown(tester);
  });
}
