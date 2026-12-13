/// Call log entries (from `CallLogSource.kt`) and Samsung-style grouping for Recents.
library;

import 'package:intl/intl.dart';

import '../../l10n/l10n.dart';

enum CallType { incoming, outgoing, missed, voicemail, rejected, blocked, answeredExternally, unknown }

class CallLogEntry {
  const CallLogEntry({
    required this.id,
    required this.number,
    required this.type,
    required this.date,
    this.name,
    this.duration = Duration.zero,
    this.simId,
    this.isPrivate = false,
    this.isNew = false,
    this.app,
    this.appPackage,
    this.isVideo = false,
    this.isWifi = false,
    this.isHd = false,
    this.isVolte = false,
    this.isVonr = false,
  });

  factory CallLogEntry.fromMap(Map<Object?, Object?> map) {
    final presentation = map['presentation'] as String?;
    return CallLogEntry(
      id: map['id']! as int,
      number: map['number'] as String? ?? '',
      name: map['name'] as String?,
      type: CallType.values.firstWhere((t) => t.name == map['type'], orElse: () => CallType.unknown),
      date: DateTime.fromMillisecondsSinceEpoch(map['date']! as int),
      duration: Duration(seconds: map['duration'] as int? ?? 0),
      simId: map['simId'] as String?,
      isPrivate: presentation == 'private' || presentation == 'unknown',
      isNew: map['isNew'] as bool? ?? false,
      app: map['app'] as String?,
      appPackage: map['appPackage'] as String?,
      isVideo: map['video'] as bool? ?? false,
      isWifi: map['wifi'] as bool? ?? false,
      isHd: map['hd'] as bool? ?? false,
      isVolte: map['volte'] as bool? ?? false,
      isVonr: map['vonr'] as bool? ?? false,
    );
  }

  final int id;
  final String number;

  /// HD voice, and carried over VoLTE or 5G voice (VoNR) (the history row's badges).
  final bool isHd, isVolte, isVonr;

  /// The name Telecom cached when the call was logged; prefer the live contact name.
  final String? name;
  final CallType type;
  final DateTime date;
  final Duration duration;

  /// Matches `SimCard.id`.
  final String? simId;

  /// Caller hid their number (or the network didn't send one).
  final bool isPrivate;
  final bool isNew;

  /// The calling app (WhatsApp...) for a call it shared with the call log; null for SIM calls.
  final String? app;
  final String? appPackage;
  final bool isVideo;

  /// Carried over Wi-Fi calling.
  final bool isWifi;

  bool get isMissed => type == CallType.missed;
  bool get isApp => appPackage != null;
}

/// Consecutive calls with the same number, app and kind on the same day, shown as one row
/// with a count, like Samsung. A missed call never merges with answered ones.
class CallGroup {
  CallGroup(this.calls);

  /// Newest first.
  final List<CallLogEntry> calls;

  CallLogEntry get latest => calls.first;
}

final _nonDigits = RegExp(r'[^0-9]');

/// The home country's calling code ("34") and trunk prefix ("0", "8", or "" where there's none),
/// from the SIM (`TelecomBridge.numberHome`, loaded at startup); null until known.
({String code, String trunk})? numberHome;

/// One key for one number however it's written: "612 345 678" and "+34 612 345 678" (Spain),
/// "0300 1234567" and "+92 300 1234567" (Pakistan). Home numbers key to their national
/// significant number, other countries' keep their code ("+44…"). The Kotlin twin is
/// `NumberKey.of` (telecom/NumberKey.kt): keep the two in sync.
String numberKey(String number) {
  final digits = number.replaceAll(_nonDigits, '');
  final home = numberHome;
  if (digits.isEmpty || home == null) return legacyNumberKey(number);
  final international = number.trimLeft().startsWith('+')
      ? digits
      : digits.startsWith('00')
      ? digits.substring(2)
      : null;
  if (international == null) {
    // Short codes ("112", "*123#") stay as dialled.
    if (digits.length <= 6) return digits;
    return home.trunk.isNotEmpty && digits.startsWith(home.trunk) ? digits.substring(home.trunk.length) : digits;
  }
  if (!international.startsWith(home.code)) return '+$international';
  final national = international.substring(home.code.length);
  // "+92 0300 1234567": a trunk 0 written after the code. Only a 0 trunk: Russia's 8 starts real numbers (+7 800…).
  return home.trunk.startsWith('0') && national.startsWith(home.trunk)
      ? national.substring(home.trunk.length)
      : national;
}

