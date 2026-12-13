import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dialer/app/layout.dart';
import 'package:dialer/l10n/app_localizations.dart';

void main() {
  testWidgets('in Arabic, Settings and the pages opened from it read right to left, others left to right', (
    tester,
  ) async {
    final seen = <String, TextDirection>{};
    final navigator = GlobalKey<NavigatorState>();
    Route<void> page(String name, {bool settings = false}) => PageRouteBuilder<void>(
      pageBuilder: (context, _, _) {
        if (settings) SettingsDirection.instance.add(ModalRoute.of(context));
        return SettingsDirection.wrap(
          context,
          ModalRoute.of(context),
          Builder(
            builder: (context) {
              seen[name] = Directionality.of(context);
              return const SizedBox();
            },
          ),
        );
      },
    );

    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        navigatorObservers: [SettingsDirection.instance],
        builder: (context, child) => Directionality(textDirection: TextDirection.ltr, child: child!),
        home: const SizedBox(),
      ),
    );

    navigator.currentState!.push(page('settings', settings: true));
    await tester.pumpAndSettle();
    navigator.currentState!.push(page('subpage'));
    await tester.pumpAndSettle();
    navigator.currentState!
      ..pop()
      ..pop();
    await tester.pumpAndSettle();
    navigator.currentState!.push(page('contacts'));
    await tester.pumpAndSettle();

    expect(seen, {'settings': TextDirection.rtl, 'subpage': TextDirection.rtl, 'contacts': TextDirection.ltr});
  });
}
