import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../app/app_info.dart';
import '../../core/config/app_version.dart';
import '../../core/prefs/dialer_prefs.dart';
import '../../core/telecom/call_info.dart';
import '../../core/telecom/telecom_bridge.dart';
import '../../theme/one_ui_theme.dart';
import '../../widgets/cos_subpage.dart';
import '../../widgets/one_ui_subpage.dart';
import '../../widgets/round_header_controls.dart';
import '../../widgets/choice_row.dart';
import '../contacts/manage_contacts_screen.dart';
import '../../widgets/one_ui_toast.dart';
import '../../widgets/one_ui_group_card.dart';
import '../blocking/blocking_repository.dart';
import '../blocking/blocking_screen.dart';
import '../updates/presentation/update_controller.dart';
import 'about_screen.dart';
import 'backup_screen.dart';
import 'call_recording_screen.dart';
import 'call_settings_pages.dart';
import 'dialing_settings_screen.dart';
import 'display_settings_screen.dart';
import 'help_feedback_screen.dart';
import '../keypad/t9.dart';
import '../search/search_screen.dart';
import 'settings_search.dart';
import 'software_update_screen.dart';
import 'privacy_screen.dart';
import 'support_screen.dart';
import 'vip_calls_screen.dart';
import '../../app/layout.dart';
import '../../l10n/l10n.dart';
import '../../core/ask_permission.dart';

