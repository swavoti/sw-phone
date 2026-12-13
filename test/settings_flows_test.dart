import 'package:dialer/features/blocking/blocking_repository.dart';
import 'package:dialer/features/blocking/blocking_screen.dart';
import 'package:dialer/core/prefs/dialer_prefs.dart';
import 'package:dialer/core/telecom/call_info.dart';
import 'package:dialer/features/recordings/recordings_screen.dart';
import 'package:dialer/features/settings/call_recording_screen.dart';
import 'package:dialer/features/settings/dialing_settings_screen.dart';
import 'package:dialer/features/settings/display_settings_screen.dart';
import 'package:dialer/features/settings/glass_settings_screen.dart';
import 'package:dialer/features/settings/settings_screen.dart';
import 'package:dialer/features/settings/quick_replies_screen.dart';
import 'package:dialer/features/settings/settings_search.dart';
import 'package:dialer/theme/one_ui_theme.dart';
import 'package:dialer/features/search/search_screen.dart';
import 'package:dialer/widgets/call_glass.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:dialer/l10n/app_localizations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final telecom = <MethodCall>[];
  Map<String, Object?>? recorder;

  setUp(() {
    telecom.clear();
    recorder = null;
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(const MethodChannel('com.syedarhamraza.dialer/telecom'), (call) async {
      telecom.add(call);
      return switch (call.method) {
        'getBlocking' => <String, Object?>{},
        'hasScreeningRole' => false,
        'getQuickReplies' => ['Hi'],
        'getRecorder' => recorder,
        'getCallSettings' => <String, Object?>{},
        'getRecorderSettings' => <String, Object?>{'retentionDays': 0},
        'listRecordings' => [
          {
            'name': '1762600000000_+923001234567.m4a',
            'number': '+923001234567',
            'startMillis': 1762600000000,
            'durationMs': 65000,
            'bytes': 1000,
          },
        ],
        'getSims' => [
          {'id': 'a', 'label': 'SIM 1'},
          {'id': 'b', 'label': 'SIM 2'},
        ],
        _ => null,
      };
    });
    messenger.setMockMethodCallHandler(const MethodChannel('flutter_contacts'), (_) async => null);
  });

  Future<void> open(WidgetTester tester, Widget page) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: OneUITheme.darkTheme,
        home: page,
      ),
    );
    await tester.pumpAndSettle();
  }

  // Stops at the input: flutter_contacts' block call checks dart:io Platform.isAndroid, which
  // a desktop test host can't fake.
  testWidgets('Blocklist + opens the menu, and Enter number the floating input', (tester) async {
    await open(tester, const NumberListScreen(allow: false));
    expect(find.text('No numbers'), findsOneWidget);
    await tester.tap(find.byTooltip('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Block by prefix'), findsOneWidget);
    expect(find.text('Choose from contacts'), findsOneWidget);
    await tester.tap(find.text('Enter number'));
    await tester.pumpAndSettle();
    expect(find.text('Choose from contacts'), findsNothing);
    expect(find.text('Enter number'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('Allowlist has no prefix, and selecting starts empty then removes after asking', (tester) async {
    BlockingRepository.instance.allowed.value = ['111', '222'];
    addTearDown(() => BlockingRepository.instance.allowed.value = const []);
    await open(tester, const NumberListScreen(allow: true));
    await tester.tap(find.byTooltip('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Block by prefix'), findsNothing);
    await tester.tapAt(Offset.zero);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Select'));
    await tester.pumpAndSettle();
    expect(find.text('Select items'), findsOneWidget);
    await tester.tap(find.text('222'));
    await tester.pumpAndSettle();
    expect(find.text('1 selected'), findsOneWidget);
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(find.text('Remove 1 number from the allowlist?'), findsOneWidget);
    await tester.tap(find.text('Remove').last);
    await tester.pumpAndSettle();
    final saved = telecom.lastWhere((c) => c.method == 'setBlocking');
    expect(saved.arguments['allowed'], ['111']);
  });

  testWidgets('Block & filter lists Block calls, the blocklist and the allowlist', (tester) async {
    await open(tester, const BlockingScreen());
    expect(find.text('Block calls'), findsOneWidget);
    expect(find.text('Blocklist'), findsOneWidget);
    expect(find.text('Allowlist'), findsOneWidget);
    expect(find.text('None'), findsNWidgets(2));
  });

  testWidgets('call recording waits for the consent notice, then lists recordings', (tester) async {
    recorder = {'trusted': true, 'ready': false, 'canRecord': true, 'method': 'shell', 'consented': false};
    await open(tester, const CallRecordingScreen());
    expect(find.text('Before you record'), findsOneWidget);
    expect(find.text('Auto-record'), findsNothing);
    expect(find.text('Recordings'), findsNothing);

    recorder = {...recorder!, 'consented': true, 'ready': true};
    await tester.tap(find.text('I understand'));
    await tester.pumpAndSettle();
    expect(telecom.any((c) => c.method == 'setCallSetting' && c.arguments['key'] == 'recordingConsent'), isTrue);
    expect(find.text('Microphone source'), findsNothing);
    expect(find.text('Volume boost'), findsNothing);

    await tester.tap(find.text('Auto-record').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Unknown numbers'));
    await tester.pumpAndSettle();
    expect(telecom.last.method, 'setCallSetting');
    expect(telecom.last.arguments, {'key': 'autoRecordMode', 'value': 'unknown'});

    await tester.tap(find.text('Recordings'));
    await tester.pumpAndSettle();
    expect(find.text('+923001234567'), findsOneWidget);
    await tester.tap(find.text('+923001234567'));
    expect(telecom.last.method, 'openRecording');
  });

  test('recordings filter by star and contact, and search name, title or number', () {
    final all = [
      CallRecording(name: 'a', number: '111', start: DateTime(2026), duration: Duration.zero, bytes: 0, starred: true),
      CallRecording(name: 'b', number: '222', start: DateTime(2026), duration: Duration.zero, bytes: 0, title: 'Bank'),
      CallRecording(name: 'c', start: DateTime(2026), duration: Duration.zero, bytes: 0),
    ];
    String? nameFor(String n) => n == '111' ? 'Ali' : null;
    List<String> names(RecordingFilter f, [String q = '']) =>
        filterRecordings(all, f, q, nameFor: nameFor).map((r) => r.name).toList();
    expect(names(RecordingFilter.all), ['a', 'b', 'c']);
    expect(names(RecordingFilter.starred), ['a']);
    expect(names(RecordingFilter.contacts), ['a']);
    expect(names(RecordingFilter.unknown), ['b', 'c']);
    expect(names(RecordingFilter.all, 'ali'), ['a']);
    expect(names(RecordingFilter.all, 'bank'), ['b']);
    expect(names(RecordingFilter.all, '22'), ['b']);
  });

  testWidgets('without the recorder app the page offers nothing', (tester) async {
    await open(tester, const CallRecordingScreen());
    expect(find.text('One Recorder'), findsNothing);
    expect(telecom.any((c) => c.method == 'listRecordings'), isFalse);
  });

  testWidgets('a quick reply is kept to one SMS', (tester) async {
    await open(tester, const QuickRepliesScreen());
    await tester.tap(find.text('Add message'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'x' * 200);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final saved = telecom.lastWhere((c) => c.method == 'setQuickReplies').arguments;
    expect('$saved', contains('x' * 160));
    expect('$saved', isNot(contains('x' * 161)));
  });

  testWidgets('Display & effects hides the Glass & blur row below full effects', (tester) async {
    DialerPrefs.instance.visualEffects.value = 'full';
    await open(tester, const DisplaySettingsScreen());
    expect(find.text('Glass & blur'), findsOneWidget);
    expect(find.text('Glow strength'), findsNothing);
    await tester.tap(find.text('Reduce visual effects'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Effects off').last);
    await tester.pumpAndSettle();
    expect(DialerPrefs.instance.visualEffects.value, 'off');
    expect(find.text('Glass & blur'), findsNothing);
    DialerPrefs.instance.visualEffects.value = 'full';
  });

  testWidgets('Glass & blur shows glow strength while edge glow is in use, liquid options only for liquid', (
    tester,
  ) async {
    final note = find.textContaining('Liquid glass is experimental');
    DialerPrefs.instance.navStyle.value = 'frosted';
    await open(tester, const GlassSettingsScreen());
    expect(find.text('Glow strength'), findsOneWidget);
    expect(find.text('Liquid glass on'), findsNothing);
    expect(find.text('Glass effect'), findsNothing);
    expect(note, findsOneWidget);

    // Liquid glass on everything: no edge glow left to style.
    DialerPrefs.instance.navStyle.value = 'liquid';
    await tester.pumpAndSettle();
    expect(find.text('Liquid glass on'), findsOneWidget);
    expect(find.text('Glass effect'), findsOneWidget);
    expect(find.text('Glow strength'), findsNothing);
    expect(note, findsOneWidget);

    // Nav bar only: the rest still glows.
    await tester.tap(find.text('Liquid glass on'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nav bar only').last);
    await tester.pumpAndSettle();
    expect(DialerPrefs.instance.liquidScope.value, 'navbar');
    expect(find.text('Glow strength'), findsOneWidget);
    DialerPrefs.instance.navStyle.value = 'frosted';
    DialerPrefs.instance.liquidScope.value = 'all';
  });

  testWidgets('Glass & blur hides glow strength in light mode', (tester) async {
    DialerPrefs.instance.navStyle.value = 'frosted';
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: OneUITheme.lightTheme,
        home: const GlassSettingsScreen(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Glass style'), findsOneWidget);
    expect(find.text('Glow strength'), findsNothing);
  });

  testWidgets('SIM cards greys the Swipe to call row, saying why, while swipe to call is off', (tester) async {
    final prefs = DialerPrefs.instance;
    addTearDown(() => prefs.swipeToCall.value = false);
    await open(tester, const SimSettingsScreen());
    expect(find.text('Keypad and contacts'), findsOneWidget);
    expect(find.text('Swipe to call'), findsOneWidget);
    expect(find.text('Used only when Swipe to call is on, in Quick calling'), findsOneWidget);
    await tester.tap(find.text('Swipe to call'));
    await tester.pumpAndSettle();
    expect(find.text('Ask every time'), findsOneWidget); // only Phone's default SIM: no menu while it's unused

    prefs.swipeToCall.value = true;
    await tester.pumpAndSettle();
    expect(find.text('Used only when Swipe to call is on, in Quick calling'), findsNothing);
    await tester.tap(find.text('Swipe to call'));
    await tester.pumpAndSettle();
    expect(find.text('Ask every time'), findsNWidgets(2)); // and in the menu
  });

  testWidgets('settings search finds a row on a page and opens it', (tester) async {
    await open(tester, const SettingsSearchScreen());
    await tester.enterText(find.byType(TextField), 'flash');
    await tester.pumpAndSettle();
    expect(find.text('Flash notification'), findsOneWidget);
    expect(find.text('Calls › Incoming calls'), findsOneWidget);
    await tester.tap(find.text('Flash notification'));
    await tester.pumpAndSettle();
    expect(find.text('Incoming calls'), findsWidgets);
    expect(find.byType(TextField), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pumpAndSettle();
    expect(find.text('No results found'), findsOneWidget);
  });

  testWidgets('settings search grows out of the header search button and back into it', (tester) async {
    await open(tester, const SettingsScreen());
    final button = tester.getRect(find.byType(SearchMorphSource));
    await tester.tap(find.byTooltip('Search settings'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    final field = find.descendant(of: find.byType(SearchScreen), matching: find.byType(CallGlass)).first;
    final mid = tester.getRect(field).width;
    await tester.pumpAndSettle();
    expect(mid, inExclusiveRange(button.width, tester.getRect(field).width));
    expect(tester.getRect(field).left, closeTo(16, .01));
    await tester.enterText(find.byType(TextField), 'flash');
    await tester.pumpAndSettle();
    expect(find.text('Flash notification'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsNothing);
    expect(tester.getRect(find.byType(SearchMorphSource)), button);
  });

  testWidgets('every settings search entry opens', (tester) async {
    await open(tester, const SettingsSearchScreen(recorder: true, appCallLog: true));
    final context = tester.element(find.byType(SettingsSearchScreen));
    final entries = settingsIndex(AppLocalizations.of(context), recorder: true, appCallLog: true);
    expect(entries.length, greaterThan(40));
    for (final e in entries) {
      e.open(tester.element(find.byType(SettingsSearchScreen)));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull, reason: e.title);
      final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
      while (nav.canPop()) {
        nav.pop();
        await tester.pump(const Duration(seconds: 1));
      }
    }
  });

  testWidgets('with taps set to Call, the call button is greyed with the reason and keeps its value', (tester) async {
    final prefs = DialerPrefs.instance;
    prefs.rowCallButton.value = true;
    addTearDown(() {
      prefs.rowCallButton.value = false;
      prefs.recentTap.value = 'details';
    });
    await open(tester, const DialingSettingsScreen());
    expect(find.text('Call button style'), findsOneWidget);

    prefs.recentTap.value = 'call';
    await tester.pumpAndSettle();
    expect(find.text('Tapping a call already calls'), findsOneWidget);
    expect(find.text('Call button style'), findsNothing);
    await tester.tap(find.text('Call button on rows'));
    await tester.pumpAndSettle();
    expect(prefs.rowCallButton.value, isTrue);

    prefs.recentTap.value = 'details';
    await tester.pumpAndSettle();
    expect(find.text('Tapping a call already calls'), findsNothing);
    expect(find.text('Call button style'), findsOneWidget);
    await tester.tap(find.text('Call button on rows'));
    await tester.pumpAndSettle();
    expect(prefs.rowCallButton.value, isFalse);
  });

  testWidgets('Settings › Keypad turns the two Call buttons off and back on', (tester) async {
    final prefs = DialerPrefs.instance;
    addTearDown(() => prefs.keypadSimButtons.value = null);
    await open(tester, const KeypadSettingsScreen());
    await tester.tap(find.text('Two Call buttons'));
    await tester.pumpAndSettle();
    expect(prefs.keypadSimButtons.value, isFalse);
    await tester.tap(find.text('Two Call buttons'));
    await tester.pumpAndSettle();
    expect(prefs.keypadSimButtons.value, isTrue);
    expect(find.text('Speed dial'), findsOneWidget);
  });
}
