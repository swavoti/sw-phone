import 'dart:convert';
import 'dart:io';

import 'package:dialer/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every language must be complete: adding one is an `app_xx.arb`, a `values-xx/strings.xml`
/// and a line in `locales_config.xml` (docs/localization.md).
void main() {
  Map<String, dynamic> arb(String locale) =>
      jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync()) as Map<String, dynamic>;

  final template = arb('en');
  final keys = template.keys.where((k) => !k.startsWith('@')).toSet();
  final locales = [for (final l in AppLocalizations.supportedLocales) l.languageCode];

  test('a phone language the app lacks falls back to English', () {
    // MaterialApp's default resolution picks the first supported locale when nothing matches.
    final resolved = basicLocaleListResolution([const Locale('sv', 'SE')], AppLocalizations.supportedLocales);
    expect(resolved.languageCode, 'en');
  });

  for (final locale in locales.where((l) => l != 'en')) {
    test('$locale has every key and placeholder', () {
      final translation = arb(locale);
      expect(translation.keys.where((k) => !k.startsWith('@')).toSet(), keys);
      for (final key in keys) {
        final placeholders = (template['@$key'] as Map<String, dynamic>?)?['placeholders'] as Map<String, dynamic>?;
        for (final name in placeholders?.keys ?? const <String>[]) {
          expect(translation[key], contains('{$name'), reason: '$locale: $key lost {$name}');
        }
      }
    });

    test('$locale has the Android notification strings', () {
      expect(File('android/app/src/main/res/values-$locale/strings.xml').existsSync(), isTrue);
    });
  }

  test('the translator templates match the English text (dart run tool/l10n_template.dart)', () {
    final arbTemplate = jsonDecode(File('translations/app_xx.arb').readAsStringSync()) as Map<String, dynamic>;
    expect(arbTemplate.keys.where((k) => !k.startsWith('@')).toSet(), keys);
    expect(
      File('translations/strings_xx.xml').readAsStringSync(),
      File('android/app/src/main/res/values/strings.xml').readAsStringSync(),
    );
  });

  test("Android's per-app language list matches the app's languages", () {
    final config = File('android/app/src/main/res/xml/locales_config.xml').readAsStringSync();
    final listed = RegExp(r'android:name="([\w-]+)"').allMatches(config).map((m) => m[1]).toSet();
    expect(listed, locales.toSet());
  });

  testWidgets('Italian resolves through the app delegates, with plurals', (tester) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            l10n = AppLocalizations.of(context);
            return Text(l10n.navCalls);
          },
        ),
      ),
    );
    expect(find.text('Chiamate'), findsOneWidget);
    expect(l10n.deleteCallsTitle(3), 'Eliminare 3 chiamate?');
    expect(l10n.deleteCallsTitle(1), 'Eliminare la chiamata?');
  });

  test('every language names itself and translates the tabs', () {
    final names = {for (final l in AppLocalizations.supportedLocales) lookupAppLocalizations(l).languageName};
    expect(names, {'English', 'Italiano', 'Русский', 'Español', 'Türkçe', 'Deutsch', 'العربية', 'Français'});
    expect(lookupAppLocalizations(const Locale('de')).navCalls, 'Anrufe');
    expect(lookupAppLocalizations(const Locale('tr')).navContacts, 'Kişiler');
    expect(lookupAppLocalizations(const Locale('es')).callTypeMissed, 'Llamada perdida');
  });

  test('Arabic uses its one, two, few and many forms', () {
    final ar = lookupAppLocalizations(const Locale('ar'));
    expect(ar.contactsCount(1), 'جهة اتصال واحدة');
    expect(ar.contactsCount(2), 'جهتا اتصال');
    expect(ar.contactsCount(5), '5 جهات اتصال');
    expect(ar.contactsCount(11), '11 جهة اتصال');
  });

  test('Russian uses its one, few and many forms', () {
    final ru = lookupAppLocalizations(const Locale('ru'));
    expect(ru.contactsCount(1), '1 контакт');
    expect(ru.contactsCount(3), '3 контакта');
    expect(ru.contactsCount(5), '5 контактов');
    expect(ru.contactsCount(21), '21 контакт');
    expect(ru.autoDeleteDays(30), 'Через 30 дней');
  });
}