/// Call settings, plus a health check of everything incoming calls depend on.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with WidgetsBindingObserver {
  final _telecom = TelecomBridge.instance;
  final _searchKey = GlobalKey();
  Map<Object?, Object?> _health = const {};
  bool _bluetoothNames = true;

  /// One Recorder (the sideloaded companion); null when it isn't installed.
  RecorderInfo? _recorder;
  AppVersion? _version;

  /// For the SIM cards row's value (Always SIM 1...).
  List<SimCard> _sims = const [];

  /// Android 17 lets VoIP apps share their calls with Recents; earlier phones have no switch for it.
  bool get _appCallLog => (_health['sdk'] as int? ?? 0) >= 37;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Their values show on the Display and Language rows.
    DialerPrefs.instance.themeMode.addListener(_rebuild);
    DialerPrefs.instance.language.addListener(_rebuild);
  }

  bool _loadStarted = false;

  /// The first load waits until the page has slid in: its replies would otherwise rebuild the
  /// page (and its glass) during the transition.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SettingsDirection.instance.add(ModalRoute.of(context));
    if (_loadStarted) return;
    _loadStarted = true;
    final animation = ModalRoute.of(context)?.animation;
    if (animation == null || animation.isCompleted) return _refreshAll();
    void opened(AnimationStatus status) {
      if (!status.isCompleted) return;
      animation.removeStatusListener(opened);
      _refreshAll();
    }

    animation.addStatusListener(opened);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh(); // back from a system settings screen
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    DialerPrefs.instance.themeMode.removeListener(_rebuild);
    DialerPrefs.instance.language.removeListener(_rebuild);
    super.dispose();
  }

  void _rebuild() => setState(() {});

  void _refreshAll() => _refresh(all: true);

  /// One rebuild for every reply; [all] adds the version, which only changes elsewhere.
  Future<void> _refresh({bool all = false}) async {
    final (health, bluetoothNames, recorder, version, sims) = await (
      _telecom.getCallHealth(),
      Permission.bluetoothConnect.isGranted,
      _telecom.getRecorder(),
      all ? AppVersion.current() : Future.value(_version),
      _telecom.getSims(),
    ).wait;
    if (mounted) {
      setState(() {
        _health = health;
        _recorder = recorder;
        _bluetoothNames = bluetoothNames;
        _version = version;
        _sims = sims;
      });
    }
  }

  Future<void> _allowBluetoothNames() async {
    await allowBluetoothNames();
    _refresh();
  }

  // Back from a page: its summary on this one (SIM cards, Display, Language) may have changed.
  void _push(Widget page) =>
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => page))
          .then((_) => mounted ? setState(() {}) : null);

  /// Rows only for problems; empty when everything incoming calls need is in place.
  List<OneUIGroupItem> get _problems {
    if (_health.isEmpty) return const [];
    return [
      if (_health['isDefaultDialer'] != true)
        _problem(context.l10n.notDefaultApp, context.l10n.notDefaultAppSubtitle, () async {
          await _telecom.requestDefaultDialer();
          _refresh();
        }),
      if (_health['notificationsEnabled'] != true)
        _problem(
          context.l10n.notificationsOff,
          context.l10n.notificationsOffSubtitle,
          () => _telecom.openSystemSettings('notifications'),
        ),
      if (_health['fullScreenAllowed'] != true)
        _problem(
          context.l10n.fullScreenOff,
          context.l10n.fullScreenOffSubtitle,
          () => _telecom.openSystemSettings('fullScreen'),
        ),
      if (_health['ringPopupAllowed'] == false)
        _problem(
          context.l10n.ringPopupOff,
          context.l10n.ringPopupOffSubtitle,
          () => _telecom.openSystemSettings('ringChannel'),
        ),
      if (_health['xiaomiPopupsAllowed'] == false)
        _problem(
          context.l10n.xiaomiPopupsOff,
          context.l10n.xiaomiPopupsOffSubtitle,
          () => _telecom.openSystemSettings('xiaomiPermissions'),
        ),
      if (BlockingRepository.instance.needsScreening && _health['screensCalls'] != true)
        _problem(context.l10n.blockingPaused, context.l10n.blockingPausedShort, () => _push(const BlockingScreen())),
      if (_health['vipRing'] == true && (_health['screensCalls'] != true || _health['dndAccess'] != true))
        _problem(context.l10n.vipNeedsAccess, context.l10n.vipNeedsAccessSubtitle, () => _push(const VipCallsScreen())),
      // Auto-record is on but the companion can't record (its setup was undone).
      if (_recorder case final r? when r.autoRecordMode != 'off' && r.consented && !r.ready)
        _problem(
          context.l10n.recordingNotSetUp,
          context.l10n.recordingNotSetUpSubtitle,
          () => _push(const CallRecordingScreen()),
        ),
      if (!_bluetoothNames)
        _problem(context.l10n.bluetoothNamesHidden, context.l10n.bluetoothNamesHiddenSubtitle, _allowBluetoothNames),
    ];
  }

  OneUIGroupItem _problem(String title, String subtitle, VoidCallback onFix) =>
      healthProblem(context, title, subtitle, onFix);

  @override
  Widget build(BuildContext context) {
    final problems = _problems;
    final l10n = context.l10n;
    // Settings follows the language's own direction (right to left in Arabic), and so does every
    // page opened from it (SettingsDirection); the rest of the app stays left to right.
    return Directionality(
      textDirection: WidgetsLocalizations.of(context).textDirection,
      child: _page(context, problems, l10n),
    );
  }

  Widget _page(BuildContext context, List<OneUIGroupItem> problems, AppLocalizations l10n) {
    // Unheaded groups, each row saying what's inside it; the header's search covers every row.
    return OneUISubpage(
      title: l10n.callSettings,
      // Search grows out of the button, as on Calls and Contacts.
      action: SearchMorphSource(
        key: _searchKey,
        child: RoundIconButton(
          icon: Icons.search_rounded,
          tooltip: l10n.searchSettings,
          onTap: () => openSearch(
            context,
            searchKey: _searchKey,
            hint: l10n.searchSettings,
            results: settingsSearchResults(recorder: _recorder != null, appCallLog: _appCallLog),
          ).then((_) => mounted ? setState(() {}) : null),
        ),
      ),
      builder: (context) => [
        if (problems.isNotEmpty) OneUIGroupCard(headerTitle: l10n.needsAttention, items: problems),
        OneUIGroupCard(
          items: [
            OneUIGroupItem(
              title: l10n.incomingCallReminders,
              subtitle: l10n.incomingCallsSubtitle,
              onTap: () => _push(const IncomingCallRemindersScreen()),
            ),
            OneUIGroupItem(
              title: l10n.answerButtons,
              subtitle: l10n.answerButtonsSubtitle,
              onTap: () => _push(const AnswerButtonsScreen()),
            ),
            OneUIGroupItem(
              title: l10n.answerEndCalls,
              subtitle: l10n.answerEndCallsSubtitle,
              onTap: () => _push(const AnswerEndCallsScreen()),
            ),
            OneUIGroupItem(
              title: l10n.vipCalls,
              subtitle: l10n.vipCallsSubtitle,
              onTap: () => _push(const VipCallsScreen()),
            ),
            // Only with One Recorder installed (the sideloaded companion); the Play app can't record alone.
            if (_recorder != null)
              OneUIGroupItem(
                title: l10n.callRecording,
                subtitle: l10n.callRecordingSubtitle,
                onTap: () =>
                    Navigator.of(context)
                        .push(MaterialPageRoute<void>(builder: (_) => const CallRecordingScreen()))
                        .then((_) => _refresh()),
              ),
          ],
        ),
        OneUIGroupCard(
          items: [
            OneUIGroupItem(
              title: l10n.simCards,
              value: SimSettingsScreen.choiceLabels(l10n, _sims)[DialerPrefs.instance.simChoice.value],
              onTap: () => _push(const SimSettingsScreen()),
            ),
            OneUIGroupItem(
              title: l10n.quickCalling,
              subtitle: l10n.quickCallingSubtitle,
              onTap: () => _push(const DialingSettingsScreen()),
            ),
            OneUIGroupItem(
              title: l10n.keypadSettings,
              subtitle: l10n.keypadSettingsSubtitle,
              onTap: () => _push(const KeypadSettingsScreen()),
            ),
          ],
        ),
        OneUIGroupCard(
          items: [
            OneUIGroupItem(
              title: l10n.blockAndFilter,
              subtitle: l10n.blockAndFilterSubtitle,
              onTap: () => _push(const BlockingScreen()),
            ),
            OneUIGroupItem(
              title: l10n.privacySecurity,
              subtitle: l10n.privacySecuritySubtitle,
              onTap: () => _push(const PrivacyScreen()),
            ),
          ],
        ),
        OneUIGroupCard(
          items: [
            OneUIGroupItem(
              title: l10n.displayAndEffects,
              value: DisplaySettingsScreen.themeLabels(l10n)[DialerPrefs.instance.themeMode.value],
              onTap: () => _push(const DisplaySettingsScreen()),
            ),
            OneUIGroupItem(
              title: l10n.settingsLanguageHeader,
              value: languageLabels(l10n)[DialerPrefs.instance.language.value],
              onTap: () => _push(const LanguageScreen()),
            ),
          ],
        ),
        OneUIGroupCard(
          items: [
            OneUIGroupItem(
              title: l10n.navContacts,
              subtitle: l10n.contactsSettingsSubtitle,
              onTap: () => _push(const ContactsSettingsScreen()),
            ),
            OneUIGroupItem(
              title: l10n.backUpRestore,
              subtitle: l10n.backUpRestoreSubtitle,
              onTap: () => _push(const BackupScreen()),
            ),
            OneUIGroupItem(
              title: l10n.androidSettings,
              subtitle: l10n.androidSettingsSubtitle,
              onTap: () => _push(AndroidSettingsScreen(appCallLog: _appCallLog)),
            ),
          ],
        ),
        OneUIGroupCard(
          items: [
            OneUIGroupItem(
              title: l10n.softwareUpdate,
              value: _version?.label,
              trailing: ListenableBuilder(
                listenable: UpdateController.instance,
                builder: (context, _) => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (UpdateController.instance.updateAvailable) ...[const OneUIDot(), const SizedBox(width: 6)],
                    Icon(Icons.chevron_right_rounded, size: 22, color: context.palette.textSecondary),
                  ],
                ),
              ),
              onTap: () => SoftwareUpdateScreen.open(context),
            ),
            OneUIGroupItem(title: l10n.supportOneDialer, onTap: () => _push(const SupportScreen())),
            OneUIGroupItem(title: l10n.helpFeedback, onTap: () => _push(const HelpFeedbackScreen())),
            OneUIGroupItem(
              title: l10n.privacyPolicy,
              onTap: () => _telecom.openSystemSettings('url:${AppInfo.privacyPolicyUrl}'),
            ),
            OneUIGroupItem(title: l10n.aboutOneDialer, onTap: () => _push(const AboutScreen())),
          ],
        ),
      ],
    );
  }
}

