import 'dart:ui' show FrameTiming;

import 'package:flutter/material.dart';

import '../core/prefs/dialer_prefs.dart';
import 'one_ui_theme.dart' show OneUIPalette, OneUITheme;

/// Elevation of a [OneUIGlassSurface]; picks its shadow.
enum OneUIGlassElevation {
  /// Pills, circular buttons, search capsules, action bars, menus.
  floating,

  /// The bottom tab bar (its shadow also lifts it over content scrolling under it).
  navbar,

  /// Bottom sheets and modals.
  modal,
}

/// Stand-in for OneSpend's appearance controller so its widgets can be copied verbatim.
/// Always OneSpend's default **flat** look (the values are copied from its flat branch);
/// the 3D option and the other appearance settings don't exist in the dialer.
///
/// Also the one place the dialer's Settings › "Reduce visual effects" is read: glass
/// widgets ask [isFull] / [isOff] and listen here to switch live.
class OneUIEffectsController extends ChangeNotifier {
  OneUIEffectsController._() {
    DialerPrefs.instance.visualEffects.addListener(notifyListeners);
    DialerPrefs.instance.callEffects.addListener(notifyListeners);
    DialerPrefs.instance.glassDark.addListener(notifyListeners);
    DialerPrefs.instance.callGlass.addListener(notifyListeners);
    DialerPrefs.instance.navStyle.addListener(notifyListeners);
    DialerPrefs.instance.navGlass.addListener(notifyListeners);
    DialerPrefs.instance.liquidScope.addListener(notifyListeners);
  }

  static final OneUIEffectsController instance = OneUIEffectsController._();

  bool get floating3dEffect => false;

  Color get cardColor => OneUITheme.surfaceCard;
  Border? get cardBorder => null;
  List<BoxShadow> get cardShadow => const [];

  Color get floatingColor => const Color(0xB31E1E1E); // ~70% of ColorOS's dark surface
  Gradient? get floatingGradient => null;
  Border? get floatingBorder => null;
  Gradient? get floatingRimGradient => null;

  static final List<BoxShadow> _floatingShadow = [
    BoxShadow(color: Colors.black.withValues(alpha: 0.30), blurRadius: 14, offset: const Offset(0, 2)),
  ];
  static final List<BoxShadow> _navbarShadow = [
    BoxShadow(color: Colors.black.withValues(alpha: 0.35), blurRadius: 16, offset: const Offset(0, -1)),
  ];

  List<BoxShadow> get floatingShadow => _floatingShadow;
  List<BoxShadow> get navbarShadow => _navbarShadow;
  List<BoxShadow> get fabShadow => const [];
  List<BoxShadow> get modalShadow => const [];

  List<BoxShadow> glassShadow(OneUIGlassElevation elevation) => switch (elevation) {
    OneUIGlassElevation.floating => floatingShadow,
    OneUIGlassElevation.navbar => navbarShadow,
    OneUIGlassElevation.modal => modalShadow,
  };

  /// Flat fill for sheets and modals (denser than pills so long content stays legible).
  Color get modalColor => const Color(0xC41E1E1E);
  Gradient? get modalGradient => null;

  double get blurSigma => 20.0;

  /// `full`, `reduced` or `off` (see [DialerPrefs.visualEffects]).
  String get level => DialerPrefs.instance.visualEffects.value;

  /// The call screen's own level (Settings › "Call screen effects"): `full`, `reduced` or `off`.
  String get callLevel => DialerPrefs.instance.callEffects.value;

  /// Full effects: the call glass (cached glow artwork over the blur), the header's
  /// progressive blur, and separate backdrop reads where one glass must blur another.
  bool get isFull => level == 'full';

  /// Settings › "Glass style" › Liquid glass, at full effects: floating chrome draws the glass
  /// package's `GlassContainer` (see `liquidBody`) instead of the call glass.
  bool get isLiquid => isFull && DialerPrefs.instance.navStyle.value == 'liquid';

  /// Liquid glass on the buttons too (Settings › Glass › "Liquid glass on" isn't Nav bar only):
  /// `CallGlass` and the non-modal `OneUIGlassSurface`s.
  bool get liquidControls => isLiquid && DialerPrefs.instance.liquidScope.value != 'navbar';

