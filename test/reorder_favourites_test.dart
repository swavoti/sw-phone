import 'package:dialer/core/contacts/contacts_repository.dart';
import 'package:dialer/features/contacts/contacts_widgets.dart';
import 'package:dialer/features/contacts/reorder_favourites_screen.dart';
import 'package:dialer/l10n/app_localizations.dart';
import 'package:dialer/theme/one_ui_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('flutter_contacts'),
      (_) async => null,
    );
  });

  // Scaled like DesignWidth on a narrow phone, where Flutter's reorderable list drifted.
  testWidgets('dragging a handle moves the row by layout rows, even when scaled', (tester) async {
    List<String>? saved;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: OneUITheme.darkTheme,
        home: Transform.scale(
          scale: 0.9,
          alignment: Alignment.topLeft,
          child: Material(
            child: FavouritesReorderList(
              favourites: [
                for (final n in ['A', 'B', 'C', 'D'])
                  DialerContact(id: n, name: n, numbers: const ['0300 1234567'], labels: const ['Mobile']),
              ],
              onReorder: (ids) => saved = ids,
            ),
          ),
        ),
      ),
    );
    final handle = find.byIcon(Icons.drag_handle_rounded).first;
    // 1.6 layout rows rounds to 2; read as unscaled pixels it would be 1.44 and round to 1.
    await tester.drag(handle, const Offset(0, 1.6 * ContactRow.height * 0.9));
    await tester.pumpAndSettle();
    expect(saved, ['B', 'C', 'A', 'D']);

    saved = null;
    await tester.drag(find.byIcon(Icons.drag_handle_rounded).last, const Offset(0, 10));
    await tester.pumpAndSettle();
    expect(saved, isNull, reason: 'a short drag puts the row back');
  });
}
