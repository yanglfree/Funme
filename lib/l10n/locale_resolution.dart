import 'package:flutter/widgets.dart';

/// Resolves the device locale to one of the app's supported locales.
///
/// Flutter's default matching treats `zh_TW` and `zh_HK` as plain `zh`, which
/// would show Simplified Chinese. Traditional Chinese users are detected by
/// script (`Hant`) or by the Taiwan/Hong Kong/Macau region and mapped to the
/// `zh_Hant` catalog. Everything else falls back to Flutter's standard
/// resolution, which uses the first supported locale (English) for unknown
/// languages.
Locale resolveAppLocale(Locale? locale, Iterable<Locale> supportedLocales) {
  if (locale != null && locale.languageCode == 'zh') {
    final script = locale.scriptCode;
    final country = locale.countryCode;
    final traditional = script == 'Hant' ||
        (script == null &&
            (country == 'TW' || country == 'HK' || country == 'MO'));
    if (traditional) {
      return const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
    }
    if (script == 'Hans' || script == null) {
      return const Locale('zh');
    }
  }
  return basicLocaleListResolution(
    locale == null ? null : <Locale>[locale],
    supportedLocales,
  );
}
