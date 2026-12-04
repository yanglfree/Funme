import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/funme_app.dart';
import 'core/audio/sound_service.dart';
import 'core/audio/volume_keys.dart';
import 'core/layout/orientation_policy.dart';
import 'core/storage/app_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _preloadWebFonts();
  await AppStore.load();
  OrientationPolicy.instance.install();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );
  runApp(const FunmeApp());
  VolumeKeys.instance.install();
  // Audio warms up after the first frame so a slow audio backend never
  // delays launch.
  await SoundService.instance.init();
}

/// Registers the bundled CJK subset before the first frame.
///
/// CanvasKit resolves glyphs per frame; if the bundled font is not registered
/// yet, the engine starts downloading a Noto fallback slice from
/// fonts.gstatic.com for the first CJK text it paints, which then fails or
/// stalls on restricted networks.
Future<void> _preloadWebFonts() async {
  if (!kIsWeb) return;
  try {
    final loader = FontLoader('Funme Sans');
    for (final name in const ['FunmeSans-Regular.otf', 'FunmeSans-Bold.otf']) {
      loader.addFont(rootBundle.load('assets/fonts/$name'));
    }
    await loader.load();
  } catch (error) {
    debugPrint('Funme: web font preload failed: $error');
  }
}
