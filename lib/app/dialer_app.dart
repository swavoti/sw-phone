import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../core/contacts/contacts_repository.dart';
import '../core/diagnostics/lag_diagnostics.dart';
import '../core/prefs/dialer_prefs.dart';
import '../core/security/app_lock.dart';
import '../core/telecom/telecom_bridge.dart';
import '../features/blocking/blocking_repository.dart';
import '../features/recents/call_log_repository.dart';
import '../features/security/lock_screen.dart';
import '../features/setup/onboarding_screen.dart';
import '../features/setup/setup_screen.dart';
import '../l10n/l10n.dart';
import '../theme/one_ui_theme.dart';
import '../widgets/liquid_body.dart';
import 'layout.dart';
import 'main_shell.dart';

class DialerApp extends StatelessWidget {
  const DialerApp({super.key});

  /// Whether the app is the default phone app and onboarding is due, asked in `main()` beside the
  /// other startup reads: the first frame is then the real screen, not a blank page while Android
  /// answers (up to a second on a cold start, after the launch screen had already gone).
  static (bool, bool)? _preloaded;

  static Future<void> preloadSetup() async {
    try {
      final isDefault = await TelecomBridge.instance.isDefaultDialer();
      _preloaded = (isDefault, await _onboardingDue(isDefault, setupShown: false));
      await refreshDynamicSeed();
    } on Object {
      // The gate asks again after the first frame.
    }
  }

  static Future<void> refreshDynamicSeed() async {
    final argb = await TelecomBridge.instance.getDynamicSeedColor();
    OneUITheme.dynamicSeed.value = argb == null ? null : Color(argb);
  }
  static final _diagnosticsObserver = DiagnosticsNavigatorObserver();

  @override
  Widget build(BuildContext context) {
    const transitions = PageTransitionsTheme(builders: {TargetPlatform.android: _GroupedSlide()});
    final prefs = DialerPrefs.instance;
    return ListenableBuilder(
      // The effects level and dynamic seed too.
      listenable: Listenable.merge([prefs.themeMode, prefs.language, prefs.visualEffects, OneUITheme.dynamicSeed]),
      builder: (context, _) => MaterialApp(
        title: 'Sw-phone',
        locale: appLocale(prefs.language.value),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        navigatorObservers: [_diagnosticsObserver, SettingsDirection.instance],
        debugShowCheckedModeBanner: false,
        theme: OneUITheme.lightTheme.copyWith(pageTransitionsTheme: transitions),
        darkTheme: OneUITheme.darkTheme.copyWith(pageTransitionsTheme: transitions),
        themeMode: switch (prefs.themeMode.value) {
          'light' => ThemeMode.light,
          'dark' => ThemeMode.dark,
          _ => ThemeMode.system,
        },
        scrollBehavior: OneUITheme.scrollBehavior,
        // Status and navigation bar icons follow the page.
        builder: (context, child) => AnnotatedRegion(
          value: context.palette.isLight ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
          child: DesignWidth(
            child: LiquidQualityScope(child: ReducedMotionPages(child: child!)),
          ),
        ),
        home: const _SetupGate(),
      ),
    );
  }
}

/// Android's predictive back (the system back swipe drags the page), with each page's glass
/// controls (`CallGlass`) sharing one backdrop read, as the shell's tabs do: a separate read
/// per button splits the GPU pass every frame.
/// Extends the builder (not wraps it) so pages keep its 450 ms duration.
class _GroupedSlide extends PredictiveBackPageTransitionsBuilder {
  const _GroupedSlide();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => super.buildTransitions(
    route,
    context,
    animation,
    secondaryAnimation,
    // Liquid glass shares its own read the same way.
    SettingsDirection.wrap(context, route, BackdropGroup(child: GlassBackdropGroup(child: child))),
  );
}

/// Android's Remove animations makes page changes instant: Flutter's page routes don't follow
/// it themselves (their duration comes from the theme's builder). Sits above the Navigator.
class ReducedMotionPages extends StatelessWidget {
  const ReducedMotionPages({super.key, required this.child});
  final Widget child;

  static const _instant = PageTransitionsTheme(builders: {TargetPlatform.android: _NoTransition()});

  @override
  Widget build(BuildContext context) => MediaQuery.disableAnimationsOf(context)
      ? Theme(
          data: Theme.of(context).copyWith(pageTransitionsTheme: _instant),
          child: child,
        )
      : child;
}

