import 'package:dialer/core/contacts/contacts_repository.dart';
import 'package:dialer/core/prefs/dialer_prefs.dart';
import 'package:dialer/features/recents/call_log_repository.dart';
import 'package:dialer/features/recents/recents_screen.dart';
import 'package:dialer/features/search/search_screen.dart';
import 'package:dialer/l10n/app_localizations.dart';
import 'package:dialer/theme/one_ui_theme.dart';
import 'package:dialer/widgets/call_glass.dart';
import 'package:dialer/widgets/press_glow.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const from = Rect.fromLTWH(300, 0, 48, 48);
  const field = Rect.fromLTWH(0, 0, 290, 48);
  const cancel = Rect.fromLTWH(300, 0, 88, 48);
  double ms(Duration d) => d.inMicroseconds / 1000;
  // [t] ms into the opening or the closing.
  SearchMorph at(double t, {bool closing = false}) => SearchScreen.morphAt(
    from: from,
    field: field,
    cancel: cancel,
    v: closing ? 1 - t / ms(SearchScreen.closeDuration) : t / ms(SearchScreen.openDuration),
    closing: closing,
  );
  SearchMorph done({bool closing = false}) =>
      at(ms(closing ? SearchScreen.closeDuration : SearchScreen.openDuration), closing: closing);

  test('opening grows the field and Cancel out of the button, the leading edge first', () {
    expect(at(0).field, from);
    expect(at(0).cancel, from);
    expect(done().field, field);
    expect(done().cancel, cancel);
    expect((done().blur, done().dim, done().cancelOpacity), (0, 1, 1));
    // Settled by itself before the end: no snap on the last frame.
    for (final edge in [(Rect r) => r.left, (Rect r) => r.right]) {
      expect(edge(at(ms(SearchScreen.openDuration) - 17).field), closeTo(edge(field), .5));
      expect(edge(at(ms(SearchScreen.closeDuration) - 17, closing: true).field), closeTo(edge(from), 1.5));
    }
    // 130 ms in: the leading edge about half way, ahead of the trailing one.
    final mid = at(130);
    final lead = (from.left - mid.field.left) / (from.left - field.left);
    final trail = (from.right - mid.field.right) / (from.right - field.right);
    expect(lead, closeTo(.5, .05));
    expect(lead, greaterThan(trail));
    // Blurred mid-morph, the page below mostly gone.
    expect(at(130).blur, 1);
    expect(at(130).dim, greaterThan(.9));
  });

  test('closing shrinks the field into the button while Cancel stays and fades', () {
    expect(at(0, closing: true).field, field);
    expect(done(closing: true).field, from);
    expect(done(closing: true).cancel.right, cancel.right);
    expect(done(closing: true).cancel.left, from.left);
    expect(done(closing: true).dim, closeTo(0, 1e-3));
    expect(done(closing: true).blur, 0);
    // Never past the button: no squeeze before the hand-off.
    for (var t = 0.0; t <= ms(SearchScreen.closeDuration); t += 8) {
      expect(at(t, closing: true).field.left, lessThanOrEqualTo(from.left + .01), reason: '$t ms');
    }
    // 130 ms in, Cancel has faded out.
    expect(at(130, closing: true).cancelOpacity, closeTo(0, 1e-6));
  });

  test('a close begun part way through the open turns back from where it is', () {
    const turnedAt = .15;
    SearchMorph back(double v) =>
        SearchScreen.morphAt(from: from, field: field, cancel: cancel, v: v, closing: true, turnedAt: turnedAt);
    final open = at(turnedAt * ms(SearchScreen.openDuration));
    expect(back(turnedAt).field, open.field);
    expect(back(turnedAt).cancel, open.cancel);
    expect(back(turnedAt).dim, closeTo(open.dim, 1e-9));
    expect(back(turnedAt).cancelOpacity, closeTo(open.cancelOpacity, 1e-9));
    expect(back(0).field, from);
    expect(back(0).dim, closeTo(0, 1e-3));
    // Settled onto the button before the end, not snapped there.
    expect(back(turnedAt * 17 / ms(SearchScreen.closeDuration)).field.left, closeTo(from.left, 1.5));
  });

  group('on the Calls tab', () {
    setUp(() {
      SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
      ContactsRepository.instance.debugSetContacts([]);
      CallLogRepository.instance.calls.value = [];
      final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      for (final channel in ['flutter_contacts', 'com.syedarhamraza.dialer/call_state']) {
        messenger.setMockMethodCallHandler(MethodChannel(channel), (_) async => null);
      }
      messenger.setMockMethodCallHandler(
        const MethodChannel('com.syedarhamraza.dialer/telecom'),
        (c) async => c.method == 'getBlocking' ? <String, Object>{} : null,
      );
    });
    tearDown(() => DialerPrefs.instance.visualEffects.value = 'full');

    Future<void> open(WidgetTester tester, {bool still = false}) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: OneUITheme.darkTheme,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: still),
            child: child!,
          ),
          home: const Scaffold(body: RecentsScreen()),
        ),
      );
      await tester.pumpAndSettle();
    }

    Rect button(WidgetTester tester) => tester.getRect(find.byType(SearchMorphSource));
    bool buttonShown(WidgetTester tester) => tester
        .widget<Visibility>(
          // The Calls page sits offstage under an open search.
          find.descendant(
            of: find.byType(SearchMorphSource, skipOffstage: false),
            matching: find.byType(Visibility, skipOffstage: false),
          ),
        )
        .visible;
    Rect fieldGlass(WidgetTester tester) =>
        tester.getRect(find.descendant(of: find.byType(SearchScreen), matching: find.byType(CallGlass)).first);
    bool blurred(WidgetTester tester) => tester
        .widgetList<ImageFiltered>(find.descendant(of: find.byType(SearchScreen), matching: find.byType(ImageFiltered)))
        .any((f) => f.enabled);

    testWidgets('search grows out of the search button and goes back into it', (tester) async {
      await open(tester);
      final start = button(tester);
      await tester.tap(find.byTooltip('Search'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 120));
      final mid = fieldGlass(tester);
      expect(buttonShown(tester), isFalse);
      expect(blurred(tester), isTrue);
      await tester.pumpAndSettle();
      final end = fieldGlass(tester);
      expect(mid.left, inExclusiveRange(end.left, start.left));
      expect(mid.width, inExclusiveRange(start.width, end.width));
      expect(end.left, closeTo(16, .01));
      expect(blurred(tester), isFalse);

      await tester.tap(find.text('Cancel'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(fieldGlass(tester).width, inExclusiveRange(start.width, end.width));
      await tester.pump(SearchScreen.closeDuration - const Duration(milliseconds: 101));
      // On its last frame it sits on the button.
      final last = fieldGlass(tester);
      expect(last.left, closeTo(start.left, 1));
      expect(last.width, closeTo(start.width, 1));
      await tester.pumpAndSettle();
      expect(find.byType(SearchScreen), findsNothing);
      expect(buttonShown(tester), isTrue);
    });

    testWidgets('the search button opens search again while the close is still finishing', (tester) async {
      await open(tester);
      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();
      await tester.tap(find.descendant(of: find.byType(SearchScreen), matching: find.text('Cancel')));
      await tester.pump();
      await tester.pump(SearchScreen.closeDuration * .7);
      expect(find.byType(SearchScreen), findsOneWidget);
      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();
      // The new search, with the button still standing in for its field (not given back by the
      // old one finishing its close).
      expect(find.byType(SearchScreen), findsOneWidget);
      expect(buttonShown(tester), isFalse);
      await tester.tap(find.descendant(of: find.byType(SearchScreen), matching: find.text('Cancel')));
      await tester.pumpAndSettle();
      expect(buttonShown(tester), isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('the search field and Cancel press like glass', (tester) async {
      await open(tester);
      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();
      final search = find.byType(SearchScreen);
      for (final content in [find.byType(TextField), find.descendant(of: search, matching: find.text('Cancel'))]) {
        expect(find.ancestor(of: content, matching: find.byType(PressGlow)), findsOneWidget);
      }
    });

    testWidgets('with Remove animations search opens and closes at once', (tester) async {
      await open(tester, still: true);
      await tester.tap(find.byTooltip('Search'));
      await tester.pump();
      await tester.pump();
      expect(fieldGlass(tester).left, closeTo(16, .01));
      await tester.tap(find.text('Cancel'));
      await tester.pump();
      await tester.pump();
      expect(find.byType(SearchScreen), findsNothing);
      expect(buttonShown(tester), isTrue);
    });

    for (final level in ['reduced', 'off']) {
      testWidgets('no blur with $level effects', (tester) async {
        DialerPrefs.instance.visualEffects.value = level;
        await open(tester);
        await tester.tap(find.byTooltip('Search'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 120));
        expect(blurred(tester), isFalse);
        await tester.pumpAndSettle();
      });
    }
  });
}
