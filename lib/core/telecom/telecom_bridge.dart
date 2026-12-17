import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../features/recents/call_log.dart' show numberHome;
import 'call_info.dart';

/// Dart side of `CallBridge.kt`. Keep channel and method names in sync.
class TelecomBridge {
  TelecomBridge._() {
    _methods.setMethodCallHandler(_onNativeCall);
  }

  static final TelecomBridge instance = TelecomBridge._();

  static const _methods = MethodChannel('co.za.swavoti.phone/telecom');
  static const _events = EventChannel('co.za.swavoti.phone/call_state');

  /// Big reads, answered off Android's main thread (see `CallBridge.readData`).
  static const _data = MethodChannel('co.za.swavoti.phone/data');

  /// The call log's own queue, so Recents never waits behind the contacts read.
  static const _callLog = MethodChannel('co.za.swavoti.phone/call_log');

  /// Fires when the app is opened from a `tel:` link while already running.
  void Function(String number)? onDialIntent;

  /// Fires when the missed-call notification is tapped while the app is running.
  VoidCallback? onOpenRecents;

  /// The Contacts icon or another app's contact intent: `kind` is tab, view, edit or insert,
  /// with `id` (view, edit) or `phone` and `name` (insert).
  void Function(Map<Object?, Object?> action)? onContactAction;

  /// Fires on every change to the system call log.
  VoidCallback? onCallLogChanged;

  late final Stream<CallSnapshot> callState = _events.receiveBroadcastStream().map(
    (e) => CallSnapshot.fromMap(e as Map<Object?, Object?>),
  );

  Future<dynamic> _onNativeCall(MethodCall call) async {
    switch (call.method) {
      case 'onDialIntent':
        onDialIntent?.call(call.arguments as String);
      case 'onOpenRecents':
        onOpenRecents?.call();
      case 'onContactAction':
        onContactAction?.call(call.arguments as Map<Object?, Object?>);
      case 'onCallLogChanged':
        onCallLogChanged?.call();
    }
  }

  // Setup
  Future<bool> isDefaultDialer() async => await _methods.invokeMethod<bool>('isDefaultDialer') ?? false;

  /// Android 12+ Material You dynamic accent seed color (ARGB int), or null on older devices.
  Future<int?> getDynamicSeedColor() async {
    try {
      return await _methods.invokeMethod<int>('getDynamicSeedColor');
    } on Object {
      return null;
    }
  }

  Future<bool> requestDefaultDialer() async => await _methods.invokeMethod<bool>('requestDefaultDialer') ?? false;

  /// Brings the ongoing call's screen back (the "return to call" banner).
  Future<void> showInCallScreen() => _methods.invokeMethod('showInCallScreen');

  /// The `tel:` number the app was launched with, if any (returned once).
  Future<String?> consumeDialNumber() => _methods.invokeMethod<String>('consumeDialNumber');

  /// Whether the app was opened from the missed-call notification (returned once).
  Future<bool> consumeOpenRecents() async => await _methods.invokeMethod<bool>('consumeOpenRecents') ?? false;

  Future<Map<Object?, Object?>?> consumeContactAction() =>
      _methods.invokeMapMethod<Object?, Object?>('consumeContactAction');

  /// Android's photo picker; returns the picked photo as JPEG bytes ([max] px on the long side), or null.
  Future<Uint8List?> pickPhoto({int max = 720}) => _methods.invokeMethod<Uint8List>('pickPhoto', {'max': max});

  /// The camera's quick capture (a small photo); null when cancelled.
  Future<Uint8List?> takePhoto() => _methods.invokeMethod<Uint8List>('takePhoto');

  // Contact extras (ContactExtras.kt)
  /// WhatsApp / WhatsApp Business / Telegram chat rows for a contact: label, dataId, mimeType, icon (PNG bytes).
  Future<List<Map<Object?, Object?>>> getMessagingApps(String contactId) async =>
      await _methods.invokeListMethod<Map<Object?, Object?>>('getMessagingApps', {'contactId': contactId}) ?? const [];

  /// The contact's video-call rows, one per app (WhatsApp, Telegram, Meet...): label, dataId, mimeType.
  Future<List<Map<Object?, Object?>>> getVideoApps(String contactId) async =>
      await _methods.invokeListMethod<Map<Object?, Object?>>('getVideoApps', {'contactId': contactId}) ?? const [];

