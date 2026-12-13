import 'package:dialer/core/contacts/contacts_repository.dart';
import 'package:dialer/core/prefs/dialer_prefs.dart';
import 'package:dialer/features/blocking/blocking_repository.dart';
import 'package:dialer/features/recents/call_log.dart';
import 'package:dialer/features/recents/call_log_repository.dart';
import 'package:dialer/features/recents/recents_screen.dart';
import 'package:dialer/l10n/app_localizations.dart';
import 'package:dialer/theme/one_ui_theme.dart';
import 'package:dialer/widgets/round_header_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'real_font.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the title shifts on ColorOS 17\'s curve', () {
    // Nothing for the first 20 dp, about 70% by 120 dp (as measured), all the way by 230 dp.
    expect(TitleCollapse.progressAt(-80), 0); // a pull past the top
    expect(TitleCollapse.progressAt(20), 0);
    expect(TitleCollapse.progressAt(120), closeTo(.72, .03));
    expect(TitleCollapse.progressAt(230), 1);
    // Shrinks ahead of its travel to ColorOS's docked size.
    expect(TitleCollapse.scaleAt(0), 1);
    expect(TitleCollapse.scaleAt(.5), lessThan(.9));
    expect(TitleCollapse.scaleAt(.8), TitleCollapse.dockedScale);
    expect(TitleCollapse.scaleAt(1), TitleCollapse.dockedScale);
  });

  group('on the Calls tab', () {
    final repo = CallLogRepository.instance;
    setUp(() {
      SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
      ContactsRepository.instance.debugSetContacts([]);
      BlockingRepository.instance.numbers.value = [];
      repo.calls.value = [
        for (var i = 0; i < 30; i++)
          CallLogEntry(id: i, number: '0300 12345$i', type: CallType.incoming, date: DateTime(2026, 10, 23)),
      ];
      final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      for (final channel in ['flutter_contacts', 'com.syedarhamraza.dialer/call_state']) {
        messenger.setMockMethodCallHandler(MethodChannel(channel), (_) async => null);
      }
      messenger.setMockMethodCallHandler(
        const MethodChannel('com.syedarhamraza.dialer/telecom'),
        (c) async => c.method == 'getBlocking' ? <String, Object>{} : null,
      );
    });
    tearDown(() => repo.calls.value = []);

    Future<void> open(WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 900);
      tester.view.devicePixelRatio = 1;
      // The docked title's room beside the pills depends on real glyph widths.
      await tester.runAsync(loadRealFont);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      // The smallest pills, so the docked title has room beside them.
      DialerPrefs.instance.displaySize.value = DialerPrefs.displaySizes.last;
      addTearDown(() => DialerPrefs.instance.displaySize.value = 1);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: OneUITheme.darkTheme,
          home: const Scaffold(body: RecentsScreen()),
        ),
      );
      await tester.pumpAndSettle();
    }

    final title = find.descendant(of: find.byType(ShiftingTitle), matching: find.text('Calls'));
    double opacity(WidgetTester tester) =>
        tester.widget<Opacity>(find.descendant(of: find.byType(ShiftingTitle), matching: find.byType(Opacity))).opacity;

    testWidgets('scrolling shifts the one title into the bar, level with the pills', (tester) async {
      await open(tester);
      final rest = tester.getRect(title);
      final pills = tester.getRect(find.byTooltip('Search'));
      expect(rest.top, greaterThan(pills.bottom));

      // Pulled past the top, it stays put while the list moves down.
      final pull = await tester.startGesture(const Offset(200, 500));
      await pull.moveBy(const Offset(0, 120));
      await tester.pump();
      expect(tester.getRect(title), rest);
      await pull.up();
      await tester.pumpAndSettle();

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();
      final docked = tester.getRect(title);
      expect(docked.center.dy, closeTo(pills.center.dy, 1));
      expect(docked.left, closeTo(rest.left, .01));
      expect(docked.height / rest.height, closeTo(TitleCollapse.dockedScale, .01));
      // The same title, never faded: no second one to cross-fade with.
      expect(title, findsOneWidget);
      expect(opacity(tester), 1);
    });

    testWidgets('while selecting it fades on its way up and the count takes the bar', (tester) async {
      await open(tester);
      await tester.longPress(find.text('0300 123450'));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();
      expect(find.descendant(of: find.byType(ShiftingTitle), matching: find.byType(Text)), findsNothing);
      expect(find.descendant(of: find.byType(HeaderTitle), matching: find.text('1 selected')), findsOneWidget);
    });
  });
}
