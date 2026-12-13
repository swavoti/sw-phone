import 'package:dialer/core/contacts/contacts_repository.dart';
import 'package:dialer/features/contacts/contact_sections.dart';

import 'package:dialer/widgets/letter_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

DialerContact c(String name, [String number = '0300 1234567']) =>
    DialerContact(id: name, name: name, numbers: [number], labels: const ['Mobile']);

void main() {
  test('sections are A–Z, then the Arabic alphabet, with non-letters last under #', () {
    final s = sectionContacts([c('ali'), c('Amar'), c('123 Taxi'), c('Zara'), c('عمر'), c('أحمد'), c('ابراهيم')]);
    expect([for (final (l, _) in s) l], ['A', 'Z', 'ا', 'ع', '#']);
    expect(s.first.$2.map((x) => x.name), ['ali', 'Amar']);
    expect(s[2].$2.map((x) => x.name), ['أحمد', 'ابراهيم']); // hamza forms sort under alef
    expect(s.last.$2.single.name, '123 Taxi');
  });

  test('favourites follow the saved order, new ones after by name, missing ids skipped', () {
    final favs = [c('Ali'), c('Bilal'), c('Sara'), c('Zara')];
    final ordered = orderFavourites(favs, ['Zara', 'Gone', 'Ali', 'Zara']);
    expect(ordered.map((x) => x.name), ['Zara', 'Ali', 'Bilal', 'Sara']);
    expect(orderFavourites(favs, const []), favs);
  });

  test('search matches name or unformatted number digits', () {
    final all = [c('Ali', '+92 300 111 2222'), c('Bilal', '0321-5550000')];
    expect(searchContacts(all, 'al').length, 2);
    expect(searchContacts(all, 'bil').single.name, 'Bilal');
    expect(searchContacts(all, '3001112').single.name, 'Ali');
    expect(searchContacts(all, '  '), all);
  });

  test('avatar initials: the first letter, as ColorOS shows it', () {
    expect(LetterAvatar.initials('Aamir Zaman'), 'A');
    expect(LetterAvatar.initials('haider abbas'), 'H');
    expect(LetterAvatar.initials('~Abdullah Shahid~'), 'A'); // symbols skipped
    expect(LetterAvatar.initials('03001234567'), '');
    expect(LetterAvatar.colorFor('Wasif'), LetterAvatar.colorFor(' wasif '));
    // Always one of ColorOS's six.
    for (final name in ['Ali', 'Bilal', 'Sara', 'Zoya', 'Emma Wilson', '0300 1234567']) {
      expect(LetterAvatar.palette, contains(LetterAvatar.colorFor(name)));
    }
  });

  testWidgets('a number with no name gets the grey silhouette', (tester) async {
    final key = GlobalKey();
    await tester.pumpWidget(
      Center(
        child: RepaintBoundary(
          key: key,
          child: const LetterAvatar(name: '03001234567', size: 100),
        ),
      ),
    );
    final pixels = await tester.runAsync(() async {
      final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage();
      return (await image.toByteData())!;
    });
    Color at(int x, int y) {
      final i = (y * 100 + x) * 4;
      return Color.fromARGB(
        pixels!.getUint8(i + 3),
        pixels.getUint8(i),
        pixels.getUint8(i + 1),
        pixels.getUint8(i + 2),
      );
    }

    expect(at(50, 8), const Color(0xFF909090)); // grey, above the head
    expect(at(50, 41), const Color(0xFFF4F4F4)); // head
    expect(at(50, 58), const Color(0xFF909090)); // the neck gap
    expect(at(50, 80), const Color(0xFFF4F4F4)); // shoulders
    expect(at(50, 97), const Color(0xFF909090)); // the grey ring under the shoulders
    expect(at(25, 79), const Color(0xFFF4F4F4)); // the shoulders
    expect(at(14, 79), const Color(0xFF909090)); // grey beside them
    expect(at(1, 1).a, 0); // round
  });
}