  /// The installed chat apps (WhatsApp, WhatsApp Business, Telegram) that can open a chat with a typed
  /// [number]: label, pkg, icon (PNG bytes). Empty when the number can't be placed internationally.
  Future<List<Map<Object?, Object?>>> getChatAppsForNumber(String number) async =>
      await _methods.invokeListMethod<Map<Object?, Object?>>('getChatAppsForNumber', {'number': number}) ?? const [];

  /// Opens app [pkg]'s chat with [number] by its own link. False when nothing opened.
  Future<bool> openChatByNumber(String number, String pkg) async =>
      await _methods.invokeMethod<bool>('openChatByNumber', {'number': number, 'pkg': pkg}) ?? false;

  /// Opens [contactId]'s [mimeType] app row (read again natively; [dataId] is the page's copy, null
  /// for a WhatsApp chat by number). False when nothing opened.
  Future<bool> openContactData({String? contactId, int? dataId, required String mimeType}) async =>
      await _methods.invokeMethod<bool>('openContactData', {
        'contactId': contactId,
        'dataId': dataId,
        'mimeType': mimeType,
      }) ??
      false;

  /// The accounts' copies linked into a contact: id, name, accountType, accountName.
  Future<List<Map<Object?, Object?>>> getRawContacts(String contactId) async =>
      await _methods.invokeListMethod<Map<Object?, Object?>>('getRawContacts', {'contactId': contactId}) ?? const [];

  /// Where a new contact can be saved: {type, name}; null type and name is the phone itself.
  Future<List<Map<Object?, Object?>>> getContactAccounts() async =>
      await _methods.invokeListMethod<Map<Object?, Object?>>('getContactAccounts') ?? const [];

  /// An empty contact on the phone itself (no account), to fill in with update; its id.
  Future<String> createLocalContact() async => (await _methods.invokeMethod<String>('createLocalContact'))!;

  /// Joins the contacts into one (Android's "link"), for Merge duplicates.
  /// Joins [contactIds] into one contact named after [nameContactId], deleting the phone rows
  /// whose number matches one of [removeNumbers] (Manage contacts › Merge duplicates).
  Future<void> mergeContacts(List<String> contactIds, {String? nameContactId, List<String> removeNumbers = const []}) =>
      _methods.invokeMethod('mergeContacts', {
        'contactIds': contactIds,
        'nameContactId': nameContactId,
        'removeNumbers': removeNumbers,
      });

  /// A .vcf file's text from the files app; null when cancelled.
  Future<String?> pickVcf() => _methods.invokeMethod<String>('pickVcf');

  /// App lock and the private vault need a screen lock (PIN, pattern or password) on the phone.
  Future<bool> appLockAvailable() async => await _methods.invokeMethod<bool>('appLockAvailable') ?? false;

  /// The phone's fingerprint, face or screen-lock prompt under [title]; true when unlocked.
  Future<bool> authenticate(String title) async =>
      await _methods.invokeMethod<bool>('authenticate', {'title': title}) ?? false;

  /// Hides the app from the recents thumbnail (and, before Android 13, from screenshots).
  Future<void> setSecure(bool on) => _methods.invokeMethod('setSecure', {'on': on});

  /// True while one of our own pickers or the unlock prompt covers the app.
  Future<bool> expectingReturn() async => await _methods.invokeMethod<bool>('expectingReturn') ?? false;

  /// The private vault (`Vault.kt`): `contacts` (id, name, numbers, vcard) and `calls` (number,
  /// date, duration, type as the call log's TYPE), newest first.
  Future<Map<Object?, Object?>> vaultRead() async =>
      await _methods.invokeMapMethod<Object?, Object?>('vaultRead') ?? const {};

  /// Adds a contact to the vault (its calls in the call log move with it); returns its id.
  Future<String> vaultAdd(String name, List<String> numbers, String vcard) async =>
      (await _methods.invokeMethod<String>('vaultAdd', {'name': name, 'numbers': numbers, 'vcard': vcard}))!;

  /// Takes a contact out of the vault; its calls go back to the call log when [restoreCalls].
  Future<void> vaultRemove(String id, {required bool restoreCalls}) =>
      _methods.invokeMethod('vaultRemove', {'id': id, 'restoreCalls': restoreCalls});

  /// Back up now: writes the one backup file in the backup folder, over the last one (picking the
  /// folder first if there is none). True when saved, false when the folder can't be written,
  /// null when the folder pick was cancelled.
  Future<bool?> exportSettings() => _methods.invokeMethod<bool>('exportSettings');

