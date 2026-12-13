import 'package:dialer/l10n/app_localizations.dart';
import 'package:dialer/theme/one_ui_theme.dart';
import 'package:dialer/widgets/round_header_controls.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Measured from the ColorOS 17 recording, as a share of the way to the next tab.
  double at(Duration t) => t.inMicroseconds / FilterTabs.thumbMove.inMicroseconds;

  test('the thumb stretches toward the tab, leading edge first, and squashes', () {
    final (left, right, squash) = FilterTabs.thumbAt(0, 1, 1, at(const Duration(milliseconds: 94)));
    expect(right, closeTo(1.52, .03));
    expect(left, closeTo(.34, .03));
    expect(squash, closeTo(.127, .005));
  });

  test('moving left mirrors it', () {
    final (left, right, _) = FilterTabs.thumbAt(1, 2, 0, at(const Duration(milliseconds: 94)));
    expect(left, closeTo(.48, .03));
    expect(right, closeTo(1.66, .03));
  });

  test('the thumb lands on the tab, filled back out', () {
    expect(FilterTabs.thumbAt(0, 1, 1, 1), (1.0, 2.0, 0.0));
  });

  test('a long jump stretches it a quarter tab at most', () {
    for (var t = 0; t <= 600; t += 10) {
      final (left, right, _) = FilterTabs.thumbAt(0, 1, 3, at(Duration(milliseconds: t)));
      expect(right - left, lessThanOrEqualTo(1.25 + 1e-9));
    }
  });

  testWidgets('a tab is picked on touch down, before the finger lifts', (tester) async {
    final picked = <int>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: OneUITheme.darkTheme,
        home: Scaffold(
          body: Center(
            child: FilterTabs(labels: const ['All', 'Missed'], index: 0, blur: false, onChanged: picked.add),
          ),
        ),
      ),
    );
    final finger = await tester.startGesture(tester.getCenter(find.text('Missed')));
    // Flutter's press timeout, while other gestures (the page's scroll) still want the touch.
    await tester.pump(kPressTimeout);
    await tester.pump();
    expect(picked, [1]);
    await finger.up();
    await tester.pumpAndSettle();
    expect(picked, [1]);
  });
}
