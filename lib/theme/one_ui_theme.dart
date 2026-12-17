import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;

import 'one_ui_effects.dart';
import '../widgets/squircle.dart';
import 'one_ui_scroll.dart';

export 'one_ui_effects.dart';
export '../widgets/squircle.dart';

/// Samsung One UI design tokens, ported from OneSpend (`D:\one-spend\lib\theme\one_ui_theme.dart`).
/// Uses OneSpend's default flat look; its 3D / appearance settings are not ported.
class OneUITheme {
  // The dark-mode values of ColorOS 17's COUI palette (docs/research/coloros17-dialer-colors.md),
  // for what is always dark (the call screen, dark glass). Pages read `context.palette`.

  // --- Pure OLED Black & Neutral Charcoal Surfaces ---
  static const Color surfacePitch = Color(0xFF000000);
  static const Color surfaceCard = Color(0xFF1A1A1A); // couiColorCard, 10% white on black
  static const Color surfaceCardHighlight = Color(0xFF333333); // couiColorCardPressed
  static const Color surfacePill = Color(0xFF262626); // couiColorContainerSolid
  static const Color surfacePillActive = Color(0xFF404040); // couiColorContainer16

  // --- Accents ---
  static const Color accentGreen = Color(0xFF24B232); // couiColorGreen

  /// The main app's call green: the round dialpad button and the keypad's Call button.
  static const Color dialGreen = accentGreen;

  /// The keypad's Call button.
  static const Color callGreen = accentGreen;
  static const Color accentRed = Color(0xFFFF6C61); // couiColorError
  static const Color accentTeal = Color(0xFF48B5A0);
  static const Color accentPurple = Color(0xFF7E57C2);
  static const Color accentAmber = Color(0xFFF4A261);
  static const Color accentOrange = Color(0xFFF08222); // couiColorOrange

  // --- Floating navbar (flat) ---
  static const Color navbar3dActivePill = Color(0xFF3E3E42);
  static const Color navbar3dInactiveIcon = Color(0xFFD4D4D8);
  static const Color navbar3dInactiveText = Color(0xFFB4B4B8);
  static const Color surfaceInset = Color(0x0AFFFFFF);

  // --- Text ---
  // ColorOS text is white at a fixed opacity, so it sits the same on black, cards and glass.
  static const Color textPrimary = Color(0xE6FFFFFF); // couiColorLabelPrimary, 90%
  static const Color textSecondary = Color(0x8AFFFFFF); // couiColorLabelSecondary, 54%
  static const Color textTertiary = Color(0x4DFFFFFF); // couiColorLabelTertiary, 30%
  static const Color sectionHeader = Color(0xB8FFFFFF); // couiColorLabelPrimaryVariant, 72%

  // --- Radii ---
  static const double radiusPill = 34.0;
  static const double radiusCard = 26.0;
  static const double radiusInner = 20.0;
  static const double radiusBadge = 16.0;

  static BorderRadius get pillBorderRadius => BorderRadius.circular(radiusPill);
  static BorderRadius get cardBorderRadius => BorderRadius.circular(radiusCard);
  static BorderRadius get innerBorderRadius => BorderRadius.circular(radiusInner);
  static BorderRadius get fieldBorderRadius => pillBorderRadius;

  /// A card's ColorOS 17 squircle outline.
  static ShapeBorder get cardShape => SquircleBorder(borderRadius: cardBorderRadius);

  // --- Card and floating surfaces (OneSpend's flat look, see one_ui_effects.dart) ---
  static Color get cardColor => OneUIEffectsController.instance.cardColor;
  static Border? get cardBorder => OneUIEffectsController.instance.cardBorder;
  static List<BoxShadow> get cardShadow => OneUIEffectsController.instance.cardShadow;
  static Color get floatingColor => OneUIEffectsController.instance.floatingColor;
  static Gradient? get floatingGradient => OneUIEffectsController.instance.floatingGradient;
  static Border? get floatingBorder => OneUIEffectsController.instance.floatingBorder;
  static List<BoxShadow> get floatingShadow => OneUIEffectsController.instance.floatingShadow;
  static List<BoxShadow> get navbarShadow => OneUIEffectsController.instance.navbarShadow;
  static List<BoxShadow> get fabShadow => OneUIEffectsController.instance.fabShadow;
  static double get blurSigma => OneUIEffectsController.instance.blurSigma;
  static Border? get subtleBorder => null;

