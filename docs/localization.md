# Localization

> **Translators:** you don't need this page. Follow [TRANSLATING.md](../TRANSLATING.md) instead. This page is for developers.

One Dialer and One Recorder ship in English, Italian, Russian, Spanish, Turkish, German, Arabic and French. The Flutter UI uses Flutter's gen-l10n; the Kotlin layer's notification text uses Android string resources.

| What | Where |
| --- | --- |
| UI text (template) | `lib/l10n/app_en.arb` |
| UI text, other languages | `lib/l10n/app_xx.arb` (`it`, `ru`, `es`, `tr`, `de`, `ar`, `fr`) |
| Generated classes | `lib/l10n/app_localizations*.dart` (`flutter gen-l10n`, also run by `flutter pub get`/`build`) |
| Access in widgets | `context.l10n.key` (`lib/l10n/l10n.dart`) |
| Notifications, channels, call announcement, default quick replies | `android/app/src/main/res/values/strings.xml`, `values-xx/strings.xml` |
| Android 13+ per-app language list | `android/app/src/main/res/xml/locales_config.xml` |
| One Recorder (all its text) | `companion/app/src/main/res/values*/strings.xml`, its own `res/xml/locales_config.xml` |
| Layout check in every language | `test/l10n_layout_test.dart` (real Roboto font; `--dart-define=L10N_PREVIEWS=true` writes `build/l10n-previews/<locale>/`) |

Keys are camelCase by meaning (`deleteCallsTitle`, `callTypeMissed`). Counts are ICU plurals, names and numbers are placeholders. Russian uses `one`/`few`/`many`/`other`; Flutter puts `=1` and `one` in the same slot, so a Russian message has no `=1` (its `one` covers 1, 21, 31...). Arabic adds `two`, `few` (3–10) and `many` (11–99). French counts 0 as singular, but its messages keep the English `=1` branch, which writes out "1". Turkish nouns stay singular after a number. Contact names, phone numbers, brand names (One Dialer, WhatsApp, Google Play) and internal ids (call states, audio routes, `call-N`) are never translated. Release notes (`lib/core/config/changelog.dart`) stay English.

Code without a `BuildContext` takes an `AppLocalizations` argument from its caller (`dayLabel(l10n, ...)`, `callerName(l10n, call)`, `labelDisplay(l10n, label)`), never a global lookup. Dates and times go through `intl`'s `DateFormat` with `l10n.localeName`.

## Choosing the language

Settings › General › Language:

- **App language**: Same as phone, or one of the app's languages (each named in itself, from its ARB's `languageName`). Only this app changes.
- **Android language settings**: opens Android's own page for this app (Android 13+), or the system language page on Android 10–12.

Both edit one value, `AppLanguage.kt`: Android's per-app language (`LocaleManager`) on 13+, a SharedPreferences entry below. Dart reads it through `getAppLanguage`/`setAppLanguage` into `DialerPrefs.language`, at start and on every resume of either engine, and both `MaterialApp`s set `locale` from it. Notifications read it through `AppLanguage.localized(context)`.

A switch never interrupts a call: nothing calls `Locale.setDefault`, both activities already handle `locale` config changes, and neither the engines nor `InCallService` restart. A running call screen re-renders in the new language (13+) or picks it up on its next resume (10–12); the ongoing-call notification on its next repost.

## Adding a language

Translators start from the templates in `translations/` ([TRANSLATING.md](../TRANSLATING.md)); `dart run tool/l10n_template.dart` regenerates them from the English text, and `test/l10n_test.dart` fails while they are stale.

