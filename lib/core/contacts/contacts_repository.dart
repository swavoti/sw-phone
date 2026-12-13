import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/keypad/t9.dart';
import '../../features/recents/call_log.dart';
import '../../features/recents/call_log_repository.dart';
import '../prefs/dialer_prefs.dart';
import '../telecom/telecom_bridge.dart';
import '../crash_reporting.dart';
import '../diagnostics/lag_diagnostics.dart';

/// A device contact. Usable directly as a T9 entry; only [ContactsRepository.allContacts]
/// holds contacts without numbers.
class DialerContact extends T9Entry {
  const DialerContact({
    required String super.id,
    required super.name,
    required super.numbers,
    required this.labels,
    this.isFavorite = false,
    this.primaryIndex = -1,
    this._sortKey,
    this.accounts = const [],
    this.photoId,
    this.photoKey,
  });

  /// "Mobile", "Home", ... for each of [numbers], same order.
  final List<String> labels;

  final bool isFavorite;

  /// Index in [numbers] of Android's default number for this contact, or -1 if none is set.
  final int primaryIndex;

  final String? _sortKey;

  /// What the A–Z list sorts and buckets by (Manage contacts › Sort by), lowercased.
  String get sortKey => _sortKey ?? name.toLowerCase();

  /// The accounts holding a copy, as `type|name`; empty for a contact only on the phone.
  final List<String> accounts;

  /// The contact's photo row (`PHOTO_ID`): null without a photo, or when [photoKey] is null.
  final int? photoId;

  /// Changes whenever the photo may have (`photoId@last edit`); '' without a photo, null when not
  /// known (a copy saved before photos were tracked).
  final String? photoKey;

  /// The number to call without asking: the default, or the only number. Null means ask.
  String? get callNumber => primaryIndex >= 0 ? numbers[primaryIndex] : (numbers.length == 1 ? numbers.single : null);

  @override
  String get id => super.id!;
}

/// Device contacts, kept fresh while the app runs.
class ContactsRepository {
  ContactsRepository._();

  static final ContactsRepository instance = ContactsRepository._();

  /// Sorted by name. Notifies only when a listed contact changed (Android fires database
  /// changes after every call, and each one rebuilt Recents, Contacts and the keypad results).
  final ValueNotifier<List<DialerContact>> contacts = ValueNotifier(const []);

  /// [contacts] plus those without a number, for Manage contacts' "Only display contacts
  /// with numbers" turned off and for Merge duplicates.
  final ValueNotifier<List<DialerContact>> allContacts = ValueNotifier(const []);

  /// Bumps on every reload of the contacts database, for screens that show fields [contacts]
  /// doesn't hold (emails, addresses, notes).
  final ValueNotifier<int> revision = ValueNotifier(0);
  StreamSubscription<void>? _changes;
  Map<String, DialerContact> _byNumber = const {};

  /// False until READ_CONTACTS is granted.
  final ValueNotifier<bool> hasAccess = ValueNotifier(true);

  /// The saved contact for [number], matched by [numberKey].
  DialerContact? contactFor(String number) {
    final key = numberKey(number);
    return key.isEmpty ? null : _byNumber[key] ?? _aliases[key];
  }

  /// The saved contact name for [number].
  String? nameFor(String number) => contactFor(number)?.name;

  /// Loads contacts if READ_CONTACTS is granted (the dialer role grants it), then
  /// reloads on every change to the contacts database. Photos load per contact through
  /// [thumbnail]: reading them all here froze the call screen for seconds on each reload.
  Future<void> start() async {
    if (_changes != null) return; // already loaded and following changes
    hasAccess.value = await FlutterContacts.permissions.has(PermissionType.read);
    if (!hasAccess.value) {
      _saveCache(null).ignore(); // no access, so keep no copy either
      return;
    }
    // Android fires bursts of changes (e.g. after every call); reload once they settle.
    _changes = FlutterContacts.onDatabaseChange.listen((_) => reload());
    // Names and order follow Manage contacts.
    Listenable.merge([DialerPrefs.instance.sortBy, DialerPrefs.instance.nameOrder]).addListener(reload);
    final read = _load(); // asked first: the copy must never hold up the real read
    await showSaved();
    await read;
  }

  /// Where the last read is kept, so a cold start matches Recents' rows to contacts (names, photos)
  /// at once instead of after the full read (seconds with many contacts). In the cache folder:
  /// never backed up, and dropped with contacts access.
  @visibleForTesting
  static Future<File> Function() cacheFile = () async =>
      File('${(await getApplicationCacheDirectory()).path}/contacts.json');

