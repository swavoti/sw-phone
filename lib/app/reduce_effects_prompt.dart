import 'package:flutter/material.dart';

import '../core/prefs/dialer_prefs.dart';
import '../core/telecom/telecom_bridge.dart';
import '../l10n/l10n.dart';
import '../theme/one_ui_effects.dart';
import '../widgets/cos_dialog.dart';

/// Someone who picked Full effects on a phone whose chip starts lower (`DeviceTier.kt`), and whose
/// frames keep stalling, is asked once ever whether to go back to the phone's level.
Future<void> suggestReducedEffects(BuildContext context) async {
  final prefs = DialerPrefs.instance;
  if (!OneUIEffectsController.instance.suggestReduce.value || await prefs.effectsSuggested()) return;
  final Object? tier;
  try {
    tier = (await TelecomBridge.instance.effectsDefault())['tier'];
  } catch (_) {
    return;
  }
  if (tier != 'off' && tier != 'reduced') return;
  await prefs.setEffectsSuggested();
  if (!context.mounted || !OneUIEffectsController.instance.isFull) return;
  final l10n = context.l10n;
  final reduce = await showCosConfirm(
    context,
    title: l10n.reduceVisualEffects,
    message: l10n.lagSuggestMessage,
    cancelLabel: l10n.notNow,
    confirmLabel: l10n.reduce,
  );
  if (reduce) await prefs.setVisualEffects(tier as String);
}
