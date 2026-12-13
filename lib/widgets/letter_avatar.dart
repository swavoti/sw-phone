import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../core/contacts/contacts_repository.dart';
import '../core/prefs/dialer_prefs.dart';

/// The contact's photo, or ColorOS 17's solid colour circle with the name's first letter
/// ("Aamir Zaman" → "A"). Unsaved numbers and hidden callers get ColorOS's grey silhouette.
class LetterAvatar extends StatelessWidget {
  const LetterAvatar({super.key, required this.name, this.size = defaultSize, this.photo});

  /// The lists' avatar size; rows without an avatar keep a column this wide so labels line up.
  static const defaultSize = 42.0;

  final String name;
  final Uint8List? photo;
  final double size;

  /// ColorOS 17's contact colours, sampled from its Phone app.
  static const palette = [
    Color(0xFFD6634B), // red-orange
    Color(0xFFA361CA), // purple
    Color(0xFF0492D8), // blue
    Color(0xFF7C72D1), // indigo
    Color(0xFFE09404), // amber
    Color(0xFF01A7C5), // teal
  ];

  /// Stable colour for a name, shared with favourite tiles.
  static Color colorFor(String name) => palette[name.trim().toLowerCase().hashCode.abs() % palette.length];

  /// The name's first letter (symbols and digits skipped), as ColorOS shows it.
  static String initials(String name) => _letter.firstMatch(name)?[0]!.toUpperCase() ?? '';

  static final _letter = RegExp(r'\p{L}', unicode: true);

  @override
  Widget build(BuildContext context) {
    if (photo case final bytes?) {
      // A circular decoration rather than a ClipOval: no clip layer per avatar while lists scroll.
      return DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            // Decode at display size, not the thumbnail's full resolution.
            image: ResizeImage(MemoryImage(bytes), width: (size * MediaQuery.devicePixelRatioOf(context)).round()),
            fit: BoxFit.cover,
          ),
        ),
        child: SizedBox.square(dimension: size),
      );
    }
    final text = initials(name);
    if (text.isEmpty) return CustomPaint(size: Size.square(size), painter: const _Silhouette());
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, color: colorFor(name)),
      // ColorOS 17's letter: caps 0.35 of the circle, in a medium weight (measured from its Phone app).
      child: Text(
        text,
        style: TextStyle(fontSize: size * 0.5, fontWeight: FontWeight.w500, color: Colors.white),
      ),
    );
  }
}

/// ColorOS's avatar for a number with no name: a light head, and shoulders that are the top of
/// a big circle cut off by a ring of grey just inside the edge (measured from ColorOS 17).
class _Silhouette extends CustomPainter {
  const _Silhouette();

  @override
  void paint(Canvas canvas, Size size) {
    final d = size.width, centre = Offset(d / 2, d / 2);
    final light = Paint()..color = const Color(0xFFF4F4F4);
    canvas
      ..drawOval(Offset.zero & size, Paint()..color = const Color(0xFF909090))
      ..drawCircle(Offset(d / 2, d * .41), d * .15, light)
      // Clipped on the canvas, not with a clip widget: no layer per row while lists scroll.
      ..save()
      ..clipPath(Path()..addOval(Rect.fromCircle(center: centre, radius: d * .4475)))
      ..drawCircle(Offset(d / 2, d * 1.042), d * .392, light)
      ..restore();
  }

  @override
  bool shouldRepaint(_Silhouette oldDelegate) => false;
}

/// A saved contact's [LetterAvatar]: initials until the photo loads, which happens the first
/// time the row shows (contacts load without photos, so startup reads names and numbers only).
class ContactAvatar extends StatelessWidget {
  const ContactAvatar({super.key, required this.id, required this.name, this.size = 42});

  final String id;
  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final repo = ContactsRepository.instance;
    // Manage contacts › Show contact's profile picture.
    return ValueListenableBuilder(
      valueListenable: DialerPrefs.instance.showPhotos,
      builder: (context, show, _) => !show
          ? LetterAvatar(name: name, size: size)
          : FutureBuilder(
              future: repo.thumbnail(id),
              initialData: repo.cachedThumbnail(id),
              builder: (context, photo) => LetterAvatar(name: name, photo: photo.data, size: size),
            ),
    );
  }
}

/// A call's avatar: the saved contact's (with their photo) when the number is one, else
/// initials from [name] (a person icon for hidden callers).
class CallerAvatar extends StatelessWidget {
  const CallerAvatar({super.key, required this.number, required this.name, this.isPrivate = false, this.size = 42});

  final String number;
  final String name;
  final bool isPrivate;
  final double size;

  @override
  Widget build(BuildContext context) {
    final contact = isPrivate ? null : ContactsRepository.instance.contactFor(number);
    return contact == null
        ? LetterAvatar(name: isPrivate ? '' : name, size: size)
        : ContactAvatar(id: contact.id, name: contact.name, size: size);
  }
}