  /// Shows the last read's contacts until the real read answers.
  @visibleForTesting
  Future<void> showSaved() async {
    try {
      final file = await cacheFile();
      final prefs = DialerPrefs.instance;
      final order = prefs.nameOrder.value, sortBy = prefs.sortBy.value;
      // Read and sorted on another isolate: thousands of contacts held up the first frames.
      final entries = await Isolate.run(
        () => _sorted((jsonDecode(file.readAsStringSync()) as List).cast<List<Object?>>(), order, sortBy),
      );
      if (_answered) return; // the real read already answered
      _showEntries(entries);
    } catch (_) {
      // No copy yet, or unreadable: wait for the real read.
    }
  }

  Future<void> _saveCache(List<List<Object?>>? rows) async {
    try {
      final file = await cacheFile();
      rows == null ? await file.delete() : await file.writeAsString(jsonEncode(rows));
    } catch (_) {
      // Best effort: the next changed read writes it again.
    }
  }

  /// Reloads once a burst of changes settles.
  void reload() {
    _reload?.cancel();
    _reload = Timer(const Duration(milliseconds: 400), _load);
  }

  Timer? _reload;

  final _lookups = <String, Future<void>>{};

  /// [lookUp]'s callers by their own [numberKey], for contacts whose saved number has another key.
  final _aliases = <String, DialerContact>{};
  int _lookupRound = 0;

  /// The call screen's engine: adds only the contacts Android matches to [number], as Telecom
  /// names a caller, instead of reading every contact ([start]), which took up to seconds on big
  /// lists while the phone rang. Each number is asked once until [forgetCallers]. A contact found
  /// here is [contactFor] [number] even when [numberKey] alone would miss it (9-digit countries).
  Future<void> lookUp(String number) {
    final key = numberKey(number);
    if (key.isEmpty) return Future.value();
    return _lookups[key] ??= () async {
      final round = _lookupRound;
      try {
        final prefs = DialerPrefs.instance;
        final rows = await TelecomBridge.instance.lookupContacts(number);
        final found = _sorted(rows, prefs.nameOrder.value, prefs.sortBy.value);
        if (found.isEmpty || round != _lookupRound) return; // nobody, or the calls already ended
        final ids = {for (final c in contacts.value) c.id};
        final entries = [...contacts.value, ...found.where((c) => ids.add(c.id))]
          ..sort((a, b) => a.sortKey.compareTo(b.sortKey));
        _aliases[key] = found.first;
        _publish(entries);
      } on Object {
        // No contacts access or a provider error: the call shows the number (and Telecom's name).
      }
    }();
  }

  /// The calls ended: the next call looks its callers up again, so an edited contact turns up.
  void forgetCallers() {
    _lookupRound++;
    _lookups.clear();
    _aliases.clear();
    _publish(const []);
  }

  final _thumbnails = <String, Uint8List?>{};
  final _thumbnailLoads = <String, Future<Uint8List?>>{};

  /// A contact's thumbnail if it has already been loaded, for a first frame without a flash.
  Uint8List? cachedThumbnail(String id) => _thumbnails[id];

  /// A contact's 96 px thumbnail, loaded on first use and cached until the contact's
  /// [DialerContact.photoKey] changes (the old one shows meanwhile), so a changed photo turns up.
  Future<Uint8List?> thumbnail(String id) => _thumbnailLoads[id] ??= () async {
    final contact = _shown[id];
    if (contact?.photoKey == '') return _thumbnails[id] = null; // no photo: nothing to ask for
    try {
      final photoId = contact?.photoId;
      final photo = photoId != null
          ? await _batchedPhoto(photoId)
          // The call screen's engine, and a saved copy from before photos were tracked.
          : (await FlutterContacts.get(id, properties: {ContactProperty.photoThumbnail}))?.photo?.thumbnail;
      return _thumbnails[id] = samePhoto(_thumbnails[id], photo);
    } on Object {
      return _thumbnails[id];
    }
  }();

  /// The contacts last shown, by id, for their photos.
  Map<String, DialerContact> _shown = const {};

  final _photoBatch = <int, Completer<Uint8List?>>{};

  /// [photoId]'s thumbnail, read together with every other one asked for in the same frame: one
  /// request per row left Recents on initials for seconds after a call.
  Future<Uint8List?> _batchedPhoto(int photoId) {
    if (_photoBatch.isEmpty) Timer.run(_readPhotos);
    return (_photoBatch[photoId] ??= Completer()).future;
  }

