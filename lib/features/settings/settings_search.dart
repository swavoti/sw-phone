import 'package:flutter/material.dart';

import '../../app/app_info.dart';
import '../../core/prefs/dialer_prefs.dart';
import '../../core/telecom/telecom_bridge.dart';
import '../../l10n/l10n.dart';
import '../../theme/one_ui_theme.dart';
import '../../widgets/one_ui_group_card.dart';
import '../blocking/blocking_screen.dart';
import '../search/search_screen.dart';
import '../keypad/speed_dial_screen.dart';
import '../keypad/t9.dart';
import 'about_screen.dart';
import 'backup_screen.dart';
import 'call_recording_screen.dart';
import 'call_settings_pages.dart';
import 'dialing_settings_screen.dart';
import 'display_settings_screen.dart';
import 'glass_settings_screen.dart';
import 'help_feedback_screen.dart';
import 'quick_replies_screen.dart';
import 'settings_screen.dart';
import 'software_update_screen.dart';
import 'support_screen.dart';
import 'vip_calls_screen.dart';

/// One searchable setting: a page, or a row on one, and where it lives.
class SettingsEntry {
  const SettingsEntry(this.title, this.path, this.open, {this.subtitle});

  final String title, path;
  final String? subtitle;
  final void Function(BuildContext context) open;
}

/// Everything Settings › Search finds. Adding a setting means adding its line here, under the
/// page it lives on; a row that only shows under a condition is listed only while it shows.
List<SettingsEntry> settingsIndex(AppLocalizations l10n, {bool recorder = false, bool appCallLog = false}) {
  void Function(BuildContext) page(Widget w) =>
      (c) => Navigator.of(c).push(MaterialPageRoute<void>(builder: (_) => w));
  void Function(BuildContext) system(String name) =>
      (c) => openSystemSetting(c, name);
  final entries = <SettingsEntry>[];
  // A page under [section], with the rows on it.
  void add(String section, String title, void Function(BuildContext) open, {String? subtitle, List<String>? rows}) {
    entries.add(SettingsEntry(title, section, open, subtitle: subtitle));
    for (final row in rows ?? const <String>[]) {
      entries.add(SettingsEntry(row, '$section › $title', open));
    }
  }

  final calls = l10n.sectionCalls;
  add(
    calls,
    l10n.incomingCallReminders,
    page(const IncomingCallRemindersScreen()),
    subtitle: l10n.incomingCallsSubtitle,
    rows: [l10n.flashOnCall],
  );
  add(
    '$calls › ${l10n.incomingCallReminders}',
    l10n.announceCalls,
    page(const AnnounceCallsScreen()),
    subtitle: l10n.announceCallsSubtitle,
    rows: [l10n.whenToAnnounce, l10n.announceOnBluetooth, l10n.announceOnHeadphones],
  );
  add(
    calls,
    l10n.answerButtons,
    page(const AnswerButtonsScreen()),
    subtitle: l10n.answerButtonsSubtitle,
    rows: [
      l10n.callScreenEffects,
      l10n.callScreenAnimations,
      l10n.hideContactNumbers,
      l10n.callerPhoto,
      l10n.callBackground,
    ],
  );
  add(
    calls,
    l10n.answerEndCalls,
    page(const AnswerEndCallsScreen()),
    subtitle: l10n.answerEndCallsSubtitle,
    rows: [l10n.vibrateAnswerEnd, l10n.autoAnswer, l10n.speakerDefault],
  );
  entries.add(SettingsEntry(l10n.replyWithSms, '$calls › ${l10n.answerEndCalls}', page(const QuickRepliesScreen())));
  add(
    calls,
    l10n.vipCalls,
    page(const VipCallsScreen()),
    subtitle: l10n.vipCallsSubtitle,
    rows: [l10n.vipRing, l10n.vipFavourites, l10n.vipContacts],
  );
  if (recorder) add(calls, l10n.callRecording, page(const CallRecordingScreen()), subtitle: l10n.callRecordingSubtitle);

  final making = l10n.sectionMakingCalls;
  add(
    making,
    l10n.simCards,
    page(const SimSettingsScreen()),
    rows: [l10n.chooseSimForCalls, l10n.keypadAndContacts, l10n.swipeToCallSim, l10n.phoneDefaultSim],
  );
  add(
    making,
    l10n.quickCalling,
    page(const DialingSettingsScreen()),
    subtitle: l10n.quickCallingSubtitle,
    rows: [l10n.tapRecentCall, l10n.rowCallButton, l10n.swipeToCall],
  );
  add(
    making,
    l10n.keypadSettings,
    page(const KeypadSettingsScreen()),
    subtitle: l10n.keypadSettingsSubtitle,
    rows: [l10n.keypadSimButtons, l10n.simpleKeypad],
  );
  entries.add(SettingsEntry(l10n.speedDial, '$making › ${l10n.keypadSettings}', page(const SpeedDialScreen())));

  final blocking = l10n.sectionBlocking;
  add(
    blocking,
    l10n.blockAndFilter,
    page(const BlockingScreen()),
    subtitle: l10n.blockAndFilterSubtitle,
    rows: [l10n.blocklist, l10n.allowlist],
  );
  add(
    '$blocking › ${l10n.blockAndFilter}',
    l10n.blockCalls,
    page(const BlockCallsScreen()),
    rows: [l10n.blockUnknown, l10n.blockNonContacts],
  );

  final display = l10n.sectionDisplay;
  add(
    display,
    l10n.displayAndEffects,
    page(const DisplaySettingsScreen()),
    rows: [l10n.appearance, l10n.reduceVisualEffects, l10n.displaySize],
  );
  if (DialerPrefs.instance.visualEffects.value == 'full') {
    entries.add(
      SettingsEntry(l10n.glassSettings, '$display › ${l10n.displayAndEffects}', page(const GlassSettingsScreen())),
    );
  }
  add(
    display,
    l10n.settingsLanguageHeader,
    page(const LanguageScreen()),
    rows: [l10n.settingsAppLanguage, if (hasLocalKeyLetters(l10n.localeName)) l10n.keypadLatinLetters],
  );

  final sys = l10n.sectionSystem;
  add(
    sys,
    l10n.navContacts,
    page(const ContactsSettingsScreen()),
    subtitle: l10n.contactsSettingsSubtitle,
    rows: [l10n.manageContacts, l10n.googleContactsSync],
  );
  add(
    sys,
    l10n.backUpRestore,
    page(const BackupScreen()),
    subtitle: l10n.backUpRestoreSubtitle,
    rows: [l10n.backUpNow, l10n.autoBackup],
  );
  add(
    sys,
    l10n.androidSettings,
    page(AndroidSettingsScreen(appCallLog: appCallLog)),
    subtitle: l10n.androidSettingsSubtitle,
  );
  final android = '$sys › ${l10n.androidSettings}';
  add(android, l10n.notifications, system('notifications'));
  add(android, l10n.defaultApps, system('defaultApps'));
  add(android, l10n.callerIdentification, system('defaultApps'), subtitle: l10n.callerIdSpamApp);
  add(android, l10n.carrierSettings, system('carrier'), subtitle: l10n.carrierSettingsSubtitle);
  if (appCallLog) {
    add(android, l10n.callsFromOtherApps, system('voipCallLog'), subtitle: l10n.callsFromOtherAppsSubtitle);
  }

  final top = l10n.callSettings;
  add(top, l10n.softwareUpdate, SoftwareUpdateScreen.open);
  add(top, l10n.supportOneDialer, page(const SupportScreen()), rows: [l10n.leaveATip, l10n.rateOnPlay, l10n.shareApp]);
  add(top, l10n.helpFeedback, page(const HelpFeedbackScreen()));
  add(top, l10n.privacyPolicy, (_) => TelecomBridge.instance.openSystemSettings('url:${AppInfo.privacyPolicyUrl}'));
  add(top, l10n.aboutOneDialer, page(const AboutScreen()));
  return entries;
}

