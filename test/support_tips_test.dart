import 'package:dialer/features/settings/support_screen.dart';
import 'package:dialer/l10n/app_localizations.dart';
import 'package:dialer/theme/one_ui_theme.dart';
import 'package:dialer/widgets/one_ui_group_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() => SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty());

  // The app is laid out 420 dp wide (DesignWidth), so a tip row always gets ~388 dp: what changes
  // is the font size and how long the local price or name is. (Test glyphs are wider than Roboto.)
  Future<List<String>> pump(WidgetTester tester, {double textScale = 1, String largePrice = 'Rs 5'}) async {
    tester.view.physicalSize = const Size(420, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final bought = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: OneUITheme.darkTheme,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TipPicker(
              tips: [
                for (final (name, price) in [('Small', 'Rs 1'), ('Medium', 'Rs 3'), ('Large', largePrice)])
                  (name: name, price: price, buy: () => bought.add(name)),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return bought;
  }

  testWidgets('Tips sit side by side as tiles when they fit, and a tap buys that one', (tester) async {
    final bought = await pump(tester);
    expect(find.byType(OneUIGroupItemTile), findsNothing);
    // Each tile fills its third of the row, whatever its text.
    final widths = {
      for (final p in ['Rs 1', 'Rs 3', 'Rs 5'])
        tester.getSize(find.ancestor(of: find.text(p), matching: find.byType(InkWell))).width,
    };
    expect(widths, hasLength(1));
    expect(widths.single, closeTo((388 - 20) / 3, 1));
    await tester.tap(find.text('Rs 3'));
    expect(bought, ['Medium']);
  });

  testWidgets('A price a little too wide shrinks all three prices alike, and they stay tiles', (tester) async {
    await pump(tester, largePrice: 'Rs 2750');
    expect(find.byType(OneUIGroupItemTile), findsNothing);
    final sizes = {
      for (final p in ['Rs 1', 'Rs 3', 'Rs 2750']) tester.widget<Text>(find.text(p)).style!.fontSize,
    };
    expect(sizes, hasLength(1));
    expect(sizes.single, lessThan(17));
  });

  testWidgets('Tips become full-width rows when a big font or a long price leaves no room', (tester) async {
    for (final (scale, price) in [(2.0, 'Rs 5'), (1.0, 'Rs 2,750,000.00')]) {
      final bought = await pump(tester, textScale: scale, largePrice: price);
      expect(find.byType(OneUIGroupItemTile), findsNWidgets(3), reason: '$price at text x$scale');
      await tester.tap(find.text('Large'));
      expect(bought, ['Large']);
    }
  });
}
