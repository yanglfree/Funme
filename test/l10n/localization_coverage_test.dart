import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Locales that ship in the app. Keep in sync with
/// `AppLocalizations.supportedLocales`.
const _locales = ['en', 'zh', 'zh_Hant', 'ja', 'ko'];

Map<String, dynamic> _load(String locale) {
  final file = File('lib/l10n/app_$locale.arb');
  return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
}

Set<String> _messageKeys(Map<String, dynamic> arb) =>
    arb.keys.where((key) => !key.startsWith('@')).toSet();

Set<String> _placeholders(String message) =>
    RegExp(r'\{([A-Za-z_][A-Za-z0-9_]*)\}')
        .allMatches(message)
        .map((match) => match.group(1)!)
        .toSet();

void main() {
  test('every locale defines every template message', () {
    final template = _messageKeys(_load('en'));
    expect(template, isNotEmpty);
    for (final locale in _locales) {
      final keys = _messageKeys(_load(locale));
      expect(
        template.difference(keys),
        isEmpty,
        reason: '$locale is missing messages',
      );
      expect(
        keys.difference(template),
        isEmpty,
        reason: '$locale has messages that are not in the English template',
      );
    }
  });

  test('no locale has an empty message', () {
    for (final locale in _locales) {
      final arb = _load(locale);
      for (final key in _messageKeys(arb)) {
        expect(
          (arb[key] as String).trim(),
          isNotEmpty,
          reason: '$locale/$key is empty',
        );
      }
    }
  });

  test('placeholders match the English template in every locale', () {
    final template = _load('en');
    for (final key in _messageKeys(template)) {
      final expected = _placeholders(template[key] as String);
      if (expected.isEmpty) continue;
      for (final locale in _locales) {
        final actual = _placeholders(_load(locale)[key] as String);
        expect(actual, expected, reason: '$locale/$key placeholders differ');
      }
    }
  });
}