  /// Back up & restore's state: `interval` (hours, 0 off), `path` (the backup file's full path,
  /// null before a folder is picked), `last` (millis, 0 never) and `failed` (the last backup).
  Future<Map<String, Object?>> getBackupStatus() async =>
      await _methods.invokeMapMethod<String, Object?>('getBackupStatus') ?? const {};

  /// Picks the backup folder (the picker opens on Documents); the new status, or null when cancelled.
  Future<Map<String, Object?>?> chooseBackupFolder() => _methods.invokeMapMethod<String, Object?>('chooseBackupFolder');

  /// Auto backup every [hours] (0 off); the new status.
  Future<Map<String, Object?>> setAutoBackup(int hours) async =>
      await _methods.invokeMapMethod<String, Object?>('setAutoBackup', {'hours': hours}) ?? const {};

  /// Restore: reads a backup file the user picks (opening on Documents) and restarts the app with
  /// it; false when the file isn't one, null when cancelled. Throws `IN_CALL` during a call.
  Future<bool?> importSettings() => _methods.invokeMethod<bool>('importSettings');

  Future<void> unlinkRawContacts(String contactId, List<int> rawIds) =>
      _methods.invokeMethod('unlinkRawContacts', {'contactId': contactId, 'rawIds': rawIds});

  /// The contact's custom ringtone URI, or null for the default.
  Future<String?> getRingtone(String contactId) =>
      _methods.invokeMethod<String>('getRingtone', {'contactId': contactId});

  /// The contact's custom ringtone's name, or null when it follows the system.
  /// Makes [number] the contact's default (Android's contact-wide default), or clears it when null.
  Future<bool> setDefaultNumber(String contactId, String? number) async =>
      await _methods.invokeMethod<bool>('setDefaultNumber', {'contactId': contactId, 'number': number}) ?? false;

  Future<String?> getRingtoneTitle(String contactId) =>
      _methods.invokeMethod<String>('getRingtoneTitle', {'contactId': contactId});

  /// Each number grouped for display, and its country ("Pakistan"); nulls when it doesn't parse.
  Future<List<({String? formatted, String? location})>> describeNumbers(List<String> numbers) async {
    final raw = await _methods.invokeListMethod<Map<Object?, Object?>>('describeNumbers', {'numbers': numbers});
    return [
      for (final m in raw ?? const []) (formatted: m['formatted'] as String?, location: m['location'] as String?),
    ];
  }

  /// Loads [numberHome], the SIM country [numberKey] matches numbers in.
  Future<void> loadNumberHome() async {
    try {
      final home = await _methods.invokeMapMethod<String, String>('numberHome');
      if (home case {'code': final code, 'trunk': final trunk}) numberHome = (code: code, trunk: trunk);
    } on PlatformException catch (e) {
      debugPrint('numberHome: $e');
    }
  }

  /// The keypad's number grouped as it's typed ("0333 333"); digits and a leading + only.
  Future<String> formatAsYouType(String number) async =>
      await _methods.invokeMethod<String>('formatAsYouType', {'number': number}) ?? number;

  /// The clipboard's text the first time this copy is seen, else null (`CallBridge.newClipboardText`).
  Future<String?> newClipboardText() => _methods.invokeMethod<String>('newClipboardText');

  Future<void> setRingtone(String contactId, String? uri) =>
      _methods.invokeMethod('setRingtone', {'contactId': contactId, 'uri': uri});

  /// Android's ringtone picker. Returns the picked URI, "" for Default, or null if cancelled.
  Future<String?> pickRingtone(String? current) => _methods.invokeMethod<String>('pickRingtone', {'current': current});

  // Settings
  Future<List<String>> getQuickReplies() async =>
      await _methods.invokeListMethod<String>('getQuickReplies') ?? const [];

  Future<void> setQuickReplies(List<String> replies) => _methods.invokeMethod('setQuickReplies', {'replies': replies});

  /// What incoming calls need (default dialer, notifications, full-screen, screening) plus the app version.
  Future<Map<Object?, Object?>> getCallHealth() async =>
      await _methods.invokeMapMethod<Object?, Object?>('getCallHealth') ?? const {};

  /// The font picked in ColorOS / realme UI's Display settings ("OPPO Sans", "OPPO Serif"), or null.
  Future<String?> systemFontName() => _methods.invokeMethod<String>('systemFontName');