  Future<void> _readPhotos() async {
    final batch = Map.of(_photoBatch);
    _photoBatch.clear();
    try {
      final photos = await TelecomBridge.instance.getPhotos(batch.keys.toList());
      batch.forEach((id, done) => done.complete(photos[id]));
    } catch (e) {
      batch.forEach((id, done) => done.completeError(e));
    }
  }

  /// Forgets the photos of contacts whose photo changed or who are gone. Android rewrites contacts
  /// after every call, and forgetting all of them made every avatar load again.
  void _forgetChangedPhotos(List<DialerContact> entries) {
    final now = {for (final e in entries) e.id: e};
    for (final id in {..._thumbnailLoads.keys, ..._fullPhotos.keys}) {
      final key = now[id]?.photoKey;
      if (key == null || key != _shown[id]?.photoKey) {
        _thumbnailLoads.remove(id);
        _fullPhotos.remove(id);
      }
    }
    _shown = now;
  }

  /// [fresh], or [old] when the bytes are the same: MemoryImage compares bytes by identity, so a
  /// new copy of an unchanged photo would decode it again in every visible row after a reload.
  @visibleForTesting
  static Uint8List? samePhoto(Uint8List? old, Uint8List? fresh) =>
      old != null && fresh != null && listEquals(old, fresh) ? old : fresh;

  final _fullPhotos = <String, Future<Uint8List?>>{};

  /// The full-resolution photo for large avatars; the 96 px thumbnail turns soft when scaled
  /// up. Cached per contact until the contacts database changes.
  Future<Uint8List?> fullPhoto(String id) => _fullPhotos[id] ??= () async {
    try {
      return (await FlutterContacts.get(id, properties: {ContactProperty.photoFullRes}))?.photo?.fullSize;
    } on Object {
      return null; // The thumbnail stays.
    }
  }();

  /// The call screen's engine never reloads, so it forgets photos between calls instead: a changed
  /// photo turns up on the next call, and photos of everyone who ever rang don't pile up while the
  /// phone app's process lives (days).
  void forgetPhotos() {
    _fullPhotos.clear();
    _thumbnailLoads.clear();
  }

  int _loads = 0;

  /// A real read has answered, so the saved copy is out of date.
  bool _answered = false;

  Future<void> _load() async {
    final diagnosticTimer = Stopwatch()..start();
    LagDiagnostics.instance.action(DiagnosticAction.contactsLoad);
    final load = ++_loads;
    try {
      // After the call log's read: both go to the same provider, and side by side each took seconds.
      await CallLogRepository.instance.settled;
      final rows = await TelecomBridge.instance.getContacts();
      // A newer load started while this one read: its result is the one to show, whichever lands last.
      if (load != _loads) return;
      _answered = true;
      // Saved only when the list changed: Android rewrites contacts after every call.
      if (_show(rows)) _saveCache(rows).ignore();
      revision.value++;
    } on PlatformException catch (e, stack) {
      // Samsung's contacts provider on Android 15 can refuse the read (LOG_COMPAT_CHANGE) on
      // every change: keep the lists from the last read that worked instead of failing each time.
      reportOnce('contacts_load_${e.code}', e, stack);
    } finally {
      LagDiagnostics.instance.action(DiagnosticAction.contactsLoad, elapsed: diagnosticTimer.elapsed);
    }
  }

  /// Publishes `ContactsSource.kt`'s [rows]; whether any contact changed.
  bool _show(List<List<Object?>> rows) {
    final prefs = DialerPrefs.instance;
    return _showEntries(_sorted(rows, prefs.nameOrder.value, prefs.sortBy.value));
  }

  /// [rows] as contacts sorted for the list, copies collapsed; runs on any isolate.
  static List<DialerContact> _sorted(List<List<Object?>> rows, String order, String sortBy) {
    final entries = collapseCopies(entriesFrom(rows, order: order, sortBy: sortBy));
    entries.sort((a, b) => a.sortKey.compareTo(b.sortKey));
    return entries;
  }

  /// Publishes sorted [entries]; whether any contact changed.
  bool _showEntries(List<DialerContact> entries) {
    _forgetChangedPhotos(entries);
    final numbered = [
      for (final e in entries)
        if (e.numbers.isNotEmpty) e,
    ];
    final changed = !sameContacts(entries, allContacts.value);
    if (changed) allContacts.value = entries;
    if (!sameContacts(numbered, contacts.value)) _publish(numbered);
    return changed;
  }