  /// Liquid glass on menus and modals too ("Liquid glass on" › Everything).
  bool get liquidPopups => isLiquid && DialerPrefs.instance.liquidScope.value == 'all';

  /// The main app's dark call glass style at full effects (Settings › "Dark mode edge glow"):
  /// `classic`, `soft` or `bold`. Light mode has one look (see `mainGlass`).
  String get glassStyle => DialerPrefs.instance.glassDark.value;

  /// The call screen's edge glow style (Settings › "Call screen edge glow").
  String get callGlassStyle => DialerPrefs.instance.callGlass.value;

  /// Lag seen at full effects (a frozen frame, or a stretch of stutter) before stepping down.
  static const stepDownAfter = 3;

  /// A frame this slow to build or draw is a freeze anyone sees.
  static const frozenMs = 700;

  /// Slower than 30 fps to build or draw: stutter on any screen.
  static const slowMs = 32;

  /// Frames per stutter check, a few seconds of scrolling or animation: more than half of them
  /// slow is one strike. Idle screens draw no frames, so only motion counts.
  static const stutterWindow = 180;

  int _strikes = 0;
  int _windowFrames = 0;
  int _windowSlow = 0;
  bool _watching = false;

  /// Times the main app's frames (from `main()`; the call screen has its own level). Done here,
  /// not by lag diagnostics: those are beta-only and come out before the production release.
  void watchFrames() {
    if (_watching) return;
    _watching = true;
    final sinceResume = Stopwatch()..start();
    // Opening and coming back are slow on every phone: the first 5 s don't count.
    AppLifecycleListener(
      onResume: () {
        sinceResume.reset();
        _windowFrames = _windowSlow = 0;
      },
    );
    WidgetsBinding.instance.addTimingsCallback((timings) {
      if (sinceResume.elapsedMilliseconds >= 5000) frames(timings);
    });
  }

  @visibleForTesting
  void frames(List<FrameTiming> timings) {
    var strikes = 0;
    for (final frame in timings) {
      final build = frame.buildDuration.inMicroseconds / 1000;
      final raster = frame.rasterDuration.inMicroseconds / 1000;
      final ms = build > raster ? build : raster;
      if (ms >= frozenMs) strikes++;
      if (ms > slowMs) _windowSlow++;
      if (++_windowFrames == stutterWindow) {
        if (_windowSlow * 2 > stutterWindow) strikes++;
        _windowFrames = _windowSlow = 0;
      }
    }
    lagged(strikes);
  }

  @visibleForTesting
  void resetLag() => _strikes = _windowFrames = _windowSlow = 0;

  /// Set after [stepDownAfter] strikes at a full level the user picked: `MainShell` asks
  /// once whether to go back to the phone's level (`reduce_effects_prompt.dart`).
  final suggestReduce = ValueNotifier(false);

  /// [count] more strikes of lag: after [stepDownAfter] at full effects, when the user never
  /// picked a level (it's the phone's default), drop to reduced for this session. Nothing is
  /// saved, so the next launch starts at the phone's default again. A level the user picked
  /// stays; they're asked instead ([suggestReduce]).
  void lagged(int count) {
    final prefs = DialerPrefs.instance;
    if (count == 0 || !isFull) return;
    _strikes += count;
    if (_strikes < stepDownAfter) return;
    if (prefs.effectsSaved) {
      suggestReduce.value = true;
    } else {
      prefs.visualEffects.value = 'reduced';
    }
  }

  /// Effects off: solid One UI fills, no blur anywhere.
  bool get isOff => level == 'off';

  /// Below full effects, glass is OneSpend's flat One UI fill (light mode: flat grey, with no
  /// shadows): translucent over a blur when reduced (every blur on a page sharing one backdrop
  /// read), solid when off.
  Color oneUIFill({required bool light}) {
    final fill = light ? OneUIPalette.lightFlat.pill.withValues(alpha: .8) : floatingColor;
    return isOff ? fill.withValues(alpha: 1) : fill;
  }

  Color get activePillColor => OneUITheme.surfacePillActive;
  Gradient? get activePillGradient => null;
  Gradient? get activePillRimGradient => null;

  Color resolveCardBackground() => cardColor;
}