  /// The visual effects level this phone starts on (`DeviceTier.kt`): `tier` (`off`, `reduced` or
  /// `full`), `source` (`soc`, `platform`, `gpu` or `ram`) and the raw `soc`, `platform`,
  /// `hardware` and `gpu` strings it was read from.
  Future<Map<String, Object?>> effectsDefault() async =>
      (await _methods.invokeMapMethod<String, Object?>('effectsDefault')) ?? const {};

  /// Shows or hides the app icon on later launch splashes ([show] null only asks). Whether the
  /// phone can (Android 13+).
  Future<bool> setSplashIcon([bool? show]) async =>
      await _methods.invokeMethod<bool>('setSplashIcon', {'show': show}) ?? false;

  /// `notifications`, `fullScreen`, `defaultApps`, `contactsStorage`, `googleContactsSync`, `app`,
  /// or `url:https://…`. Throws `NO_ACTIVITY` when the phone has no such screen.
  Future<void> openSystemSettings(String page) => _methods.invokeMethod('openSystemSettings', {'page': page});

  // Blocking rules (read by DialerScreeningService.kt)
  /// Only the call-screening role holder may screen calls, so the rules need this role.
  Future<bool> hasScreeningRole() async => await _methods.invokeMethod<bool>('hasScreeningRole') ?? false;

  /// Shows Android's prompt; true if the role is held afterwards.
  Future<bool> requestScreeningRole() async => await _methods.invokeMethod<bool>('requestScreeningRole') ?? false;

  Future<Map<Object?, Object?>> getBlocking() async =>
      await _methods.invokeMapMethod<Object?, Object?>('getBlocking') ?? const {};

  Future<void> setBlocking({
    required bool blockHidden,
    required bool blockNonContacts,
    required List<String> prefixes,
    required List<String> allowed,
  }) => _methods.invokeMethod('setBlocking', {
    'blockHidden': blockHidden,
    'blockNonContacts': blockNonContacts,
    'prefixes': prefixes,
    'allowed': allowed,
  });

  /// Settings › Incoming call reminders and Answer/End calls (`CallPrefs.kt`, read by the call service):
  /// `incomingStyle`, `answerInBanner`, `vibrateAnswerEnd`, `speakerDefault`, `autoAnswer`, `autoAnswerDelay`.
  /// Settings › Language: `system` or a language tag (`AppLanguage.kt`).
  /// SHA-256 (lowercase hex) of every certificate in this copy's signing history (`official_build.dart`).
  Future<List<String>?> signingCertHashes() => _methods.invokeListMethod<String>('signingCertHashes');

  /// The installer of record (`com.android.vending` for Google Play), who updates this copy.
  Future<String?> installerPackage() => _methods.invokeMethod<String>('installerPackage');

  Future<String> getAppLanguage() async => await _methods.invokeMethod<String>('getAppLanguage') ?? 'system';

  Future<void> setAppLanguage(String tag) => _methods.invokeMethod('setAppLanguage', {'tag': tag});

  Future<Map<Object?, Object?>> getCallSettings() async =>
      await _methods.invokeMapMethod<Object?, Object?>('getCallSettings') ?? const {};

  Future<void> setCallSetting(String key, Object value) =>
      _methods.invokeMethod('setCallSetting', {'key': key, 'value': value});

  // Call recording, through the sideloaded companion (RecorderCompanion.kt)
  /// Null when One Recorder isn't installed.
  Future<RecorderInfo?> getRecorder() async {
    final map = await _methods.invokeMapMethod<Object?, Object?>('getRecorder');
    return map == null ? null : RecorderInfo.fromMap(map);
  }

  /// Starts or stops recording the active call; false when nothing could be done.
  Future<bool> toggleRecording() async => await _methods.invokeMethod<bool>('toggleRecording') ?? false;

  Future<List<CallRecording>> listRecordings() async =>
      (await _methods.invokeListMethod<Object?>('listRecordings') ?? const [])
          .map((r) => CallRecording.fromMap(r! as Map<Object?, Object?>))
          .toList();

  Future<void> deleteRecording(String name) => _methods.invokeMethod('deleteRecording', {'name': name});

  Future<void> deleteAllRecordings() => _methods.invokeMethod('deleteAllRecordings');

  Future<void> openRecording(String name) => _methods.invokeMethod('openRecording', {'name': name});

  /// Shares one or more recordings in one go.
  Future<void> shareRecordings(List<String> names) => _methods.invokeMethod('shareRecording', {'names': names});