/// A Needs attention row, also on the first-run onboarding's health check.
OneUIGroupItem healthProblem(BuildContext context, String title, String subtitle, VoidCallback onFix) => OneUIGroupItem(
  leading: Icon(Icons.warning_amber_rounded, color: context.palette.error),
  title: title,
  subtitle: subtitle,
  subtitleColor: context.palette.error,
  onTap: onFix,
  value: context.l10n.fix,
);

/// Names the watch and earbuds in a call's audio menu.
Future<void> allowBluetoothNames() async {
  // Android stops asking after two refusals; then only the app's settings page can grant it.
  if (await Permission.bluetoothConnect.ask().isPermanentlyDenied) await openAppSettings();
}

/// A system screen that not every phone has (carrier settings, Contacts storage, Google's sync).
Future<void> openSystemSetting(BuildContext context, String page) async {
  try {
    await TelecomBridge.instance.openSystemSettings(page);
  } on PlatformException {
    if (context.mounted) OneUIToast.show(context, context.l10n.settingNotAvailable);
  }
}

/// Each language named in itself, so a new app_xx.arb shows up here on its own.
Map<String, String> languageLabels(AppLocalizations l10n) => {
  'system': l10n.settingsLanguageSystem,
  for (final locale in AppLocalizations.supportedLocales)
    locale.languageCode: lookupAppLocalizations(locale).languageName,
};