  /// The theme's font family, set from the phone's choice before the first frame (the themes
  /// below are built on first use). OPPO Sans is ColorOS's 'sys-sans-en' (falling back to
  /// sans-serif on phones without it) and OPPO Serif its 'sys-serif'. A font applied from the
  /// Themes app reaches sans-serif on some phones (OPPO with zFont) and only 'sys-sans-en' on
  /// others (realme UI), so for any other name the app asks for whichever one Roboto isn't drawing.
  static String fontFamily = 'sys-sans-en';
  static void followSystemFont(String? name, {bool Function() sansSerifIsRoboto = _sansSerifIsRoboto}) {
    final n = name?.toLowerCase().trim() ?? '';
    fontFamily = n.isEmpty || n.contains('oppo sans')
        ? 'sys-sans-en'
        : n.contains('serif') && !n.contains('sans')
        ? 'sys-serif'
        : sansSerifIsRoboto()
        ? 'sys-sans-en'
        : 'sans-serif';
  }

  /// Whether sans-serif still draws Roboto, measured against the bundled Roboto Bold
  /// ('GlassNumeral'), which no font theme can replace. 3% covers Roboto's own versions.
  static bool _sansSerifIsRoboto() {
    double width(String family) {
      final painter = TextPainter(
        text: TextSpan(
          text: 'Hamburgefonstiv 0123456789',
          style: TextStyle(fontFamily: family, fontSize: 40, fontWeight: FontWeight.w700),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final w = painter.width;
      painter.dispose();
      return w;
    }

    return (width('sans-serif') / width('GlassNumeral') - 1).abs() < 0.03;
  }

  /// Material 3 dynamic seed color from Android 12+ (`system_accent1_500`), or null for default green.
  static final ValueNotifier<Color?> dynamicSeed = ValueNotifier(null);

  static ThemeData get darkTheme => _theme(Brightness.dark);

  /// Light mode's page colours follow the device theme & dynamic colors.
  static ThemeData get lightTheme => _theme(Brightness.light);

  static ThemeData _theme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: dynamicSeed.value ?? accentGreen,
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: scheme.surface,
      primaryColor: scheme.primary,
      canvasColor: scheme.surface,
      cardColor: scheme.surfaceContainerLow,
      // The phone's own font. ColorOS and realme UI keep sans-serif on Roboto and name OPPO Sans
      // 'sys-sans-en' in fonts.xml (their framework swaps it in Java, which Flutter never sees);
      // elsewhere that family is missing and sans-serif follows OEM font themes (vivo's VivoFont.ttf).
      fontFamily: fontFamily,
      fontFamilyFallback: const ['sans-serif'],
      colorScheme: scheme,
      appBarTheme: AppBarTheme(
        // A transparent bar would otherwise pick white status icons on the light page.
        systemOverlayStyle: brightness == Brightness.light ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 0.8),
      // Slide, like One UI. Android's default zoom transition fades whole pages, which
      // costs a full-screen save layer every frame of every push and pop.
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {TargetPlatform.android: CupertinoPageTransitionsBuilder()},
      ),
    );
  }

  /// Pass to `MaterialApp.scrollBehavior`.
  static const ScrollBehavior scrollBehavior = OneUIScrollBehavior();
}

/// Page colours (backgrounds, cards, rows, text) for the current brightness. Floating glass
/// keeps [OneUITheme]'s dark constants in both modes; read these with `context.palette`.
class OneUIPalette {
  const OneUIPalette._({
    required this.page,
    required this.card,
    required this.cardHighlight,
    required this.pill,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.sectionHeader,
    required this.divider,
    required this.pillActive,
    required this.accent,
    required this.accentText,
    required this.green,
    required this.red,
    required this.error,
    required this.orange,
    required this.yellow,
    required this.controls,
    required this.mask,
    required this.isLight,
  });

  factory OneUIPalette.fromColorScheme(ColorScheme scheme) {
    final light = scheme.brightness == Brightness.light;
    return OneUIPalette._(
      page: scheme.surface,
      card: scheme.surfaceContainerLow,
      cardHighlight: scheme.surfaceContainerHigh,
      pill: scheme.surfaceContainerHighest,
      textPrimary: scheme.onSurface,
      textSecondary: scheme.onSurfaceVariant,
      textTertiary: scheme.onSurfaceVariant.withValues(alpha: 0.6),
      sectionHeader: scheme.onSurfaceVariant,
      divider: scheme.outlineVariant,
      pillActive: scheme.secondaryContainer,
      accent: scheme.primary,
      accentText: scheme.primary,
      green: OneUITheme.accentGreen,
      red: scheme.error,
      error: scheme.error,
      orange: OneUITheme.accentOrange,
      yellow: const Color(0xFFE5A100),
      controls: scheme.outline,
      mask: scheme.scrim.withValues(alpha: light ? 0.32 : 0.6),
      isLight: light,
    );
  }

  final Color page;
  final Color card;
  final Color cardHighlight;
  final Color pill;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color sectionHeader;
  final Color divider;
  final Color pillActive;

  /// Controls: switches, radios, cursors, selection, text buttons. The ColorOS dialer's accent is
  /// the system's green (couiColorGreen), not COUI's default blue.
  final Color accent;

  /// Accent-coloured text: links, search matches, T9 highlights.
  final Color accentText;