  /// [DialerContact]s from `ContactsSource.kt`'s rows, unsorted.
  @visibleForTesting
  static List<DialerContact> entriesFrom(List<List<Object?>> rows, {required String order, required String sortBy}) {
    final entries = <DialerContact>[];
    for (final r in rows) {
      final phones = _uniquePhones([
        for (final p in (r[6] as List).cast<List<Object?>>())
          Phone(
            number: p[0] as String,
            label: Label(PhoneLabel.values.asNameMap()[p[1]] ?? PhoneLabel.custom, p[2] as String?),
            isPrimary: p[3] == true,
          ),
      ]);
      // Rows saved before photos were tracked have no photo columns.
      final photoKnown = r.length > 9;
      final photoId = photoKnown ? r[8] as int? : null;
      final display = (r[1] as String?)?.trim() ?? '';
      final fallback = display.isNotEmpty ? display : (phones.isEmpty ? '' : phones.first.number);
      if (fallback.isEmpty) continue;
      final (name, sortKey) = displayNames(
        first: r[2] as String?,
        middle: r[3] as String?,
        last: r[4] as String?,
        fallback: fallback,
        order: order,
        sortBy: sortBy,
      );
      entries.add(
        DialerContact(
          id: r[0] as String,
          name: name,
          sortKey: sortKey,
          numbers: [for (final p in phones) p.number],
          labels: [for (final p in phones) _label(p.label)],
          isFavorite: r[5] == true,
          primaryIndex: phones.indexWhere((p) => p.isPrimary ?? false),
          accounts: (r[7] as List).cast<String>(),
          photoId: photoId,
          photoKey: !photoKnown ? null : (photoId == null ? '' : '$photoId@${r[9]}'),
        ),
      );
    }
    return entries;
  }

  /// Shows copies Android didn't join (a SIM's or WhatsApp's copy of a Google contact: same
  /// name, a shared number) as one contact: the copy from the best account, with every number
  /// and account of the others. Nothing on the device changes; Merge duplicates joins for real.
  @visibleForTesting
  static List<DialerContact> collapseCopies(List<DialerContact> entries) {
    final out = <DialerContact>[];
    final owner = <String, int>{}; // name + number key → index in out
    for (final e in entries) {
      final name = e.name.toLowerCase().replaceAll(RegExp(r'\s+'), '');
      final keys = [
        for (final n in e.numbers)
          if (numberKey(n) case final k when k.isNotEmpty) '$name|$k',
      ];
      final i = keys.map((k) => owner[k]).nonNulls.firstOrNull;
      if (i == null) {
        for (final k in keys) {
          owner[k] = out.length;
        }
        out.add(e);
        continue;
      }
      final (keep, other) = _accountRank(e) > _accountRank(out[i]) ? (e, out[i]) : (out[i], e);
      final seen = {for (final n in keep.numbers) numberKey(n)};
      final extra = [
        for (final (j, n) in other.numbers.indexed)
          if (seen.add(numberKey(n))) j,
      ];
      out[i] = DialerContact(
        id: keep.id,
        name: keep.name,
        numbers: [...keep.numbers, for (final j in extra) other.numbers[j]],
        labels: [...keep.labels, for (final j in extra) other.labels[j]],
        isFavorite: keep.isFavorite || other.isFavorite,
        primaryIndex: keep.primaryIndex,
        sortKey: keep._sortKey,
        accounts: {...keep.accounts, ...other.accounts}.toList(),
        photoId: keep.photoId,
        photoKey: keep.photoKey,
      );
      for (final k in keys) {
        owner.putIfAbsent(k, () => i);
      }
    }
    return out;
  }

  /// Which copy speaks for the others: a synced account's (Google, Samsung) or the phone's
  /// over an app's (WhatsApp, Telegram, Meet), and an app's over a SIM's.
  static int _accountRank(DialerContact c) {
    final types = [for (final a in c.accounts) a.substring(0, a.indexOf('|')).toLowerCase()];
    if (types.isEmpty || types.any((t) => t.contains('google') && !t.contains('tachyon') || t.contains('samsung'))) {
      return 2;
    }
    return types.every((t) => t.contains('sim') || t.contains('sdn')) ? 0 : 1;
  }