1. Copy `lib/l10n/app_it.arb` to `app_xx.arb`, set `@@locale` and translate every value (`languageName` is the language's own name).
2. Copy `values-it/strings.xml` to `values-xx/strings.xml` and translate it (plurals need the language's quantities).
3. Add `<locale android:name="xx" />` to `res/xml/locales_config.xml`.
4. One Recorder: copy `companion/app/src/main/res/values-it/strings.xml` to `values-xx` and add the locale to its `res/xml/locales_config.xml`.
5. Run `flutter test test/l10n_layout_test.dart --dart-define=L10N_PREVIEWS=true` and look at the previews for labels that crowd (shorter words first, as Android's own translation would).
6. A non-Latin script needs its keypad letters: `t9.dart` (`_foreignKeys` for search, `_localKeys` for the keys, which also shows Settings › Language › Show ABC on keypad), and its letters in the contacts index (`contact_sections.dart`).

That's all: `supportedLocales`, the language picker and Android's list pick it up. `test/l10n_test.dart` fails until the ARB has every key and placeholder, `values-xx` exists and `locales_config.xml` lists it; `test/l10n_layout_test.dart` fails on any overflow. A right-to-left language needs nothing more: see below.

## Right to left (Arabic)

The app keeps its left-to-right layout in every language, Arabic too: `DesignWidth` (`lib/app/layout.dart`), which wraps both engines, sets `TextDirection.ltr`, so Arabic text reads right to left inside a left-to-right screen. Settings is the one exception: in Arabic it mirrors. `SettingsScreen` lays itself out in the language's own direction (`WidgetsLocalizations.textDirection`) and marks its route, and `SettingsDirection` (a navigator observer in `layout.dart`) marks every route opened above it, so its subpages, dialogs, menus and search mirror too. A new route type has to call `SettingsDirection.wrap` (pages through `DialerApp`'s page transition already do). Notifications and One Recorder stay left to right too (no `android:supportsRtl`).

`test/l10n_layout_test.dart --dart-define=L10N_PREVIEWS=true` writes `build/l10n-previews/ar/`; Noto Sans Arabic (`test/fonts`) stands in for Android's Arabic font there.

## Keypad letters and T9

As AOSP Dialer's SmartDial maps do, T9 search (`lib/features/keypad/t9.dart`) folds accented Latin letters to their base key (é → 3, ñ → 6, ş → 7, ı and İ → 4, ß → 7) and always searches Cyrillic names on the Russian phone layout (2 АБВГ, 3 ДЕЁЖЗ, 4 ИЙКЛ, 5 МНОП, 6 РСТУ, 7 ФХЦЧ, 8 ШЩЪЫ, 9 ЬЭЮЯ), whatever the app's language. In Russian, the keypad and the in-call dial pad print the Cyrillic letters after the Latin ones on one line (`keyLetters`), as Google's and Samsung's dialers do, so the keys keep their height.

Arabic names search on the Arabic phone layout of ETSI ES 202 130 (table 65): 2 ب ت ث ة، 3 ا أ إ آ ء ؤ ئ ى، 4 س ش ص ض، 5 د ذ ر ز، 6 ج ح خ، 7 ن ه و ي، 8 ف ق ك ل م، 9 ط ظ ع غ, ignoring vowel marks and the tatweel. In Arabic the keys print those letters (Latin too with Show ABC on keypad), kept apart by zero-width non-joiners so they don't join into a word. The contacts index gives Arabic names their own letters after A–Z, with hamza and alef forms under ا.

## Glossaries

Each follows its language's AOSP Dialer and Contacts terms, shortened where a round in-call button has no room (as Android's own translations do).

- **German:** Anrufe, Kontakte, Wähltastatur, Favoriten, Entgangener Anruf, Annehmen, Ablehnen, Auflegen (notification), Anruf beenden, Stumm, Halten, Lautsprecher, Mailbox, Kurzwahl, Blockieren. Informal *du*, as Android's German.
- **Spanish (Spain):** Llamadas, Contactos, Teclado, Favoritos, Llamada perdida, Responder, Rechazar, Colgar, Finalizar llamada, Silenciar, Retener, Altavoz, Buzón de voz, Marcación rápida. Informal *tú*.
- **Russian:** Вызовы, Контакты, Клавиатура, Избранное, Пропущенный вызов, Ответить, Отклонить, Завершить, Без звука, Удержать, Динамик, Голосовая почта, Быстрый набор. Formal *вы*.
- **Arabic:** المكالمات، جهات الاتصال، لوحة الأرقام، المفضلة، مكالمة فائتة، رد، رفض، إنهاء، كتم الصوت، تعليق، مكبر الصوت، البريد الصوتي، الاتصال السريع، حظر، الخزنة الخاصة. Modern Standard Arabic, from the contributor's translation (issue #263).
- **French:** Appels, Contacts, Clavier, Favoris, Appel manqué, Répondre, Refuser, Raccrocher (notification), Terminer l'appel, Muet, En attente, Haut-parleur, Messagerie vocale, Numérotation rapide, Bloquer, Liste noire / Liste blanche, Coffre privé. Formal *vous*, "app" for application; from the contributor's translation (issue #282), whose short labels match AOSP's French.
- **Turkish:** Aramalar, Kişiler, Tuş takımı, Favoriler, Cevapsız arama, Yanıtla, Reddet, Kapat, Aramayı bitir, Sessiz, Beklet, Hoparlör, Sesli mesaj, Hızlı arama. Formal imperative (*-in*); placeholders are kept free of suffixes ("Kaldır: {item}").

## Italian glossary

Follows AOSP Dialer and Contacts: Recenti, Contatti, Tastierino, Preferiti, Chiamata persa, Chiamata in arrivo, Chiamata in uscita, Chiamata in corso, Rispondi, Rifiuta, Riaggancia (notification), Termina chiamata, Vivavoce, In attesa, Richiama, Messaggio, Blocca numero, Numero privato, Sconosciuto, Segreteria, Chiamata rapida. Strings that still need a native speaker are listed in `docs/l10n-review.md`.
