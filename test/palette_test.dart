import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dialer/l10n/app_localizations.dart';
import 'package:dialer/theme/one_ui_theme.dart';
import 'package:dialer/widgets/one_ui_glass_surface.dart';

void main() {
  testWidgets('light mode reaches pages and the content of glass', (tester) async {
    late OneUIPalette page, glass;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: OneUITheme.lightTheme,
        home: Builder(
          builder: (context) {
            page = context.palette;
            return OneUIGlassSurface(
              child: Builder(
                builder: (context) {
                  glass = context.palette;
                  return const SizedBox();
                },
              ),
            );
          },
        ),
      ),
    );
    final expected = OneUIPalette.fromColorScheme(OneUITheme.lightTheme.colorScheme);
    expect(page.page, expected.page);
    expect(page.isLight, isTrue);
    expect(glass.page, expected.page);
    expect(glass.isLight, isTrue);
  });

  test("palettes hold ColorOS 17's COUI colours", () {
    // docs/research/coloros17-dialer-colors.md: light / dark.
    expect(OneUIPalette.light.accent, const Color(0xFF00BD13));
    expect(OneUIPalette.dark.accent, const Color(0xFF24B232));
    expect(OneUIPalette.light.green, const Color(0xFF00BD13));
    expect(OneUIPalette.dark.green, const Color(0xFF24B232));
    expect(OneUIPalette.light.error, const Color(0xFFDB382C));
    expect(OneUIPalette.dark.error, const Color(0xFFFF6C61));
    expect(OneUIPalette.dark.textPrimary, const Color(0xE6FFFFFF));
    expect(OneUIPalette.light.textSecondary, const Color(0x8A000000));
    expect(OneUIPalette.lightFlat.accent, OneUIPalette.light.accent);
  });
}