  Future<void> starRecording(String name, bool starred) =>
      _methods.invokeMethod('starRecording', {'name': name, 'starred': starred});

  Future<void> renameRecording(String name, String title) =>
      _methods.invokeMethod('renameRecording', {'name': name, 'title': title});

  /// Save to phone: a copy in the shared Recordings/One Dialer folder named [displayName] and the time.
  Future<bool> exportRecording(String name, String displayName) async =>
      await _methods.invokeMethod<bool>('exportRecording', {'name': name, 'displayName': displayName}) ?? false;

  /// The recorder's own settings: `retentionDays`.
  Future<Map<Object?, Object?>> getRecorderSettings() async =>
      await _methods.invokeMapMethod<Object?, Object?>('getRecorderSettings') ?? const {};

  Future<void> setRecorderSetting(String key, Object value) =>
      _methods.invokeMethod('setRecorderSetting', {'key': key, 'value': value});

  Future<void> openRecorderSetup() => _methods.invokeMethod('openRecorderSetup');

  // Call log
  /// Newest first, up to 500 calls. Throws [PlatformException] `NO_PERMISSION` without call-log access.
  Future<List<Map<Object?, Object?>>> getCallLog() async =>
      await _callLog.invokeListMethod<Map<Object?, Object?>>('getCallLog') ?? const [];

  /// Every contact, sorted by name: `[id, displayName, first, middle, last, starred,
  /// [[number, label, customLabel, isPrimary]], ["type|name"], photoId, lastUpdated]` (`ContactsSource.kt`).
  Future<List<List<Object?>>> getContacts() async =>
      await _data.invokeListMethod<List<Object?>>('getContacts') ?? const [];

  /// The saved contacts Android matches to [number] (as Telecom names a caller), as [getContacts] rows.
  Future<List<List<Object?>>> lookupContacts(String number) async =>
      await _data.invokeListMethod<List<Object?>>('lookupContacts', {'number': number}) ?? const [];

  /// Contacts' thumbnails by photo row (`PHOTO_ID`), read at once (`ContactsSource.photos`).
  Future<Map<int, Uint8List>> getPhotos(List<int> photoIds) async =>
      await _methods.invokeMapMethod<int, Uint8List>('getPhotos', {'ids': photoIds}) ?? const {};

  Future<void> deleteCalls(List<int> ids) => _methods.invokeMethod('deleteCalls', {'ids': ids});

  /// Marks missed calls seen and clears the missed-call notification.
  Future<void> markMissedRead() => _methods.invokeMethod('markMissedRead');

  // Calls
  /// Calls [number], on the SIM with [simId] if given (otherwise Android's default or its own picker);
  /// [voicemail] calls that SIM's voicemail instead of [number].
  Future<void> placeCall(String number, {String? simId, bool voicemail = false, bool video = false}) =>
      _methods.invokeMethod('placeCall', {
        'number': number,
        'simId': simId,
        if (voicemail) 'voicemail': true,
        if (video) 'video': true,
      });

  /// Calls back call-log row [id]; an app's row (WhatsApp...) is called back by that app.
  Future<void> callBack(int id) => _methods.invokeMethod('callBack', {'id': id});

  final _appIcons = <String, Future<Uint8List?>>{};

  /// [package]'s launcher icon as a PNG, fetched once per run.
  Future<Uint8List?> appIcon(String package) =>
      _appIcons[package] ??= _methods.invokeMethod<Uint8List>('getAppIcon', {'package': package});

  /// Opens the default SMS app on a conversation with [number], [body] typed in.
  Future<void> sendSms(String number, {String? body}) =>
      _methods.invokeMethod('sendSms', {'number': number, 'body': body});

  /// Call-capable SIMs in slot order; empty without READ_PHONE_STATE. Always asks Android (a
  /// few Telecom calls), and keeps the answer for [quickSims].
  Future<List<SimCard>> getSims() {
    final fresh = _methods
        .invokeListMethod<Map<Object?, Object?>>('getSims')
        .then((raw) => (raw ?? const []).map(SimCard.fromMap).toList());
    fresh.then<void>((sims) {
      _lastSims = sims;
      // Only a real change notifies: every resume reads them again.
      if (!listEquals([for (final s in sims) s.id], [for (final s in this.sims.value) s.id])) this.sims.value = sims;
    }, onError: (_) {});
    return fresh;
  }

