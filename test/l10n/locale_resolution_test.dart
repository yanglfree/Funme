import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/l10n/l10n.dart';

void main() {
  const supported = AppLocalizations.supportedLocales;

  test('Traditional Chinese regions resolve to zh_Hant', () {
    for (final locale in const [
      Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
      Locale('zh', 'TW'),
      Locale('zh', 'HK'),
      Locale('zh', 'MO'),
    ]) {
      final resolved = resolveAppLocale(locale, supported);
      expect(resolved.languageCode, 'zh', reason: '$locale');
      expect(resolved.scriptCode, 'Hant', reason: '$locale');
    }
  });

  test('Simplified Chinese regions resolve to zh', () {
    for (final locale in const [
      Locale('zh'),
      Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      Locale('zh', 'CN'),
      Locale('zh', 'SG'),
    ]) {
      final resolved = resolveAppLocale(locale, supported);
      expect(resolved.languageCode, 'zh', reason: '$locale');
      expect(resolved.scriptCode, isNull, reason: '$locale');
    }
  });

  test('other languages use the standard resolution', () {
    expect(resolveAppLocale(const Locale('ja', 'JP'), supported).languageCode,
        'ja');
    expect(resolveAppLocale(const Locale('ko', 'KR'), supported).languageCode,
        'ko');
    expect(resolveAppLocale(const Locale('en', 'US'), supported).languageCode,
        'en');
    expect(resolveAppLocale(const Locale('fr', 'FR'), supported).languageCode,
        'en');
  });
}
