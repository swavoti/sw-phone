import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../core/haptics/haptics.dart';
import '../core/diagnostics/lag_diagnostics.dart';
import '../core/telecom/telecom_bridge.dart';
import '../features/contacts/contact_details_screen.dart';
import '../features/contacts/contacts_screen.dart';
import '../features/contacts/editor/contact_editor_screen.dart';
import '../features/keypad/keypad_screen.dart';
import '../features/recents/call_log_repository.dart';
import '../features/recents/recents_screen.dart';
import '../theme/one_ui_theme.dart';
import 'full_screen_prompt.dart';
import 'return_to_call_banner.dart';
import 'official_build.dart';
import 'reduce_effects_prompt.dart';
import 'sideload_warning.dart';
import '../l10n/l10n.dart';

/// A tab's selection actions (a docked `OneUIFloatingActionBar`). While set, the nav
/// bar morphs into them (OneSpend's `dockedContent`).
final ValueNotifier<Widget?> navDock = ValueNotifier(null);

/// Calls and Contacts under the floating nav bar, with the keypad as a sheet over
/// Calls. Tabs stay alive (IndexedStack) and the keypad stays offstage on Contacts,
/// so a half-typed number survives switching tabs.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> with WidgetsBindingObserver {
  final _input = ValueNotifier('');
  final _keypadOpen = ValueNotifier(false);
  int _tab = 0;
  final _backdrop = BackdropKey();

  /// Built once, so switching tabs (a rebuild of this shell) doesn't rebuild the Calls list.
  // Scrolling Calls by hand drops the keypad so the list has the screen.
  late final Widget _calls = NotificationListener<ScrollStartNotification>(
    onNotification: (n) {
      if (n.dragDetails != null) _keypadOpen.value = false;
      return false;
    },
    child: RecentsScreen(dialInput: _input, keypadOpen: _keypadOpen),
  );

  List<NavigationDestination> _destinations(BuildContext context) => [
    NavigationDestination(
      icon: const Icon(Icons.call_outlined),
      selectedIcon: const Icon(Icons.call_rounded),
      label: context.l10n.navCalls,
    ),
    NavigationDestination(
      icon: const Icon(Icons.people_alt_outlined),
      selectedIcon: const Icon(Icons.people_alt_rounded),
      label: context.l10n.navContacts,
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // A cold start opens on Calls without a resume event or a tab tap.
    CallLogRepository.instance.markMissedSeen();
    // `tel:` links open on the keypad with the number filled in.
    TelecomBridge.instance.onDialIntent = _dial;
    TelecomBridge.instance.consumeDialNumber().then((n) {
      if (n != null) _dial(n);
    });
    // The missed-call notification opens Calls with the keypad down.
    TelecomBridge.instance.onOpenRecents = _openRecents;
    TelecomBridge.instance.consumeOpenRecents().then((open) {
      if (open) _openRecents();
    });
    // The Contacts icon, and contacts other apps ask us to show, edit or add.
    TelecomBridge.instance.onContactAction = _contactAction;
    TelecomBridge.instance.consumeContactAction().then((action) {
      if (action != null) _contactAction(action);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      warnIfSideloaded(context)
          .then((_) => mounted ? noteIfUnofficial(context) : null)
          .then((_) => mounted ? askForFullScreen(context) : null);
    });
    OneUIEffectsController.instance.suggestReduce.addListener(_suggestReduce);
  }

  void _suggestReduce() {
    if (mounted) suggestReducedEffects(context);
  }

  void _contactAction(Map<Object?, Object?> action) {
    if (!mounted) return;
    _keypadOpen.value = false;
    _select(1);
    final id = action['id'] as String?;
    switch (action['kind']) {
      case 'view' when id != null:
        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ContactDetailsScreen(contactId: id)));
      case 'edit' when id != null:
        openContactEditor(context, contactId: id);
      case 'insert':
        openContactEditor(context, number: action['phone'] as String?, name: action['name'] as String?, rise: true);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _tab == 0) CallLogRepository.instance.markMissedSeen();
  }

  void _select(int tab) {
    LagDiagnostics.instance.screen(tab == 0 ? 'calls' : 'contacts');
    LagDiagnostics.instance.action(tab == 0 ? DiagnosticAction.tabCalls : DiagnosticAction.tabContacts);
    if (!mounted) return;
    setState(() => _tab = tab);
    if (tab == 0) CallLogRepository.instance.markMissedSeen();
  }

  void _openRecents() {
    _keypadOpen.value = false;
    _select(0);
  }

  void _dial(String number) {
    if (!mounted) return;
    _input.value = number;
    _keypadOpen.value = true;
    _select(0);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    TelecomBridge.instance.onDialIntent = null;
    TelecomBridge.instance.onOpenRecents = null;
    TelecomBridge.instance.onContactAction = null;
    OneUIEffectsController.instance.suggestReduce.removeListener(_suggestReduce);
    _input.dispose();
    _keypadOpen.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([navDock, _keypadOpen]),
      builder: (context, _) {
        final docked = navDock.value;
        final Widget? fab = docked != null
            ? null
            : _tab == 1
            ? FloatingActionButton(
                heroTag: null,
                tooltip: context.l10n.createContact,
                onPressed: () => openContactEditor(context),
                child: const Icon(Icons.add_rounded),
              )
            : _keypadOpen.value
            ? null
            : FloatingActionButton(
                heroTag: null,
                tooltip: context.l10n.showKeypad,
                onPressed: () => _keypadOpen.value = true,
                child: const Icon(Icons.dialpad_rounded),
              );

        return Scaffold(
          resizeToAvoidBottomInset: false,
          floatingActionButton: fab,
          bottomNavigationBar: docked != null
              ? Material(
                  color: Theme.of(context).colorScheme.surfaceContainer,
                  child: SafeArea(
                    top: false,
                    child: SizedBox(height: 80, child: Center(child: docked)),
                  ),
                )
              : NavigationBar(
                  selectedIndex: _tab,
                  onDestinationSelected: (index) {
                    Haptics.tap();
                    _select(index);
                  },
                  destinations: _destinations(context),
                ),
          body: Stack(
            children: [
              ListenableBuilder(
                listenable: OneUIEffectsController.instance,
                builder: (context, tabs) => BackdropGroup(
                  backdropKey: OneUIEffectsController.instance.isFull
                      ? _backdrop
                      : BackdropGroup.of(context)?.backdropKey ?? _backdrop,
                  child: GlassBackdropGroup(child: tabs!),
                ),
                child: Stack(
                  children: [
                    IndexedStack(index: _tab, children: [_calls, const ContactsScreen()]),
                    Offstage(
                      offstage: _tab != 0,
                      child: KeypadScreen(input: _input, open: _keypadOpen, isActive: _tab == 0),
                    ),
                  ],
                ),
              ),
              StreamBuilder(
                stream: TelecomBridge.instance.callState,
                builder: (context, calls) => ongoingCall(calls.data) == null
                    ? const SizedBox.shrink()
                    : Positioned(
                        left: 16,
                        bottom: 16,
                        child: FloatingActionButton.extended(
                          heroTag: null,
                          backgroundColor: context.palette.green,
                          foregroundColor: Colors.white,
                          onPressed: TelecomBridge.instance.showInCallScreen,
                          icon: const Icon(Icons.phone_in_talk_rounded),
                          label: Text(context.l10n.returnToCall),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