  /// The SIMs [getSims] read last, for screens that must follow them (Recents' SIM badges): a
  /// first read that came back empty (SIMs still starting) is replaced on the next resume.
  final ValueNotifier<List<SimCard>> sims = ValueNotifier(const []);

  /// The last list [getSims] got; a failed read keeps it.
  static List<SimCard>? _lastSims;

  /// [getSims] without waiting for Android when it has answered before: the SIM menu opens on the
  /// tap. Refreshed behind it on every use and when the app comes back ([DialerApp]), so a change in
  /// Android's SIM settings reaches at most the one call made right after it.
  Future<List<SimCard>> quickSims() {
    final last = _lastSims;
    final fresh = getSims();
    if (last == null) return fresh;
    fresh.ignore();
    return Future.value(last);
  }

  /// Tests: each starts from no SIMs read.
  @visibleForTesting
  static void forgetSims() => _lastSims = null;

  /// Keypad feedback tone (respects the system "Dial pad tones" setting).
  Future<void> playTone(String digit) => _methods.invokeMethod('playTone', {'digit': digit});

  /// Hands a keypad code (`*#06#`, `*#*#4636#*#*`) to the system; false when nothing handled it.
  Future<bool> handleSpecialCode(String code) async =>
      await _methods.invokeMethod<bool>('handleSpecialCode', {'code': code}) ?? false;
  Future<void> stopTone() => _methods.invokeMethod('stopTone');

  /// [video] answers a carrier video call with our camera on; false answers it as a voice call.
  Future<void> answer(String id, {bool video = false}) => _call('answer', id, {'video': video});

  /// The call's carrier video textures `(remote, local)`, made on first ask; null without video.
  Future<(int, int)?> videoTextures(String id) async {
    final t = await _methods.invokeMapMethod<String, int>('videoTextures', {'id': id});
    return t == null ? null : (t['remote']!, t['local']!);
  }

  /// Switches the call's carrier video: `bidirectional`, `rx` (our camera off) or `audio`.
  Future<void> videoRequest(String id, String state) => _call('videoRequest', id, {'state': state});

  /// Accepts or declines the other side's ask to switch to video.
  Future<void> videoRespond(String id, {required bool accept}) => _call('videoRespond', id, {'accept': accept});

  Future<void> flipCamera(String id) => _call('flipCamera', id);
  Future<void> reject(String id) => _call('reject', id);

  /// Opens the keypad to place another call; Telecom holds the current one.
  Future<void> openDialer() => _methods.invokeMethod('openDialer');

  /// Whether Google Meet can take a video call to a number.
  Future<bool> canMeetCall() async => await _methods.invokeMethod<bool>('canMeetCall') ?? false;

  /// Opens a Google Meet video call to [number]; false if Meet couldn't start.
  Future<bool> meetCall(String number) async =>
      await _methods.invokeMethod<bool>('meetCall', {'number': number}) ?? false;
  Future<void> hangUp(String id) => _call('hangUp', id);
  Future<void> hold(String id) => _call('hold', id);
  Future<void> unhold(String id) => _call('unhold', id);
  Future<void> merge(String id) => _call('merge', id);
  Future<void> swap(String id) => _call('swap', id);

  /// Answers Telecom's "which SIM?" for a call waiting in [CallState.selectPhoneAccount].
  Future<void> selectSim(String id, String simId) => _call('selectSim', id, {'simId': simId});

  Future<void> playDtmf(String id, String digit) => _call('playDtmf', id, {'digit': digit});
  Future<void> stopDtmf(String id) => _call('stopDtmf', id);

  // Audio
  Future<void> setMuted(bool muted) => _methods.invokeMethod('setMuted', {'muted': muted});

  Future<void> setAudioRoute(AudioRoute route) => _methods.invokeMethod('setAudioRoute', {'route': route.name});

  /// Moves the call to one Bluetooth device ([AudioInfo.bluetoothDevices]' id).
  Future<void> setBluetoothDevice(String id) => _methods.invokeMethod('setBluetoothDevice', {'id': id});

  /// Acts on one call. NO_CALL means it ended between the tap and the action (the caller hung
  /// up as you pressed a button): there is nothing left to do, so it isn't an error.
  Future<void> _call(String method, String id, [Map<String, Object?> extra = const {}]) async {
    try {
      await _methods.invokeMethod(method, {'id': id, ...extra});
    } on PlatformException catch (e) {
      if (e.code != 'NO_CALL') rethrow;
    }
  }
}
