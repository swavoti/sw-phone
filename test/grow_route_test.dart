import 'package:dialer/theme/one_ui_theme.dart';
import 'package:dialer/widgets/rise_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const from = Rect.fromLTWH(340, 820, 56, 56);
  const screen = Rect.fromLTWH(0, 0, 420, 900);
  final cover = find.byKey(const ValueKey('grow-cover'));
  late ValueNotifier<bool> hiding;

  Future<NavigatorState> open(WidgetTester tester) async {
    tester.view.physicalSize = screen.size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(MaterialApp(navigatorKey: navigator, theme: OneUITheme.darkTheme, home: const Scaffold()));
    navigator.currentState!.push(
      GrowPageRoute<void>(
        builder: (_) => const Scaffold(body: TextField(key: ValueKey('field'))),
        from: from,
        color: OneUITheme.callGreen,
        icon: Icons.add_rounded,
        hiding: hiding = ValueNotifier(false),
      ),
    );
    await tester.pump();
    // The button stays until the card has been drawn over it: a new route's first frame is offstage.
    expect(hiding.value, isFalse);
    await tester.pump(Duration.zero);
    return navigator.currentState!;
  }

  testWidgets('the page grows out of the button and keeps its state once open', (tester) async {
    await open(tester);
    expect(tester.getRect(cover), from);
    expect(hiding.value, isTrue);

    // First a square that grows, not a pill stretching to the page's height.
    await tester.pump(const Duration(milliseconds: 30));
    final early = tester.getRect(cover);
    expect(early.width, greaterThan(from.width * 1.3));
    expect(early.height / early.width, lessThan(1.2));

    await tester.pump(const Duration(milliseconds: 30));
    final mid = tester.getRect(cover);
    expect(mid.width, greaterThan(from.width));
    expect(mid.width, lessThan(screen.width));
    expect(mid.bottom, greaterThan(from.top)); // grows from the button's corner of the screen
    final field = tester.state(find.byKey(const ValueKey('field')));

    await tester.pumpAndSettle();
    expect(cover, findsNothing);
    expect(tester.getRect(find.byKey(const ValueKey('field'))).width, screen.width);
    expect(tester.state(find.byKey(const ValueKey('field'))), same(field));
  });

  testWidgets('closing shrinks it back into the button, turning green as it lands', (tester) async {
    final navigator = await open(tester);
    await tester.pumpAndSettle();
    navigator.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    final shrinking = tester.getRect(find.byKey(const ValueKey('field')));
    expect(shrinking.width, lessThan(screen.width));
    // Still the page, not green yet, and shrinking around the middle rather than at the button.
    expect(cover, findsNothing);
    expect(shrinking.center.dx, lessThan(from.center.dx - 60));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.getRect(cover).width, lessThan(screen.width / 2));
    // It lands on the button itself, which stays hidden until then.
    await tester.pump(const Duration(milliseconds: 200));
    final landing = tester.getRect(cover);
    expect((landing.center - from.center).distance, lessThan(2));
    expect(hiding.value, isTrue);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('field')), findsNothing);
    expect(hiding.value, isFalse);
  });
}