/// No animation, but the same shared backdrop read as [_GroupedSlide]. Back still pops through
/// the system callback, without the swipe preview.
class _NoTransition extends PageTransitionsBuilder {
  const _NoTransition();

  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Duration get reverseTransitionDuration => Duration.zero;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => SettingsDirection.wrap(context, route, BackdropGroup(child: GlassBackdropGroup(child: child)));
}

/// Whether onboarding shows: after this run's [SetupScreen] ([setupShown]), or when nothing is
/// saved yet (cleared data keeps the role).
Future<bool> _onboardingDue(bool isDefault, {required bool setupShown}) async {
  final prefs = DialerPrefs.instance;
  if (!isDefault || await prefs.onboarded()) return false;
  if (setupShown || await prefs.isFresh()) return true;
  prefs.setOnboarded().ignore();
  return false;
}

/// Shows [SetupScreen] until the app is the default phone app, then [OnboardingScreen] once.
class _SetupGate extends StatefulWidget {
  const _SetupGate();

  @override
  State<_SetupGate> createState() => _SetupGateState();
}

class _SetupGateState extends State<_SetupGate> with WidgetsBindingObserver {
  bool? _isDefault; // null while checking

  /// Onboarding shows after this run's [SetupScreen], or when nothing is saved yet (cleared data
  /// keeps the role). Someone who had the role and their settings when it shipped is no new user.
  bool _setupShown = false;
  bool _onboarding = false;

  /// App lock's cover, on top of every page while [AppLock.locked].
  LockRoute? _lockRoute;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AppLock.instance.locked.addListener(_syncLock);
    if (DialerApp._preloaded case (final isDefault, final onboarding)) {
      DialerApp._preloaded = null;
      // After the first frame: reading the saved lists before it held the launch screen up longer.
      WidgetsBinding.instance.addPostFrameCallback((_) => _startData());
      _isDefault = isDefault;
      _setupShown = !isDefault;
      _onboarding = onboarding;
    } else {
      _check();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) AppLock.instance.left().ignore();
    if (state == AppLifecycleState.resumed) {
      AppLock.instance.returned();
      _check(); // the role can be changed in Settings
      DialerApp.refreshDynamicSeed().ignore();
      TelecomBridge.instance.getSims().ignore(); // and the SIMs, read ahead for the SIM menu (quickSims)
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    AppLock.instance.locked.removeListener(_syncLock);
    super.dispose();
  }

  /// Setup and onboarding show nothing private, so only the shell gets locked.
  void _syncLock() {
    if (!mounted) return;
    final lock = AppLock.instance.locked.value && _isDefault == true && !_onboarding;
    if (lock == (_lockRoute != null)) return;
    final navigator = Navigator.of(context);
    if (lock) {
      navigator.push(_lockRoute = LockRoute());
      setState(() {}); // the shell goes in under the cover (build held it back until now)
    } else {
      final route = _lockRoute!;
      _lockRoute = null;
      // On top it fades into the app; under a page pushed while locked (a tel: link), it just goes.
      if (route.isCurrent && !MediaQuery.disableAnimationsOf(context)) {
        navigator.pop();
      } else {
        navigator.removeRoute(route);
      }
    }
  }

  Future<void> _check() async {
    final isDefault = await TelecomBridge.instance.isDefaultDialer();
    if (!mounted || isDefault == _isDefault) return;
    _startData();
    final onboarding = await _onboardingDue(isDefault, setupShown: _setupShown);
    if (!mounted) return;
    setState(() {
      _isDefault = isDefault;
      _setupShown |= !isDefault;
      _onboarding = onboarding;
    });
  }

  /// Contacts and call-log access arrive with the role. The tabs listen to the
  /// repositories, so the shell shows right away and fills in as data arrives.
  void _startData() {
    // The call log first: Recents is the first screen, and it reads on a queue of its own.
    CallLogRepository.instance.start();
    ContactsRepository.instance.start();
    BlockingRepository.instance.load();
  }

  void _onboarded() {
    DialerPrefs.instance.setOnboarded().ignore();
    setState(() => _onboarding = false);
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncLock());
    return switch (_isDefault) {
      null => const Scaffold(),
      true when _onboarding => OnboardingScreen(onDone: _onboarded),
      // Locked before its cover is up (the first frame): never a frame of calls under no cover.
      true when AppLock.instance.locked.value && _lockRoute == null => const Scaffold(),
      true => const MainShell(),
      false => SetupScreen(onDone: _check),
    };
  }
}
