import 'dart:async';
import 'dart:io';

import 'package:dialer/core/contacts/contacts_repository.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

DialerContact contact({
  String id = '1',
  String name = 'Ann',
  List<String> numbers = const ['0300 1234567'],
  bool isFavorite = false,
}) => DialerContact(
  id: id,
  name: name,
  numbers: numbers,
  labels: [for (final _ in numbers) 'Mobile'],
  isFavorite: isFavorite,
);

Matcher sameInstance(Object expected) => predicate((Object? actual) => identical(actual, expected));

void main() {
  final same = ContactsRepository.sameContacts;

  test('a reload with the same contacts counts as unchanged', () {
    expect(same([contact()], [contact()]), isTrue);
  });

  test('any listed field changing counts as a change', () {
    final base = [contact()];
    expect(same([contact(name: 'Anna')], base), isFalse);
    expect(
      same([
        contact(numbers: const ['0300 7654321']),
      ], base),
      isFalse,
    );
    expect(same([contact(isFavorite: true)], base), isFalse);
    expect(same([contact(), contact(id: '2')], base), isFalse);
    expect(same([contact(id: '2')], base), isFalse);
  });

  test('an unchanged photo keeps its bytes, so it is not decoded again', () {
    final old = Uint8List.fromList([1, 2, 3]);
    expect(ContactsRepository.samePhoto(old, Uint8List.fromList([1, 2, 3])), sameInstance(old));
    final changed = Uint8List.fromList([1, 2, 4]);
    expect(ContactsRepository.samePhoto(old, changed), sameInstance(changed));
    expect(ContactsRepository.samePhoto(old, null), isNull);
    expect(ContactsRepository.samePhoto(null, changed), sameInstance(changed));
  });

  testWidgets('the call screen looks up only its caller, matched as Android matches them', (tester) async {
    final asked = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('com.syedarhamraza.dialer/data'), (
      call,
    ) async {
      asked.add(call);
      return [
        [
          '7', 'Ann', null, null, null, false,
          [
            ['612 345 678', 'mobile', null, false],
          ],
          <String>[],
        ],
      ];
    });
    final repo = ContactsRepository.instance;
    // Saved without the country code: numberKey alone wouldn't match (a 9-digit country).
    await Future.wait([repo.lookUp('+34 612 345 678'), repo.lookUp('+34612345678')]);
    expect(asked.map((c) => '${c.method} ${(c.arguments as Map)['number']}'), ['lookupContacts +34 612 345 678']);
    expect(repo.contactFor('+34 612 345 678')?.name, 'Ann');
    expect(repo.contactFor('612 345 678')?.name, 'Ann');
    repo.forgetCallers();
    expect(repo.contactFor('+34 612 345 678'), isNull);
    expect(repo.contacts.value, isEmpty);
  });

  testWidgets('a slow older load never replaces a newer one', (tester) async {
    List<Object?> row(String name) => [
      '1', name, null, null, null, false,
      [
        ['0300 1234567', 'mobile', null, false],
      ],
      <String>[],
    ];
    final slow = Completer<List<Object?>>();
    var loads = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.syedarhamraza.dialer/data'),
      (_) => ++loads == 1 ? slow.future : Future.value([row('New')]),
    );
    final repo = ContactsRepository.instance;
    repo.reload();
    await tester.pump(const Duration(seconds: 1));
    repo.reload();
    await tester.pump(const Duration(seconds: 1));
    expect(repo.contacts.value.single.name, 'New');
    slow.complete([row('Old')]);
    await tester.pump();
    expect(repo.contacts.value.single.name, 'New');
    repo.debugSetContacts(const []);
  });

  testWidgets('a refused read keeps the last contacts instead of throwing', (tester) async {
    var refuse = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('com.syedarhamraza.dialer/data'), (
      _,
    ) async {
      // Samsung's provider on Android 15 (Crashlytics 1.0.0): a SecurityException from the read.
      if (refuse) throw PlatformException(code: 'NO_PERMISSION', message: 'requires LOG_COMPAT_CHANGE');
      return [
        [
          '1', 'Ann', null, null, null, false,
          [
            ['0300 1234567', 'mobile', null, false],
          ],
          <String>[],
        ],
      ];
    });
    final repo = ContactsRepository.instance;
    repo.reload();
    await tester.pump(const Duration(seconds: 1));
    expect(repo.contacts.value.single.name, 'Ann');
    refuse = true;
    repo.reload();
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    expect(repo.contacts.value.single.name, 'Ann');
    repo.debugSetContacts(const []);
  });

  testWidgets('a cold start shows the saved contacts until the real read answers', (tester) async {
    final dir = Directory.systemTemp.createTempSync('contacts_cache');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/contacts.json');
    ContactsRepository.cacheFile = () async => file;
    List<Object?> row(String name) => [
      '1',
      name,
      null,
      null,
      null,
      false,
      [
        ['0300 1234567', 'mobile', null, false],
      ],
      <String>[],
    ];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.syedarhamraza.dialer/data'),
      (_) async => [row('Ann')],
    );
    final repo = ContactsRepository.instance;
    repo.reload();
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 200))); // the file write
    expect(file.existsSync(), isTrue);

    // A new process: nothing read yet, so the copy shows.
    repo.debugSetContacts(const []);
    await tester.runAsync(repo.showSaved);
    expect(repo.contactFor('0300 1234567')?.name, 'Ann');

    // Once the real read has answered, an older copy never replaces it.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.syedarhamraza.dialer/data'),
      (_) async => [row('Bea')],
    );
    repo.reload();
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(() => file.writeAsString('[]'));
    await tester.runAsync(repo.showSaved);
    expect(repo.contacts.value.single.name, 'Bea');
    repo.debugSetContacts(const []);
  });

  test('native rows become contacts: labels, primary, accounts, duplicate numbers, no numbers', () {
    final entries = ContactsRepository.entriesFrom(
      [
        [
          '7', 'Ann Lee', 'Ann', null, 'Lee', true,
          [
            ['0300 1234567', 'mobile', null, false],
            ['+92 300 1234567', 'mobile', null, false], // the same number from a linked account
            ['042 111', 'custom', 'Shop', true],
            ['042 222', 'custom', null, false],
          ],
          ['com.google|ann@x.com'],
        ],
        ['8', 'Bob', null, null, null, false, <List<Object?>>[], <String>[]],
        ['9', null, null, null, null, false, <List<Object?>>[], <String>[]], // nothing to show
      ],
      order: 'last',
      sortBy: 'first',
    );
    expect(entries.map((e) => e.id), ['7', '8']);
    final ann = entries.first;
    expect(ann.name, 'Lee Ann');
    expect(ann.numbers, ['0300 1234567', '042 111', '042 222']);
    expect(ann.labels, ['mobile', 'Shop', 'phone']);
    expect(ann.primaryIndex, 1);
    expect(ann.isFavorite, isTrue);
    expect(ann.accounts, ['com.google|ann@x.com']);
    expect(entries.last.numbers, isEmpty);
  });

  test('rows carry the photo row and when it changed; older saved rows say neither', () {
    List<Object?> row(String id, [List<Object?> photo = const []]) => [
      id,
      'Ann',
      null,
      null,
      null,
      false,
      [
        ['0300 1234567', 'mobile', null, false],
      ],
      <String>[],
      ...photo,
    ];
    final [withPhoto, without, old] = ContactsRepository.entriesFrom(
      [
        row('1', [42, 1000]),
        row('2', [null, 1000]),
        row('3'),
      ],
      order: 'first',
      sortBy: 'first',
    );
    expect((withPhoto.photoId, withPhoto.photoKey), (42, '42@1000'));
    expect((without.photoId, without.photoKey), (null, ''));
    expect((old.photoId, old.photoKey), (null, null));
  });

  test('a changed photo counts as a change', () {
    DialerContact photo(String? key) =>
        DialerContact(id: '1', name: 'Ann', numbers: const ['0300 1234567'], labels: const ['Mobile'], photoKey: key);
    expect(same([photo('42@1')], [photo('42@1')]), isTrue);
    expect(same([photo('42@2')], [photo('42@1')]), isFalse);
  });

  testWidgets('a reload keeps loaded photos unless that photo changed, and reads a frame\'s photos at once', (
    tester,
  ) async {
    final asked = <List<Object?>>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.syedarhamraza.dialer/telecom'),
      (call) async {
        if (call.method != 'getPhotos') return null;
        final ids = ((call.arguments as Map)['ids'] as List).cast<int>();
        asked.add(ids);
        return {
          for (final id in ids) id: Uint8List.fromList([id]),
        };
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('com.syedarhamraza.dialer/telecom'),
        null,
      ),
    );
    DialerContact withPhoto(String id, int photoId, {int edited = 1}) => DialerContact(
      id: id,
      name: 'Contact $id',
      numbers: ['0300 123456$id'],
      labels: const ['Mobile'],
      photoId: photoId,
      photoKey: '$photoId@$edited',
    );
    final repo = ContactsRepository.instance;
    repo.debugReload([withPhoto('1', 11), withPhoto('2', 12), withPhoto('3', 13)]);
    final first = await tester.runAsync(
      () => Future.wait([repo.thumbnail('1'), repo.thumbnail('2'), repo.thumbnail('3')]),
    );
    expect(asked, [
      [11, 12, 13],
    ], reason: 'one read for the three rows');
    expect(first!.map((p) => p!.single), [11, 12, 13]);

    // After a call Android rewrites contacts: nothing changed, so nothing is read again.
    repo.debugReload([withPhoto('1', 11), withPhoto('2', 12), withPhoto('3', 13, edited: 2)]);
    await tester.runAsync(() => Future.wait([repo.thumbnail('1'), repo.thumbnail('2'), repo.thumbnail('3')]));
    expect(asked.last, [13], reason: 'only the edited contact');
    expect(asked, hasLength(2));
  });
}
