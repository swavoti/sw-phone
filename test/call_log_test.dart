import 'package:dialer/features/recents/call_log.dart';
import 'package:dialer/features/recents/call_log_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:dialer/l10n/app_localizations_en.dart';
import 'package:dialer/l10n/app_localizations_it.dart';

CallLogEntry call(int id, String number, DateTime date, {CallType type = CallType.incoming, bool private = false}) =>
    CallLogEntry(id: id, number: number, type: type, date: date, isPrivate: private);

void main() {
  final now = DateTime(2026, 10, 17, 12);
  final l10n = AppLocalizationsEn();
  final it = AppLocalizationsIt();
  // The app gets this from Flutter's localization delegates.
  setUpAll(() async {
    await initializeDateFormatting('en');
    await initializeDateFormatting('it');
  });

  test("a caller's calls that day share one row: any format, missed or not, adjacent or not", () {
    final days = groupByDay([
      call(6, '+92 300 1234567', DateTime(2026, 10, 17, 11)),
      call(5, '0301', DateTime(2026, 10, 17, 10, 30)), // someone else in between
      call(4, '03001234567', DateTime(2026, 10, 17, 10)), // same number, local format
      call(3, '03001234567', DateTime(2026, 10, 17, 9), type: CallType.missed),
      call(2, '0301', DateTime(2026, 10, 16, 9)),
      call(1, '0301', DateTime(2026, 10, 16, 8)),
    ]);

    expect(days.length, 2);
    expect(days[0].$1, DateTime(2026, 10, 17));
    expect(
      [for (final g in days[0].$2) g.calls.map((c) => c.id).toList()],
      [
        [6, 4, 3],
        [5],
      ],
    );
    expect(days[1].$2.single.calls.length, 2); // a new day starts new rows
  });

  test('back to back: only consecutive same-number calls of one kind merge', () {
    final days = groupByDay([
      call(6, '+92 300 1234567', DateTime(2026, 10, 17, 11)),
      call(5, '03001234567', DateTime(2026, 10, 17, 10, 45)), // same number, local format
      call(4, '0301', DateTime(2026, 10, 17, 10, 30)), // someone else in between
      call(3, '03001234567', DateTime(2026, 10, 17, 10)),
      call(2, '03001234567', DateTime(2026, 10, 17, 9), type: CallType.missed),
    ], backToBack: true);
    expect(
      [for (final g in days.single.$2) g.calls.map((c) => c.id).toList()],
      [
        [6, 5],
        [4],
        [3],
        [2],
      ],
    );
  });

  test("keyOf merges a contact's different numbers", () {
    final days = groupByDay([
      call(2, '03001234567', DateTime(2026, 10, 17, 11)),
      call(1, '0421234567', DateTime(2026, 10, 17, 10)),
    ], keyOf: (_) => 'contact:1');
    expect(days.single.$2.single.calls.map((c) => c.id), [2, 1]);
  });

  test('private calls never merge', () {
    final days = groupByDay([
      call(2, '', DateTime(2026, 10, 17, 11), private: true),
      call(1, '', DateTime(2026, 10, 17, 10), private: true),
    ]);
    expect(days.single.$2.length, 2);
  });

  test("an app's calls read their app and never merge with SIM calls to the same number", () {
    final whatsApp = CallLogEntry.fromMap({
      'id': 3,
      'number': '03001234567',
      'type': 'incoming',
      'date': DateTime(2026, 10, 17, 11).millisecondsSinceEpoch,
      'app': 'WhatsApp',
      'appPackage': 'com.whatsapp',
      'video': true,
    });
    expect((whatsApp.isApp, whatsApp.app, whatsApp.isVideo), (true, 'WhatsApp', true));
    expect(call(1, '1', now).isApp, false);

    final days = groupByDay([whatsApp, call(2, '03001234567', DateTime(2026, 10, 17, 10))]);
    expect(days.single.$2.length, 2);
  });

  test('video and Wi-Fi calls read their marks', () {
    final entry = CallLogEntry.fromMap({
      'id': 1,
      'number': '0300',
      'type': 'incoming',
      'date': 0,
      'video': true,
      'wifi': true,
    });
    expect((entry.isVideo, entry.isWifi), (true, true));
    expect(CallLogEntry.fromMap({'id': 1, 'date': 0}).isWifi, false);
  });

  test('5G voice calls read their VoNR mark', () {
    final entry = CallLogEntry.fromMap({
      'id': 1,
      'number': '0300',
      'type': 'outgoing',
      'date': 0,
      'volte': true,
      'vonr': true,
    });
    expect((entry.isVolte, entry.isVonr), (true, true));
    expect(CallLogEntry.fromMap({'id': 1, 'date': 0}).isVonr, false);
  });

  test('day labels', () {
    expect(dayLabel(l10n, DateTime(2026, 10, 17), now), 'Today');
    expect(dayLabel(l10n, DateTime(2026, 10, 16), now), 'Yesterday');
    expect(dayLabel(l10n, DateTime(2026, 10, 13), now), 'Tuesday');
    expect(dayLabel(l10n, DateTime(2026, 9, 2), now), '2 Sep');
    expect(dayLabel(l10n, DateTime(2025, 9, 2), now), '2 Sep 2025');
  });

  test('time and duration labels', () {
    expect(timeLabel(l10n, DateTime(2026, 1, 1, 0, 5)), '12:05 AM');
    expect(timeLabel(l10n, DateTime(2026, 1, 1, 13, 30)), '1:30 PM');
    expect(durationLabel(l10n, const Duration(seconds: 45)), '45 sec');
    expect(durationLabel(l10n, const Duration(minutes: 3, seconds: 5)), '3 min 5 sec');
    expect(durationLabel(l10n, const Duration(hours: 1, minutes: 2)), '1 hr 2 min');
  });

  test('Italian day, time and duration labels', () {
    expect(dayLabel(it, DateTime(2026, 10, 16), now), 'Ieri');
    expect(dayLabel(it, DateTime(2026, 10, 13), now), 'Martedì');
    expect(dayLabel(it, DateTime(2026, 9, 2), now), '2 set');
    expect(timeLabel(it, DateTime(2026, 1, 1, 13, 30)), '13:30');
    expect(durationLabel(it, const Duration(minutes: 3, seconds: 5)), '3 min 5 s');
  });

  test('numberKey matches international and local formats', () {
    expect(numberKey('+92 300 1234567'), numberKey('0300-1234567'));
  });

  group('numberKey with the SIM country', () {
    tearDown(() => numberHome = null);

    test('Spain: 9-digit numbers match with and without +34', () {
      numberHome = (code: '34', trunk: '');
      expect(numberKey('612 345 678'), '612345678');
      expect(numberKey('+34 612 345 678'), '612345678');
      expect(numberKey('0034 612345678'), '612345678');
      expect(numberKey('+34 612 345 678'), isNot(numberKey('+33 612 345 678')));
    });

    test('Pakistan: trunk 0 and +92 match, as before', () {
      numberHome = (code: '92', trunk: '0');
      expect(numberKey('0300 1234567'), '3001234567');
      expect(numberKey('+92 300 1234567'), '3001234567');
      expect(numberKey('+92 0300 1234567'), '3001234567');
      expect(numberKey('+92 300 1234567'), legacyNumberKey('+92 300 1234567'));
    });

    test('Russia: trunk 8 and +7 match, toll-free keeps its 8', () {
      numberHome = (code: '7', trunk: '8');
      expect(numberKey('8 912 345 67 89'), numberKey('+7 912 345 67 89'));
      expect(numberKey('+7 800 123 45 67'), '8001234567');
    });

    test('foreign numbers keep their country code', () {
      numberHome = (code: '34', trunk: '');
      expect(numberKey('+44 20 7946 0000'), '+442079460000');
      expect(numberKey('0044 20 7946 0000'), '+442079460000');
    });

    test('short codes stay as dialled, hidden numbers have no key', () {
      numberHome = (code: '92', trunk: '0');
      expect(numberKey('112'), '112');
      expect(numberKey('*123#'), '123');
      expect(numberKey(''), '');
      expect(numberKey('Private'), '');
    });
  });

  test('call filters', () {
    final now = DateTime(2026, 10, 17, 12);
    final calls = {
      for (final t in [CallType.incoming, CallType.outgoing, CallType.missed, CallType.rejected, CallType.blocked])
        t: call(t.index, '0300', now, type: t),
    };
    List<CallType> shown(CallFilter f, {bool hideBlocked = true}) => [
      for (final c in calls.values)
        if (f.matches(c, hideBlocked: hideBlocked)) c.type,
    ];

    expect(shown(CallFilter.all), [CallType.incoming, CallType.outgoing, CallType.missed, CallType.rejected]);
    expect(shown(CallFilter.all, hideBlocked: false), contains(CallType.blocked));
    expect(shown(CallFilter.missed), [CallType.missed]);
    expect(shown(CallFilter.rejected), [CallType.rejected]);
    expect(shown(CallFilter.outgoing), [CallType.outgoing]);
    expect(shown(CallFilter.incoming), [CallType.incoming]);
    expect(shown(CallFilter.missed, hideBlocked: false), [CallType.missed]); // blocked only under All
  });

  test('a reload with the same rows is skipped; any changed field is not', () {
    final rows = [call(1, '0300', now), call(2, '0301', now, type: CallType.missed)];
    final same = [call(1, '0300', now), call(2, '0301', now, type: CallType.missed)];
    expect(CallLogRepository.sameCalls(rows, same), isTrue);
    expect(CallLogRepository.sameCalls(rows, [same.first]), isFalse);
    expect(CallLogRepository.sameCalls(rows, [same.first, call(2, '0301', now)]), isFalse);
  });
}
