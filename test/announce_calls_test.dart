import 'package:dialer/features/settings/call_settings_pages.dart';
import 'package:dialer/l10n/app_localizations.dart';
import 'package:dialer/theme/one_ui_theme.dart';
import 'package:dialer/widgets/one_ui_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final saved = <Object?>[];
  var native = <String, Object?>{};

  setUp(() {
    saved.clear();
    native = {};
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.syedarhamraza.dialer/telecom'),
      (call) async {
        if (call.method == 'setCallSetting') saved.add(call.arguments);
        return call.method == 'getCallSettings' ? native : null;
      },
    );
  });

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: OneUITheme.darkTheme,
        home: const AnnounceCallsScreen(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('off shows only the switch; on picks Always', (tester) async {
    await open(tester);
    expect(find.text('When to announce'), findsNothing);
    await tester.tap(find.byType(OneUISwitch));
    await tester.pumpAndSettle();
    expect(saved.last, {'key': 'announceCalls', 'value': 'always'});
    expect(find.text('When to announce'), findsOneWidget);
    expect(find.text('When connected to Bluetooth'), findsNothing);
  });

  testWidgets('Custom shows both checkboxes, which save on tap', (tester) async {
    native = {'announceCalls': 'always'};
    await open(tester);
    await tester.tap(find.text('Custom'));
    await tester.pumpAndSettle();
    expect(saved.last, {'key': 'announceCalls', 'value': 'custom'});
    expect(find.text('When headphones are plugged in'), findsOneWidget);
    await tester.tap(find.text('When connected to Bluetooth'));
    await tester.pumpAndSettle();
    expect(saved.last, {'key': 'announceBluetooth', 'value': false});
  });

  testWidgets('the old Only with headphones shows as Custom', (tester) async {
    native = {'announceCalls': 'headset', 'announceWired': false};
    await open(tester);
    expect(find.text('When connected to Bluetooth'), findsOneWidget);
    expect(find.text('When headphones are plugged in'), findsOneWidget);
  });
}
