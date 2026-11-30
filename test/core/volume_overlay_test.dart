import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/audio/volume_keys.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/core/widgets/volume_overlay.dart';
import 'package:funme/features/parents/parent_center_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funme/l10n/l10n.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStore.load();
    VolumeKeys.instance.resetForTest();
  });

  test('volume is clamped and persisted', () async {
    final store = AppStore.instance;
    expect(store.volume, 1.0);
    store.volume = 0.4;
    expect(store.volume, 0.4);
    store.volume = 3;
    expect(store.volume, 1.0);
    store.volume = -1;
    expect(store.volume, 0.0);
    store.volume = double.nan;
    expect(store.volume, 1.0);
    store.volume = 0.7;
    expect((await AppStore.load()).volume, 0.7);
  });

  test('legacy stuck volume key migrates cleanly to default 1.0', () async {
    SharedPreferences.setMockInitialValues({'settings.volume': 0.0});
    final store = await AppStore.load();
    expect(store.volume, 1.0);
  });

  testWidgets('volume keys step the app volume and pop the panel',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      locale: Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: VolumeOverlay(child: SizedBox.expand()),
    ));
    expect(find.text('100'), findsNothing);
    VolumeKeys.instance.nudge(-VolumeKeys.step);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(AppStore.instance.volume, closeTo(0.9, 1e-9));
    expect(find.text('90'), findsOneWidget);
    // Pushing past the end stop keeps the panel on screen at the limit.
    VolumeKeys.instance.nudge(VolumeKeys.step * 3);
    await tester.pump();
    expect(AppStore.instance.volume, 1.0);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('100'), findsNothing);
  });

  testWidgets('ohos systemVolume updates overlay without mutating app volume',
      (tester) async {
    const channel = MethodChannel('funme/volume_keys');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'enable') return 0.5;
      return null;
    });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    VolumeKeys.instance.install();
    await tester.pump();
    expect(VolumeKeys.instance.systemVolume, closeTo(0.5, 1e-9));
    expect(AppStore.instance.volume, 1.0);

    await tester.pumpWidget(const MaterialApp(
      locale: Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: VolumeOverlay(child: SizedBox.expand()),
    ));

    // Hardware volume down to 40% while app volume is 100% -> displays 40,
    // keeping AppStore.volume intact at 1.0 (no double attenuation).
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
      'funme/volume_keys',
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('systemVolume', {'volume': 0.4, 'showUi': true}),
      ),
      (_) {},
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('40'), findsOneWidget);
    expect(AppStore.instance.volume, 1.0);

    // Raising hardware volume recovers app volume if it had been muted to 0.
    AppStore.instance.volume = 0.0;
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
      'funme/volume_keys',
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('systemVolume', {'volume': 0.6, 'showUi': true}),
      ),
      (_) {},
    );
    await tester.pump();
    expect(AppStore.instance.volume, 1.0);
    expect(find.text('60'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 400));
  });

  testWidgets('overlay displays 15-step ohos volume and recovers at end-stop',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      locale: Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: VolumeOverlay(child: SizedBox.expand()),
    ));

    // Step 1/15 -> 7%, Step 2/15 -> 13%.
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
      'funme/volume_keys',
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('systemVolume', {'volume': 1 / 15, 'showUi': true}),
      ),
      (_) {},
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('7'), findsOneWidget);

    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
      'funme/volume_keys',
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('systemVolume', {'volume': 2 / 15, 'showUi': true}),
      ),
      (_) {},
    );
    await tester.pump();
    expect(find.text('13'), findsOneWidget);

    // End-stop up press at 100% recovers muted AppStore.volume and displays 100.
    AppStore.instance.volume = 0.0;
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
      'funme/volume_keys',
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall(
          'systemVolume',
          {'volume': 1.0, 'showUi': true, 'direction': 'up'},
        ),
      ),
      (_) {},
    );
    await tester.pump();
    expect(AppStore.instance.volume, 1.0);
    expect(find.text('100'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 400));
  });

  testWidgets('overlay shows 已关 when both sound and music are switched off',
      (tester) async {
    AppStore.instance.soundOn = false;
    AppStore.instance.musicOn = false;
    await tester.pumpWidget(const MaterialApp(
      locale: Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: VolumeOverlay(child: SizedBox.expand()),
    ));

    VolumeKeys.instance.nudge(0.0);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('已关'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 400));
  });

  testWidgets('parent center volume controls step and auto-recover muted audio',
      (tester) async {
    AppStore.instance.volume = 0.0;
    AppStore.instance.soundOn = false;

    await tester.pumpWidget(const MaterialApp(
      locale: Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ParentCenterPage(),
    ));
    await tester.pump();

    expect(find.text('应用音量'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('volume-plus')));
    await tester.pump();
    expect(AppStore.instance.volume, closeTo(0.1, 1e-9));
    expect(find.text('10%'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('volume-minus')));
    await tester.pump();
    expect(AppStore.instance.volume, 0.0);
    expect(find.text('0%'), findsOneWidget);

    // Turning soundOn back ON while volume is 0 auto-restores volume to 80%.
    await tester.tap(find.text('游戏音效').first);
    await tester.pump();
    // Tap the CandySwitch on the 游戏音效 row directly.
    final switches = find.byType(CandySwitch);
    await tester.tap(switches.first);
    await tester.pump();
    expect(AppStore.instance.soundOn, isTrue);
    expect(AppStore.instance.volume, closeTo(0.8, 1e-9));
    expect(find.text('80%'), findsOneWidget);
  });
}