/// Settings › Language: the app's own language, or Android's per-app page for it.
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final _languageKey = GlobalKey();

  @override
  Widget build(BuildContext context) => CosSubpage(
    title: context.l10n.settingsLanguageHeader,
    children: [
      OneUIGroupCard(
        items: [
          choiceRow(
            context,
            title: context.l10n.settingsAppLanguage,
            subtitle: context.l10n.settingsAppLanguageSubtitle,
            anchor: _languageKey,
            value: DialerPrefs.instance.language,
            labels: languageLabels(context.l10n),
            onPick: DialerPrefs.instance.setLanguage,
          ),
          OneUIGroupItem(
            title: context.l10n.settingsAndroidLanguage,
            subtitle: context.l10n.settingsAndroidLanguageSubtitle,
            onTap: () => openSystemSetting(context, 'language'),
          ),
          // Russian and Arabic keys print their own letters only unless asked for the Latin ones too.
          if (hasLocalKeyLetters(context.l10n.localeName))
            switchRow(
              context.l10n.keypadLatinLetters,
              DialerPrefs.instance.keypadLatin,
              DialerPrefs.instance.setKeypadLatin,
            ),
        ],
      ),
    ],
  );
}

/// Settings › Contacts: which contacts show, and where they're stored and synced.
class ContactsSettingsScreen extends StatelessWidget {
  const ContactsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => CosSubpage(
    title: context.l10n.navContacts,
    children: [
      OneUIGroupCard(
        items: [
          OneUIGroupItem(
            title: context.l10n.manageContacts,
            subtitle: context.l10n.manageContactsSubtitle,
            onTap: () =>
                Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ManageContactsScreen())),
          ),
          OneUIGroupItem(
            title: context.l10n.googleContactsSync,
            subtitle: context.l10n.googleContactsSyncSubtitle,
            onTap: () => openSystemSetting(context, 'googleContactsSync'),
          ),
        ],
      ),
    ],
  );
}

/// Settings › Android settings: shortcuts to the phone's own screens that calls depend on.
class AndroidSettingsScreen extends StatelessWidget {
  const AndroidSettingsScreen({super.key, required this.appCallLog});

  /// Android 17's switch for VoIP calls in Recents; earlier phones don't have it.
  final bool appCallLog;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CosSubpage(
      title: l10n.androidSettings,
      children: [
        OneUIGroupCard(
          items: [
            OneUIGroupItem(title: l10n.notifications, onTap: () => openSystemSetting(context, 'notifications')),
            OneUIGroupItem(title: l10n.defaultApps, onTap: () => openSystemSetting(context, 'defaultApps')),
            OneUIGroupItem(
              title: l10n.callerIdentification,
              subtitle: l10n.callerIdSpamApp,
              onTap: () => openSystemSetting(context, 'defaultApps'),
            ),
            OneUIGroupItem(
              title: l10n.carrierSettings,
              subtitle: l10n.carrierSettingsSubtitle,
              onTap: () => openSystemSetting(context, 'carrier'),
            ),
            if (appCallLog)
              OneUIGroupItem(
                title: l10n.callsFromOtherApps,
                subtitle: l10n.callsFromOtherAppsSubtitle,
                onTap: () => openSystemSetting(context, 'voipCallLog'),
              ),
          ],
        ),
      ],
    );
  }
}