/// The old key: digits only, last 10. Still used when the country is unknown, and to find
/// call notes saved under it.
String legacyNumberKey(String number) {
  final digits = number.replaceAll(_nonDigits, '');
  return digits.length > 10 ? digits.substring(digits.length - 10) : digits;
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Groups newest-first [calls] into days (newest first), each holding one [CallGroup] per caller:
/// every call to the same [keyOf] (default [numberKey]) that day, missed or not, adjacent or not.
/// A group sits where its newest call is. Private calls and an app's calls never merge with others.
/// With [backToBack], only consecutive calls with one number, of one kind (missed or not), merge.
List<(DateTime, List<CallGroup>)> groupByDay(
  List<CallLogEntry> calls, {
  String Function(CallLogEntry)? keyOf,
  bool backToBack = false,
}) {
  final days = <(DateTime, List<CallGroup>)>[];
  var byCaller = <String, CallGroup>{};
  for (final call in calls) {
    final day = _day(call.date);
    if (days.isEmpty || days.last.$1 != day) {
      days.add((day, []));
      byCaller = {};
    }
    if (backToBack) {
      final groups = days.last.$2;
      final last = groups.isEmpty ? null : groups.last.latest;
      final sameRow =
          last != null &&
          !call.isPrivate &&
          !last.isPrivate &&
          numberKey(last.number) == numberKey(call.number) &&
          last.appPackage == call.appPackage &&
          last.isMissed == call.isMissed;
      sameRow ? groups.last.calls.add(call) : groups.add(CallGroup([call]));
      continue;
    }
    final key = call.isPrivate ? null : '${(keyOf ?? (c) => numberKey(c.number))(call)}|${call.appPackage}';
    final group = key == null ? null : byCaller[key];
    if (group != null) {
      group.calls.add(call);
    } else {
      final created = CallGroup([call]);
      days.last.$2.add(created);
      if (key != null) byCaller[key] = created;
    }
  }
  return days;
}

/// "Today", "Yesterday", a weekday within the last week, else "12 Mar" (plus year if not this year).
String dayLabel(AppLocalizations l10n, DateTime day, DateTime now) {
  final diff = _day(now).difference(_day(day)).inDays;
  if (diff == 0) return l10n.today;
  if (diff == 1) return l10n.yesterday;
  final label = DateFormat(
    diff < 7 ? 'EEEE' : (day.year == now.year ? 'd MMM' : 'd MMM y'),
    l10n.localeName,
  ).format(day);
  return label[0].toUpperCase() + label.substring(1); // Italian weekdays are lowercase
}

/// "9:05 AM" (or "21:05" where the language uses 24-hour time).
String timeLabel(AppLocalizations l10n, DateTime t) =>
    DateFormat.jm(l10n.localeName).format(t).replaceAll(' ', ' '); // intl's narrow space before AM/PM

/// "1 hr 2 min", "3 min 5 sec", "45 sec".
String durationLabel(AppLocalizations l10n, Duration d) {
  if (d.inHours > 0) return l10n.durationHoursMinutes('${d.inHours}', '${d.inMinutes.remainder(60)}');
  if (d.inMinutes > 0) return l10n.durationMinutesSeconds('${d.inMinutes}', '${d.inSeconds.remainder(60)}');
  return l10n.durationSeconds('${d.inSeconds}');
}

/// Samsung's "Filter calls" choices in Recents.
enum CallFilter {
  all,
  missed,
  rejected,
  outgoing,
  incoming;

  /// Whether [call] shows under this filter. Blocked calls show only when not hidden
  /// (they always appear in Block numbers › Blocked calls).
  bool matches(CallLogEntry call, {required bool hideBlocked}) {
    if (call.type == CallType.blocked) return this == CallFilter.all && !hideBlocked;
    return switch (this) {
      CallFilter.all => true,
      CallFilter.missed => call.isMissed,
      CallFilter.rejected => call.type == CallType.rejected,
      CallFilter.outgoing => call.type == CallType.outgoing,
      CallFilter.incoming => call.type == CallType.incoming || call.type == CallType.answeredExternally,
    };
  }
}