  /// Call green: only for call actions (couiColorGreen).
  final Color green;

  /// Decline / hang-up red outside the call screen (couiColorRed).
  final Color red;

  /// Missed calls, delete, block and warnings (couiColorError).
  final Color error;
  final Color orange;
  final Color yellow;

  /// A switch's off track, a sheet's drag handle (couiColorControls).
  final Color controls;

  /// The scrim behind dialogs and sheets (couiColorMask).
  final Color mask;
  final bool isLight;

  /// Light mode's flat glass fills (dark mode keeps [OneUIEffectsController]'s).
  static const lightFloating = Color(0xE6FFFFFF);
  static const lightModal = Color(0xF2FFFFFF);

  /// ColorOS 17's light glass shadow: a wide, faint haze a little below the item, plus a tight
  /// one that defines its edge on a white page.
  static const lightGlassShadow = [
    BoxShadow(color: Color(0x12000000), blurRadius: 24, offset: Offset(0, 6)),
    BoxShadow(color: Color(0x10000000), blurRadius: 6, offset: Offset(0, 1)),
  ];

  /// Deeper for menus, which open over white cards as often as over the grey page.
  static const lightMenuShadow = [
    BoxShadow(color: Color(0x29000000), blurRadius: 40, offset: Offset(0, 12)),
    BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 2)),
  ];

  /// [g], a black page fade, redrawn in the light page colour (same alphas).
  LinearGradient tint(LinearGradient g) => isLight
      ? LinearGradient(
          begin: g.begin,
          end: g.end,
          stops: g.stops,
          colors: [for (final c in g.colors) page.withValues(alpha: c.a)],
        )
      : g;

  static const dark = OneUIPalette._(
    page: OneUITheme.surfacePitch,
    card: OneUITheme.surfaceCard,
    cardHighlight: OneUITheme.surfaceCardHighlight,
    pill: OneUITheme.surfacePill,
    textPrimary: OneUITheme.textPrimary,
    textSecondary: OneUITheme.textSecondary,
    textTertiary: OneUITheme.textTertiary,
    sectionHeader: OneUITheme.sectionHeader,
    divider: Color(0x33FFFFFF),
    pillActive: OneUITheme.surfacePillActive,
    accent: OneUITheme.accentGreen,
    accentText: OneUITheme.accentGreen,
    green: OneUITheme.accentGreen,
    red: Color(0xFFEB493D),
    error: OneUITheme.accentRed,
    orange: OneUITheme.accentOrange,
    yellow: Color(0xFFE5A100),
    controls: Color(0x40FFFFFF),
    mask: Color(0x99000000),
    isLight: false,
  );

  /// ColorOS 17 light: grey page, white cards, black text.
  static const light = OneUIPalette._(
    page: Color(0xFFF0F1F2),
    card: Color(0xFFFFFFFF),
    cardHighlight: Color(0xFFE6E6E6),
    pill: Color(0xFFF5F5F5),
    textPrimary: Color(0xE6000000),
    textSecondary: Color(0x8A000000),
    textTertiary: Color(0x42000000),
    sectionHeader: Color(0xB8000000),
    divider: Color(0x1F000000),
    pillActive: Color(0xFFFFFFFF),
    accent: Color(0xFF00BD13),
    accentText: Color(0xFF00BD13),
    green: Color(0xFF00BD13),
    red: Color(0xFFEB3B2F),
    error: Color(0xFFDB382C),
    orange: Color(0xFFFF7700),
    yellow: Color(0xFFFFB200),
    controls: Color(0x29000000),
    mask: Color(0x33000000),
    isLight: true,
  );

  /// Light mode below full effects: a darker grey page (ColorOS's solid fill), so the
  /// shadowless pills still stand out.
  static const lightFlat = OneUIPalette._(
    page: Color(0xFFEBEBEB),
    card: Color(0xFFFFFFFF),
    cardHighlight: Color(0xFFE6E6E6),
    pill: Color(0xFFF5F5F5),
    textPrimary: Color(0xE6000000),
    textSecondary: Color(0x8A000000),
    textTertiary: Color(0x42000000),
    sectionHeader: Color(0xB8000000),
    divider: Color(0x1F000000),
    pillActive: Color(0xFFFFFFFF),
    accent: Color(0xFF00BD13),
    accentText: Color(0xFF00BD13),
    green: Color(0xFF00BD13),
    red: Color(0xFFEB3B2F),
    error: Color(0xFFDB382C),
    orange: Color(0xFFFF7700),
    yellow: Color(0xFFFFB200),
    controls: Color(0x29000000),
    mask: Color(0x33000000),
    isLight: true,
  );
}

extension OneUIPaletteContext on BuildContext {
  OneUIPalette get palette => OneUIPalette.fromColorScheme(Theme.of(this).colorScheme);
}
