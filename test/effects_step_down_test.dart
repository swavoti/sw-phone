import 'dart:ui' show FrameTiming;

import 'package:dialer/core/prefs/dialer_prefs.dart';
import 'package:dialer/theme/one_ui_effects.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final prefs = DialerPrefs.instance;
  final effects = OneUIEffectsController.instance;

  FrameTiming frame(double ms) {
    final us = (ms * 1000).round();
    return FrameTiming(
      vsyncStart: 0,
      buildStart: 0,
      buildFinish: 1000,
      rasterStart: 1000,
      rasterFinish: 1000 + us,
      rasterFinishWallTime: 1000 + us,
    );
  }

  setUp(() {
    effects
      ..resetLag()
      ..suggestReduce.value = false;
    prefs
      ..effectsSaved = false
      ..visualEffects.value = 'full';
  });

  test('frozen frames lower an unsaved full default to reduced, saving nothing', () {
    effects.frames([for (var i = 1; i < OneUIEffectsController.stepDownAfter; i++) frame(800)]);
    expect(prefs.visualEffects.value, 'full');
    effects.frames([frame(800)]);
    expect(prefs.visualEffects.value, 'reduced');
    expect(prefs.effectsSaved, isFalse);
  });

  test('steady stutter counts too; smooth or briefly slow frames never do', () {
    final window = OneUIEffectsController.stutterWindow;
    // Smooth, and a stretch where only a few frames are slow.
    effects.frames([for (var i = 0; i < window * 5; i++) frame(i % 10 == 0 ? 50 : 10)]);
    expect(prefs.visualEffects.value, 'full');
    // Most frames at 40 ms (a budget phone at full effects), for three windows.
    effects.frames([for (var i = 0; i < window * (OneUIEffectsController.stepDownAfter - 1); i++) frame(40)]);
    expect(prefs.visualEffects.value, 'full');
    effects.frames([for (var i = 0; i < window; i++) frame(40)]);
    expect(prefs.visualEffects.value, 'reduced');
  });

  test("a level the user picked is never changed: at full they're asked instead", () {
    prefs
      ..effectsSaved = true
      ..visualEffects.value = 'reduced';
    effects.lagged(OneUIEffectsController.stepDownAfter * 2);
    expect(effects.suggestReduce.value, isFalse);
    prefs.visualEffects.value = 'full';
    effects.lagged(OneUIEffectsController.stepDownAfter * 2);
    expect(prefs.visualEffects.value, 'full');
    expect(effects.suggestReduce.value, isTrue);
  });
}