/// Settings' search results: every page and row whose title or subtitle has the query, as
/// title over where it lives.
SearchResults settingsSearchResults({bool recorder = false, bool appCallLog = false}) => (context, query) {
  final l10n = context.l10n;
  final q = query.toLowerCase();
  if (q.isEmpty) return const [];
  final hits = settingsIndex(
    l10n,
    recorder: recorder,
    appCallLog: appCallLog,
  ).where((e) => e.title.toLowerCase().contains(q) || (e.subtitle?.toLowerCase().contains(q) ?? false)).toList();
  return [
    SliverToBoxAdapter(
      child: hits.isEmpty
          ? Padding(
              padding: const EdgeInsets.only(top: 48),
              child: Text(
                l10n.noResultsFound,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: context.palette.textSecondary),
              ),
            )
          : OneUIGroupCard(
              items: [
                for (final e in hits) OneUIGroupItem(title: e.title, subtitle: e.path, onTap: () => e.open(context)),
              ],
            ),
    ),
  ];
};

/// Settings › Search on its own page; Settings opens it with [openSearch], out of its search button.
class SettingsSearchScreen extends StatelessWidget {
  const SettingsSearchScreen({super.key, this.recorder = false, this.appCallLog = false});

  final bool recorder, appCallLog;

  @override
  Widget build(BuildContext context) => SearchScreen(
    hint: context.l10n.searchSettings,
    results: settingsSearchResults(recorder: recorder, appCallLog: appCallLog),
  );
}
