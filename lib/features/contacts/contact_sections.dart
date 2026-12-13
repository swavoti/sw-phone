import '../../core/contacts/contacts_repository.dart';
import '../recents/call_log.dart' show numberKey;

/// A–Z sections by [DialerContact.sortKey] (letters in order, then the Arabic alphabet's, then "#"
/// for keys starting with anything else).
List<(String, List<DialerContact>)> sectionContacts(List<DialerContact> contacts) {
  final byLetter = <String, List<DialerContact>>{};
  for (final c in contacts) {
    final key = c.sortKey;
    final first = key.isEmpty ? '#' : key[0].toUpperCase();
    final letter = _latin.hasMatch(first) ? first : (_arabicFold[first] ?? (_arabic.hasMatch(first) ? first : '#'));
    (byLetter[letter] ??= []).add(c);
  }
  final letters = byLetter.keys.where((l) => l != '#').toList()..sort();
  if (byLetter.containsKey('#')) letters.add('#');
  return [for (final l in letters) (l, byLetter[l]!)];
}

final _latin = RegExp(r'[A-Z]');

// Arabic letters, whose code points run in alphabetical order (ا ب ت ث ... ن ه و ي).
final _arabic = RegExp('[\u0627-\u064A]');

// Hamza and alef forms sort under alef, as Android's contacts index puts them.
const _arabicFold = {'أ': 'ا', 'إ': 'ا', 'آ': 'ا', 'ء': 'ا', 'ؤ': 'و', 'ئ': 'ي', 'ى': 'ي', 'ة': 'ه'};

/// [favourites] in the saved [order] (contact ids); those not in it keep their place after.
List<DialerContact> orderFavourites(List<DialerContact> favourites, List<String> order) {
  final byId = {for (final c in favourites) c.id: c};
  return [
    for (final id in order) ?byId.remove(id),
    ...byId.values,
  ];
}

/// Name or any number contains [query] (digits compared without formatting).
List<DialerContact> searchContacts(List<DialerContact> contacts, String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return contacts;
  final digits = q.replaceAll(RegExp(r'[^0-9]'), '');
  return [
    for (final c in contacts)
      if (c.name.toLowerCase().contains(q) ||
          (digits.isNotEmpty && c.numbers.any((n) => n.replaceAll(RegExp(r'[^0-9]'), '').contains(digits))))
        c,
  ];
}

/// Merge duplicates: contacts that share a number ([byNumber]) or the same name (ignoring case
/// and spaces), each group in list order. Contacts alone are left out.
List<List<DialerContact>> duplicateGroups(List<DialerContact> contacts, {required bool byNumber}) {
  // Union-find over list indices, joined through shared keys.
  final parent = List.generate(contacts.length, (i) => i);
  int root(int i) => parent[i] == i ? i : parent[i] = root(parent[i]);
  final owner = <String, int>{};
  for (final (i, c) in contacts.indexed) {
    final name = c.name.toLowerCase().replaceAll(RegExp(r'\s+'), '');
    for (final key in [
      if (!byNumber && name.isNotEmpty) 'name:$name',
      if (byNumber)
        for (final n in c.numbers)
          if (numberKey(n) case final k when k.isNotEmpty) 'number:$k',
    ]) {
      final other = owner[key];
      if (other == null) {
        owner[key] = i;
      } else {
        parent[root(i)] = root(other);
      }
    }
  }
  final groups = <int, List<DialerContact>>{};
  for (final (i, c) in contacts.indexed) {
    (groups[root(i)] ??= []).add(c);
  }
  return [
    for (final g in groups.values)
      if (g.length > 1) g,
  ];
}