  /// The name to show in [order] (`first` or `last` first) and the sort key by [sortBy],
  /// from Android's structured name. The display name stays when the structured one is
  /// empty or already in the order asked for.
  @visibleForTesting
  static (String, String) displayNames({
    String? first,
    String? middle,
    String? last,
    required String fallback,
    required String order,
    required String sortBy,
  }) {
    String join(List<String?> parts) => [
      for (final p in parts)
        if (p?.trim() case final t? when t.isNotEmpty) t,
    ].join(' ');
    final lastFirst = join([last, first, middle]);
    if (join([first, middle, last]).isEmpty) return (fallback, fallback.toLowerCase());
    return (order == 'last' ? lastFirst : fallback, (sortBy == 'last' ? lastFirst : fallback).toLowerCase());
  }

  /// Whether [a] and [b] list the same contacts, field for field.
  @visibleForTesting
  static bool sameContacts(List<DialerContact> a, List<DialerContact> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      final x = a[i], y = b[i];
      if (x.id != y.id ||
          x.name != y.name ||
          x.sortKey != y.sortKey ||
          !listEquals(x.accounts, y.accounts) ||
          x.isFavorite != y.isFavorite ||
          x.primaryIndex != y.primaryIndex ||
          x.photoKey != y.photoKey ||
          !listEquals(x.numbers, y.numbers) ||
          !listEquals(x.labels, y.labels)) {
        return false;
      }
    }
    return true;
  }

  /// Shows [entries] (sorted by name) without reading the device, e.g. demo data for store screenshots.
  @visibleForTesting
  void debugSetPhoto(String id, Uint8List photo) {
    _thumbnails[id] = photo;
    _thumbnailLoads[id] = Future.value(photo);
    _fullPhotos[id] = Future.value(photo);
  }

  @visibleForTesting
  void debugSetContacts(List<DialerContact> entries) {
    _answered = false;
    _shown = {for (final e in entries) e.id: e};
    allContacts.value = entries;
    _publish([
      for (final e in entries)
        if (e.numbers.isNotEmpty) e,
    ]);
  }

  /// Shows [entries] as a reload of the device's contacts would.
  @visibleForTesting
  void debugReload(List<DialerContact> entries) => _showEntries(entries);

  void _publish(List<DialerContact> entries) {
    // Several contacts can share a number (duplicates across accounts); the first by name wins.
    final byNumber = <String, DialerContact>{};
    for (final e in entries) {
      for (final n in e.numbers) {
        byNumber.putIfAbsent(numberKey(n), () => e);
      }
    }
    _byNumber = byNumber;
    contacts.value = entries;
  }

  /// Linked accounts (Google, WhatsApp, ...) each carry a copy of the same number; keep one.
  static List<Phone> _uniquePhones(List<Phone> phones) {
    final seen = <String>{};
    return [
      for (final p in phones)
        if (seen.add(numberKey(p.number))) p,
    ];
  }

  static String _label(Label<PhoneLabel> label) {
    final custom = label.customLabel?.trim();
    if (custom != null && custom.isNotEmpty) return custom;
    final name = label.label.name;
    return name == 'custom' ? 'phone' : name; // shown through labelDisplay
  }

  /// Asks for contacts access; opens app settings if it was denied for good. Returns whether granted.
  Future<bool> requestAccess() async {
    // A second tap while Android's dialog is still up throws "Another permission request is in progress".
    final status = await FlutterContacts.permissions
        .request(PermissionType.read)
        .catchError((Object _) => PermissionStatus.denied, test: (e) => e is PlatformException);
    if (status == PermissionStatus.permanentlyDenied) await FlutterContacts.permissions.openSettings();
    await start();
    return hasAccess.value;
  }

  /// Makes [number] the contact's default number (Samsung's "Set as default"), or clears the
  /// default when null. Android's contact-wide default, so Google's apps and Android Auto use it too.
  Future<void> setDefaultNumber(String id, String? number) async {
    await TelecomBridge.instance.setDefaultNumber(id, number);
    await _load(); // at once, so the page shows it without waiting for the change observer
  }

  Future<void> delete(List<String> ids) => FlutterContacts.deleteAll(ids);

  /// Stars or unstars a contact (Android's favourites).
  Future<void> setFavorite(String id, bool favorite) async {
    // Fetch only the favourite flag, so update() can't touch anything else.
    final contact = await FlutterContacts.get(id, properties: {ContactProperty.favorite});
    if (contact == null) return;
    await FlutterContacts.update(contact.copyWith(android: AndroidData(isFavorite: favorite)));
  }
}
