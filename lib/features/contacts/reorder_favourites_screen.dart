import 'package:flutter/gestures.dart' show DragStartBehavior;
import 'package:flutter/material.dart';

import '../../core/contacts/contacts_repository.dart';
import '../../core/haptics/haptics.dart';
import '../../core/prefs/dialer_prefs.dart';
import '../../l10n/l10n.dart';
import '../../theme/one_ui_theme.dart';
import '../../widgets/one_ui_subpage.dart';
import 'contact_sections.dart';
import 'contacts_widgets.dart';

/// Contacts ⋮ › Reorder favourites: drag the favourites into the order the Contacts tab shows.
class ReorderFavouritesScreen extends StatelessWidget {
  const ReorderFavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = ContactsRepository.instance;
    final prefs = DialerPrefs.instance;
    return OneUISubpage(
      title: context.l10n.reorderFavourites,
      listenable: Listenable.merge([repo.allContacts, prefs.favouriteOrder]),
      slivers: (context) => [
        SliverToBoxAdapter(
          child: FavouritesReorderList(
            favourites: orderFavourites([
              for (final c in repo.allContacts.value)
                if (c.isFavorite) c,
            ], prefs.favouriteOrder.value),
            // Saving every current favourite also drops ids of contacts no longer starred.
            onReorder: prefs.setFavouriteOrder,
          ),
        ),
      ],
    );
  }
}

/// Rows moved by long-press or by their handle. Not Flutter's reorderable list: it places the
/// dragged row in screen coordinates, which drift from the finger under `DesignWidth`'s scaling;
/// this one works only in local coordinates.
// shortcut: no auto-scroll while dragging, fine for a screenful of favourites; add it if lists grow.
class FavouritesReorderList extends StatefulWidget {
  const FavouritesReorderList({super.key, required this.favourites, required this.onReorder});

  final List<DialerContact> favourites;
  final ValueChanged<List<String>> onReorder;

  @override
  State<FavouritesReorderList> createState() => _FavouritesReorderListState();
}

class _FavouritesReorderListState extends State<FavouritesReorderList> {
  static const _h = ContactRow.height;

  int? _from;
  double _startY = 0, _dy = 0;

  int get _to => (_from! + (_dy / _h).round()).clamp(0, widget.favourites.length - 1);

  void _start(int i, Offset local) {
    Haptics.longPress();
    setState(() {
      _from = i;
      _startY = local.dy;
      _dy = 0;
    });
  }

  // Local positions keep the transform from the pointer's down event, so they stay in layout dp.
  void _move(Offset local) {
    final from = _from;
    if (from == null) return;
    setState(() => _dy = (local.dy - _startY).clamp(-from * _h, (widget.favourites.length - 1 - from) * _h));
  }

  void _drop() {
    final from = _from;
    if (from == null) return;
    final to = _to;
    setState(() => _from = null);
    if (to == from) return;
    final ids = [for (final c in widget.favourites) c.id];
    ids.insert(to, ids.removeAt(from));
    widget.onReorder(ids);
  }

  @override
  Widget build(BuildContext context) {
    final favourites = widget.favourites;
    final from = _from;
    final to = from == null ? null : _to;
    Widget row(int i) {
      final c = favourites[i];
      final dragging = i == from;
      var top = i * _h;
      if (dragging) {
        top += _dy;
      } else if (from != null && i > from && i <= to!) {
        top -= _h;
      } else if (from != null && i < from && i >= to!) {
        top += _h;
      }
      return AnimatedPositioned(
        key: ValueKey(c.id),
        duration: dragging ? Duration.zero : const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        left: 0,
        right: 0,
        top: top,
        height: _h,
        child: GestureDetector(
          onLongPressStart: (d) => _start(i, d.localPosition),
          onLongPressMoveUpdate: (d) => _move(d.localPosition),
          onLongPressEnd: (_) => _drop(),
          onLongPressCancel: _drop,
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: dragging ? context.palette.card : Colors.transparent,
              shape: OneUITheme.cardShape,
            ),
            child: ContactRow(
              contact: c,
              isLast: i == favourites.length - 1 || dragging,
              onTap: null,
              onLongPress: null,
              selectMark: GestureDetector(
                behavior: HitTestBehavior.opaque,
                // From the touch-down point, so the slop before a drag counts too.
                dragStartBehavior: DragStartBehavior.down,
                onVerticalDragStart: (d) => _start(i, d.localPosition),
                onVerticalDragUpdate: (d) => _move(d.localPosition),
                onVerticalDragEnd: (_) => _drop(),
                onVerticalDragCancel: _drop,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Icon(
                    Icons.drag_handle_rounded,
                    semanticLabel: context.l10n.reorderFavourites,
                    color: context.palette.textSecondary,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: favourites.length * _h,
      child: Stack(
        children: [
          for (var i = 0; i < favourites.length; i++)
            if (i != from) row(i),
          // Painted last, so the dragged row slides over the others.
          if (from != null) row(from),
        ],
      ),
    );
  }
}
