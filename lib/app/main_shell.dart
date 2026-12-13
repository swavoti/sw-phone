import 'package:flutter/foundation.dart' show ValueListenable;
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
import '../widgets/call_glyph.dart';
import '../widgets/one_ui_floating_nav_bar.dart';
import '../theme/one_ui_theme.dart';
import '../widgets/press_glow.dart';
import 'full_screen_prompt.dart';
import 'layout.dart';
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
  final _keypadOpen = ValueNotifier(true);
  // While New contact is out of the + (the card is the button).
  final _addHidden = ValueNotifier(false);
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

  List<OneUINavItem> _items(BuildContext context) => [
    OneUINavItem(activeIcon: Icons.call_rounded, inactiveIcon: Icons.call_outlined, label: context.l10n.navCalls),
    OneUINavItem(
      activeIcon: Icons.people_alt_rounded,
      inactiveIcon: Icons.people_alt_outlined,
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
    _addHidden.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Hosted like OneSpend's home shell: the bar floats over the tabs in a Stack (it
    // fills its parent's height); each tab draws its own top scrim. The keypad sheet sits
    // over Calls, above the bar's baseline. Tabs pad themselves with navBarClearance().
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // The tabs' glass controls and the keypad sheet don't overlap, so their blurs share
          // one backdrop read instead of one each. The nav bar, drawn over the keypad, keeps
          // its own (it must blur the sheet too). Reduced visual effects joins them all in the
          // page's one read: the nav bar then blurs Calls under the sheet, which the sheet's own
          // blur of the same Calls already matches. The key changes, not the tree, so the tabs
          // keep their state. Liquid glass (Full refraction) shares its own read the same way,
          // through GlassBackdropGroup.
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
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            // Settings › Display size › Navigation bar: grows from the bar's bottom edge, which stays
            // on the shared baseline.
            child: Transform.scale(
              scale: navBarScale(context),
              alignment: Alignment.bottomCenter,
              origin: Offset(0, -(MediaQuery.paddingOf(context).bottom + kNavBarVerticalPadding)),
              child: StreamBuilder(
                stream: TelecomBridge.instance.callState,
                builder: (context, calls) => ListenableBuilder(
                  listenable: Listenable.merge([navDock, _keypadOpen]),
                  builder: (context, _) => OneUIFloatingNavBar(
                    currentIndex: _tab,
                    dockedContent: navDock.value,
                    onTap: (index) {
                      Haptics.tap();
                      _select(index);
                    },
                    items: _items(context),
                    leading: ongoingCall(calls.data) == null
                        ? null
                        : _RoundAction(
                            key: const ValueKey('call'),
                            // The handset with sound waves: an ongoing call, not a call key.
                            icon: Icons.phone_in_talk_rounded,
                            tooltip: context.l10n.returnToCall,
                            onPressed: TelecomBridge.instance.showInCallScreen,
                          ),
                    trailing: navDock.value != null
                        ? null
                        : _tab == 1
                        ? _RoundAction(
                            key: const ValueKey('action'),
                            icon: Icons.add_rounded,
                            tooltip: context.l10n.createContact,
                            // New contact grows out of the button, as on ColorOS 17.
                            hidden: _addHidden,
                            onPressedAt: (at) => openContactEditor(context, growFrom: at, hiding: _addHidden),
                          )
                        : _keypadOpen.value
                        ? null
                        : _RoundAction(
                            key: const ValueKey('action'),
                            icon: Icons.dialpad_rounded,
                            tooltip: context.l10n.showKeypad,
                            onPressed: () => _keypadOpen.value = true,
                          ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The green round button beside the nav bar, lit like the keypad's Call button.
class _RoundAction extends StatelessWidget {
  const _RoundAction({
    super.key,
    required this.icon,
    required this.tooltip,
    this.onPressed,
    this.onPressedAt,
    this.hidden,
  }) : assert((onPressed == null) != (onPressedAt == null));
  final IconData icon;

  /// Hides the button while true (a page grown out of it stands in for it).
  final ValueListenable<bool>? hidden;
  static final _shown = ValueNotifier(false);
  final String tooltip;
  final VoidCallback? onPressed;

  /// Like [onPressed], given where the button is in the navigator, for a page that grows out of it.
  final void Function(Rect at)? onPressedAt;

  @override
  Widget build(BuildContext context) {
    // Always wrapped, so switching tabs keeps the button and cross-fades its icon.
    return ValueListenableBuilder<bool>(
      valueListenable: hidden ?? _shown,
      child: _button(context),
      builder: (context, hidden, button) => Opacity(opacity: hidden ? 0 : 1, child: button),
    );
  }

  Widget _button(BuildContext context) {
    // Builder: the press measures the slot, not the button, which the press has swollen by then.
    return Builder(
      builder: (slot) => SizedBox.square(
        dimension: kFloatingNavBarHeight,
        child: LitButton(
          color: context.palette.green,
          shape: const CircleBorder(),
          child: FloatingActionButton(
            heroTag: null,
            tooltip: tooltip,
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            shape: const CircleBorder(),
            elevation: 0,
            highlightElevation: 0,
            onPressed:
                onPressed ??
                () {
                  final box = slot.findRenderObject()! as RenderBox;
                  final navigator = Navigator.of(context).context.findRenderObject();
                  // Through any scale above it (the bar's display size), size included.
                  final at = MatrixUtils.transformRect(box.getTransformTo(navigator), Offset.zero & box.size);
                  // The 56 dp button drawn centred in the 58 dp slot.
                  onPressedAt!(at.deflate(at.width / kFloatingNavBarHeight));
                },
            // Switching tabs keeps the button and cross-fades its icon.
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: CallGlyph(icon, key: ValueKey(icon), size: icon == Icons.add_rounded ? 42 : 34),
            ),
          ),
        ),
      ),
    );
  }
}
