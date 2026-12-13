import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import 'app/dialer_app.dart';
import 'app/in_call_app.dart';
import 'core/billing/tips.dart';
import 'core/crash_reporting.dart';
import 'core/diagnostics/lag_diagnostics.dart';
import 'core/prefs/dialer_prefs.dart';
import 'core/security/app_lock.dart';
import 'core/telecom/telecom_bridge.dart';
import 'features/in_call/call_background.dart';
import 'features/in_call/call_screen_widgets.dart';
import 'features/recents/call_log.dart';
import 'features/recents/call_log_repository.dart';
import 'features/updates/presentation/update_controller.dart';
import 'theme/one_ui_theme.dart';

/// Main UI: dial pad, recents, contacts.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LagDiagnostics.startup('main_start');
  _profileServiceAddress();
  // Not awaited: the first frame mustn't wait on Firebase's round trips (as in inCallMain).
  unawaited(initCrashReporting());
  // Not awaited: rows use the defaults until the saved choices arrive a moment later.
  DialerPrefs.instance.loadChoices();
  // Both before the first frame (no flash of the wrong look or, below Android 13, which doesn't
  // hand Flutter the per-app language, the wrong language), but side by side.
  await (
    DialerPrefs.instance.loadAppearance(),
    DialerPrefs.instance.loadLanguage(),
    _followSystemFont(),
    AppLock.instance.load(), // and the lock: a locked app mustn't flash its content
    DialerApp.preloadSetup(), // and the role, so the first frame isn't a blank page
    TelecomBridge.instance.loadNumberHome(), // and the country, before Recents groups by number
    CallLogRepository.instance.preloadCached(), // and the last Recents, so it doesn't open empty
  ).wait;
  LagDiagnostics.startup('main_ready');
  DialerPrefs.instance.navStyle.addListener(_warmLiquidGlass);
  _warmLiquidGlass();
  AppLifecycleListener(onResume: DialerPrefs.instance.loadLanguage);
  OneUIEffectsController.instance.watchFrames();
  // The bundled Roboto (the glass version numeral) and AOSP's status bar icons (res/drawable/ic_stat_*.xml)
  // under About › Open source licences; both are Apache 2.0.
  LicenseRegistry.addLicense(() async* {
    final apache = await rootBundle.loadString('assets/fonts/Roboto-LICENSE.txt');
    yield LicenseEntryWithLineBreaks(['Roboto'], apache);
    yield LicenseEntryWithLineBreaks([
      'Android Open Source Project',
    ], 'Copyright (C) 2017 The Android Open Source Project\nMaterial Icons, Copyright Google LLC\n\n$apache');
  });
  LagDiagnostics.traceFirstFrame();
  runApp(LiquidGlassWidgets.wrap(brightnessResolver: Theme.maybeBrightnessOf, child: const DialerApp()));
  // Play's update API needs a foreground activity, so ask after the first frame.
  WidgetsBinding.instance.addPostFrameCallback(
    (_) => UpdateController.instance.loadPreferences().then((_) => UpdateController.instance.autoCheck()),
  );
  // A tip paid later (e.g. in cash) must be consumed within 3 days or Play refunds it.
  unawaited(Tips.instance.resumePending());
}

/// The glass package's shaders, loaded once and only when Settings › Glass style is Liquid glass
/// (the only time the main app draws the package's glass). Its frame monitor stays off: our lag
/// diagnostics already watch frames, and its warnings would reach Crashlytics.
void _warmLiquidGlass() {
  if (DialerPrefs.instance.navStyle.value != 'liquid') return;
  DialerPrefs.instance.navStyle.removeListener(_warmLiquidGlass);
  unawaited(LiquidGlassWidgets.initialize(enablePerformanceMonitor: false));
}

/// ColorOS / realme UI's Display settings font (OPPO Sans or OPPO Serif) for the theme.
Future<void> _followSystemFont() async {
  try {
    final name = await TelecomBridge.instance.systemFontName();
    OneUITheme.followSystemFont(name);
    unawaited(_logSystemFont(name));
  } catch (error) {
    debugPrint('Could not read the system font: $error');
  }
}

/// Reports show the font name the phone gave and the family the app picked for it.
Future<void> _logSystemFont(String? name) async {
  try {
    await crashReportingStarted;
    await FirebaseCrashlytics.instance.setCustomKey('font_system', name ?? '');
    await FirebaseCrashlytics.instance.setCustomKey('font_family', OneUITheme.fontFamily);
  } catch (_) {
    // Firebase isn't set up (tests, builds without google-services.json).
  }
}

void _profileServiceAddress() {
  if (!kProfileMode) return;
  developer.Service.getInfo()
      .then((info) async {
        if (info.serverUri != null) {
          await File('${Directory.systemTemp.path}/dialer-vm-service.txt').writeAsString(info.serverUri.toString());
        }
      })
      .catchError((Object error) => debugPrint('Could not save profile service address: $error'));
}

/// Runs on the pre-warmed engine started by `InCallEngine.kt` for the call screen.
/// [args]: the phone's font name, then the SIM country's calling code and trunk prefix
/// (`InCallEngine.kt`); each empty when unknown.
@pragma('vm:entry-point')
Future<void> inCallMain(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  _profileServiceAddress();
  // Not awaited: the ringing screen's first frame mustn't wait on Firebase's round trips.
  unawaited(initCrashReporting(engine: 'in_call'));
  // Before the theme is built (once). Handed in, not asked for: a call to Android waited on its
  // main thread, busy with the ringing call.
  OneUITheme.followSystemFont(args.firstOrNull);
  // Before the first caller is looked up: number keys depend on the country.
  if (args case [_, final code, final trunk, ...] when code.isNotEmpty) {
    numberHome = (code: code, trunk: trunk);
  } else {
    unawaited(TelecomBridge.instance.loadNumberHome()); // the SIM wasn't ready
  }
  // Settings › Call screen effects, never awaited: a ringing call must not wait on storage. It
  // can change while this engine is cached, so it's read again whenever the call screen resumes.
  unawaited(DialerPrefs.instance.loadCallEffects());
  unawaited(DialerPrefs.instance.loadLanguage());
  CallerLookup.start();
  AppLifecycleListener(
    onResume: () {
      DialerPrefs.instance.loadCallEffects();
      CallBackgrounds.instance.refresh();
      DialerPrefs.instance.loadLanguage();
    },
  );
  // No LiquidGlassWidgets.initialize(): it preloads the package's glass shaders,
  // and the call screen draws none (its glass is our own; the package only supplies the press).
  runApp(LiquidGlassWidgets.wrap(brightnessResolver: Theme.maybeBrightnessOf, child: const InCallApp()));
}
