import 'package:dialer/theme/one_ui_theme.dart';
import 'package:dialer/widgets/one_ui_floating_menu.dart';
import 'package:dialer/widgets/press_glow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dialer/l10n/app_localizations.dart';

void main() {
  // A button mid-screen, where a long menu fits neither above nor below.
  Future<GlobalKey> open(
    WidgetTester tester,
    double buttonTop, {
    double? left = 20,
    double? right,
    bool settle = true,
    bool centered = false,
    bool still = false,
  }) async {
    tester.view.physicalSize = const Size(420, 933);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 40, bottom: 30);
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: OneUITheme.darkTheme,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: still),
          child: child!,
        ),
        home: Scaffold(
          body: Stack(
            children: [
              Positioned(
                top: buttonTop,
                left: left,
                right: right,
                child: Builder(
                  builder: (context) => TextButton(
                    key: key,
                    onPressed: () => OneUIFloatingMenu.show(
                      context: context,
                      anchorKey: key,
                      centered: centered,
                      items: [for (var i = 0; i < 9; i++) OneUIFloatingMenuItem(label: 'Item $i', onTap: () {})],
                    ),
                    child: const Text('Label'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.tap(find.text('Label'));
    if (settle) await tester.pumpAndSettle();
    return key;
  }

  for (final buttonTop in [400.0, 470.0]) {
    testWidgets('a long menu stays clear of the system bars (button at $buttonTop)', (tester) async {
      await open(tester, buttonTop);
      expect(tester.getRect(find.text('Item 0')).top, greaterThan(40 + 16));
      expect(tester.getRect(find.text('Item 8')).bottom, lessThan(933 - 30 - 16));
    });
  }

  testWidgets('a menu from a high button opens below it', (tester) async {
    final key = await open(tester, 120);
    final button = tester.getRect(find.byKey(key));
    expect(tester.getRect(find.text('Item 0')).top, greaterThan(button.bottom));
  });

  // ColorOS lines the menu up with the button's outer edge (the Speaker and More menus).
  Rect menuRect(WidgetTester tester) =>
      tester.getRect(find.ancestor(of: find.text('Item 0'), matching: find.byType(ClipRSuperellipse)).first);

  testWidgets('a menu from a left button lines up with its left edge', (tester) async {
    final key = await open(tester, 120, left: 40);
    expect(menuRect(tester).left, closeTo(tester.getRect(find.byKey(key)).left, .5));
  });

  testWidgets('a menu from a right button lines up with its right edge', (tester) async {
    final key = await open(tester, 120, left: null, right: 40);
    expect(menuRect(tester).right, closeTo(tester.getRect(find.byKey(key)).right, .5));
  });

  // The recording 123 ms in was 83% wide and 77% tall; ours is toned down to 84% and 82%.
  testWidgets('opening, the card swells with its width a little ahead of its height', (tester) async {
    await open(tester, 120, left: null, right: 40, settle: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 123));
    final mid = menuRect(tester);
    await tester.pumpAndSettle();
    final end = menuRect(tester);
    expect(mid.width / end.width, closeTo(.84, .02));
    expect(mid.height / end.height, closeTo(.82, .02));
    expect(mid.top, greaterThan(end.top));
  });

  // The recording's card swells ~1.5% past its size, ~300 ms in, then eases back; ours ~2% at ~250 ms.
  testWidgets('opening, the card swells a little past its size and eases back', (tester) async {
    await open(tester, 120, left: null, right: 40, settle: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    final peak = menuRect(tester);
    // The press clips its child: it must hold the swollen card, not cut it to the menu's size.
    final press = tester.getRect(find.ancestor(of: find.text('Item 0'), matching: find.byType(PressGlow)).first);
    expect(press.inflate(.01).contains(peak.topLeft) && press.inflate(.01).contains(peak.bottomRight), isTrue);
    await tester.pumpAndSettle();
    final end = menuRect(tester);
    expect(peak.width / end.width, closeTo(1.02, .004));
    expect(peak.height / end.height, closeTo(1.02, .004));
  });

  // Every menu swells from the side nearest its button (the recording's is a top-right
  // button opening down): 60 ms in, the card's near edges have moved less than its far ones.
  Future<(Rect, Rect)> midAndEnd(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    final mid = menuRect(tester);
    await tester.pumpAndSettle();
    return (mid, menuRect(tester));
  }

  testWidgets('a menu from a top right button swells down and left from it', (tester) async {
    await open(tester, 120, left: null, right: 40, settle: false);
    final (mid, end) = await midAndEnd(tester);
    expect(mid.top - end.top, lessThan(end.bottom - mid.bottom));
    expect(end.right - mid.right, lessThan(mid.left - end.left));
  });

  testWidgets('a menu from a low button swells up from it', (tester) async {
    await open(tester, 800, left: null, right: 40, settle: false);
    final (mid, end) = await midAndEnd(tester);
    expect(end.bottom, lessThan(800));
    expect(end.bottom - mid.bottom, lessThan(mid.top - end.top));
  });

  testWidgets('a menu from a left button swells right from it', (tester) async {
    await open(tester, 120, left: 40, settle: false);
    final (mid, end) = await midAndEnd(tester);
    expect(mid.left - end.left, lessThan(end.right - mid.right));
  });

  testWidgets('a centered menu swells evenly from its middle', (tester) async {
    await open(tester, 120, left: 150, centered: true, settle: false);
    final (mid, end) = await midAndEnd(tester);
    expect(mid.center.dx, closeTo(end.center.dx, 1));
  });

  testWidgets('with Remove animations on, a menu just appears', (tester) async {
    await open(tester, 120, left: null, right: 40, settle: false, still: true);
    await tester.pump();
    final first = menuRect(tester);
    await tester.pumpAndSettle();
    expect(first, menuRect(tester));
  });

  // Crashlytics 0b7e9e92: a menu opened while the window still reported a 0-wide screen threw in clamp.
  testWidgets('a screen with no width yet opens no menu instead of throwing', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: OneUITheme.darkTheme,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(size: Size.zero),
          child: child!,
        ),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => OneUIFloatingMenu.show(
                context: context,
                items: [OneUIFloatingMenuItem(label: 'Item', onTap: () {})],
              ),
              child: const Text('Label'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Label'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Item'), findsNothing);
  });
}
