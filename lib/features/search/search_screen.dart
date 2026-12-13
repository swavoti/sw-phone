import 'dart:math' as math;
import 'dart:ui' show ImageFilter, lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart' show SpringSimulation;
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' show GlassBackdropGroup;

import '../../core/contacts/contacts_repository.dart';
import '../../core/prefs/dialer_prefs.dart';
import '../../theme/one_ui_theme.dart';
import '../../theme/one_ui_scroll.dart';
import '../../widgets/call_glass.dart';
import '../../widgets/letter_avatar.dart';
import '../../widgets/one_ui_status_bar_scrim.dart';
import '../../widgets/search_bar_row.dart';
import '../contacts/contact_details_screen.dart';
import 'search.dart';
import '../../l10n/l10n.dart';
import '../../app/layout.dart';

/// Opens search. From a header's search button ([searchKey]) the button morphs into the search
/// field and Cancel, as ColorOS 17's does (see [SearchScreen.morphAt]); without one the page
/// fades in. [hint] and [results] search something other than contacts (see [SearchScreen.results]).
Future<void> openSearch(BuildContext context, {GlobalKey? searchKey, String? hint, SearchResults? results}) {
  final navigator = Navigator.of(context);
  Rect? button() {
    final box = searchKey?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    // Relative to the navigator, as the page is laid out: `DesignWidth` scales the app.
    return box.localToGlobal(Offset.zero, ancestor: navigator.context.findRenderObject()) & box.size;
  }

  return navigator.push(
    _SearchRoute(button, searchKey, still: MediaQuery.disableAnimationsOf(context), hint: hint, results: results),
  );
}

/// A header's search button, which hides while search morphs out of it and is open (give it
/// the `searchKey` passed to [openSearch]).
class SearchMorphSource extends StatelessWidget {
  const SearchMorphSource({required GlobalKey super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: SearchScreen.morphingFrom,
    builder: (context, from, child) => Visibility(
      // A fresh button each way: its tap's press was frozen with the page under search, and
      // would otherwise finish only once it's back.
      key: ValueKey(from == key),
      visible: from != key,
      maintainSize: true,
      maintainAnimation: true,
      maintainState: true,
      // Still tappable under a closing search: it looks back by then.
      maintainInteractivity: true,
      child: child!,
    ),
    child: child,
  );
}

/// Search over the page that opened it: that page stays put and dims away under it.
class _SearchRoute extends PageRoute<void> {
  _SearchRoute(this._button, this._key, {required this.still, this.hint, this.results});

  final Rect? Function() _button;
  final GlobalKey? _key;
  final String? hint;
  final SearchResults? results;

  /// Android's Remove animations: no morph.
  final bool still;

  /// The search button, read on push and again on pop (the header may have moved since).
  Rect? _from;

  @override
  bool get opaque => true;

  @override
  bool get maintainState => true;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  Duration get transitionDuration => still ? Duration.zero : SearchScreen.openDuration;

  @override
  Duration get reverseTransitionDuration => still ? Duration.zero : SearchScreen.closeDuration;

  // The page below doesn't slide aside: it dims under this one.
  @override
  bool canTransitionFrom(TransitionRoute<dynamic> previousRoute) => false;

  @override
  TickerFuture didPush() {
    _from = _button();
    if (_key != null) {
      // The header hides its own button while the morphing one stands in for it, until the
      // close has run (a status change runs before the frame builds, so the swap is seamless).
      // From the next frame: this route's first one is built offstage (for heroes).
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (animation!.status == AnimationStatus.dismissed) return;
        SearchScreen._owner = this;
        SearchScreen.morphingFrom.value = _key;
      });
      animation!.addStatusListener(_release);
    }
    return super.didPush();
  }

  void _release(AnimationStatus status) {
    if (status == AnimationStatus.dismissed) _letGo();
  }

  // Only if no later search, opened from the same button while this one closed, has it now.
  void _letGo() {
    if (SearchScreen._owner != this) return;
    SearchScreen._owner = null;
    SearchScreen.morphingFrom.value = null;
  }

  /// How far the open had got when the close began (1 if it had finished).
  double _turnedAt = 1;

  @override
  bool didPop(void result) {
    _from = _button() ?? _from;
    _turnedAt = animation!.value;
    final popped = super.didPop(result);
    // Cancelled part way: Flutter would close in that part of the time, too short for the
    // spring, so it would snap onto the button. The whole close instead, from where it is.
    if (!still && _turnedAt > 0 && _turnedAt < 1) controller!.animateBack(0, duration: SearchScreen.closeDuration);
    return popped;
  }

  @override
  void dispose() {
    animation?.removeStatusListener(_release);
    if (SearchScreen._owner == this) WidgetsBinding.instance.addPostFrameCallback((_) => _letGo());
    super.dispose();
  }

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) =>
      SearchScreen(morphFrom: () => _from, turnedAt: () => _turnedAt, hint: hint, results: results);

  // Its glass shares one backdrop read, as every page's does (DialerApp's page transition).
  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => SettingsDirection.wrap(context, this, BackdropGroup(child: GlassBackdropGroup(child: child)));
}

/// What a search finds for a (trimmed) query, as slivers.
typedef SearchResults = List<Widget> Function(BuildContext context, String query);

/// The search morph's state at one moment (see [SearchScreen.morphAt]).
typedef SearchMorph = ({Rect field, Rect cancel, double blur, double dim, double cancelOpacity});

/// The Phone app's contact search: Recent searches, then matching contacts by name or
/// number, under ColorOS's glass search field and Cancel.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.morphFrom, this.turnedAt, this.hint, this.results});

  /// The field's hint; Search contacts by default.
  final String? hint;

  /// Instead of contacts and recent searches, these results (Settings' search).
  final SearchResults? results;

  /// The header's search button (in the page's coordinates) that the field and Cancel grow
  /// out of and go back into.
  final Rect? Function()? morphFrom;

  /// How far the open had got when the close began: it closes from there.
  final double Function()? turnedAt;

  /// The header search button standing in for the field while search is open (it hides).
  static final morphingFrom = ValueNotifier<GlobalKey?>(null);
  static _SearchRoute? _owner;

  // Each ends as it looks done: the page under it draws until the open ends, and the button
  // under it hides until the close ends.
  static const openDuration = Duration(milliseconds: 500);

  static const closeDuration = Duration(milliseconds: 450);

  static double _seconds(Duration d) => d.inMicroseconds / Duration.microsecondsPerSecond;

  // Fitted to a 120 fps ColorOS 17 recording (zero start velocity each), each scaled to land
  // exactly at its end (the open's within 0.2%, the close's 1%, both barely moving).
  static final _openLead = _landing(136, .84, openDuration);
  static final _openRest = _landing(100, .78, openDuration);
  // No swing: past the button it squeezed narrower than it, then sprang back after the hand-off.
  static final _close = _landing(220, 1, closeDuration);

  static double Function(double) _landing(double stiffness, double ratio, Duration duration) {
    final spring = SpringSimulation(
      SpringDescription.withDampingRatio(mass: 1, stiffness: stiffness, ratio: ratio),
      0,
      1,
      0,
    );
    final seconds = _seconds(duration), end = spring.x(seconds);
    return (v) => spring.x(v * seconds) / end;
  }

  /// The heaviest blur, mid-morph, in logical pixels.
  static const double maxBlur = 5;

  /// Rises over [rise] s, holds until [hold] s, eases off by [end] s.
  static double _envelope(double t, double rise, double hold, double end) => t < rise
      ? Curves.easeOut.transform(t / rise)
      : t < hold
      ? 1
      : 1 - Curves.easeInOut.transform(((t - hold) / (end - hold)).clamp(0.0, 1.0));

  /// A critically damped approach to 1 at [omega] rad/s, [t] s in.
  static double _settle(double t, double omega) => 1 - math.exp(-omega * t) * (1 + omega * t);

  /// The morph [v] of the way through (the route's animation), opening or [closing], from the
  /// search button [from] to the [field] and [cancel] (all in the header's coordinates).
  ///
  /// Opening, as ColorOS 17's: both grow out of the button, the field's leading edge first
  /// (half way by ~130 ms), so for a moment they're one blob, then part and glide in with no
  /// swing; the header blurs
  /// (heaviest ~110 to 160 ms, clear by ~360 ms) and the page below dims away (half by ~45 ms). Closing: the field shrinks back into the button, Cancel fades
  /// where it is, and the page comes back (half by ~55 ms). A close that begins [turnedAt] of
  /// the way into the open (the route then runs the whole close over the rest of [v]) starts
  /// from where the open had got to.
  @visibleForTesting
  static SearchMorph morphAt({
    required Rect from,
    required Rect field,
    required Rect cancel,
    required double v,
    required bool closing,
    double turnedAt = 1,
  }) {
    double lerp(double a, double b, double t) => a + (b - a) * t;
    if (closing) {
      final start = turnedAt >= 1
          ? (field: field, cancel: cancel, blur: 0.0, dim: 1.0, cancelOpacity: 1.0)
          : morphAt(from: from, field: field, cancel: cancel, v: turnedAt, closing: false);
      final u = turnedAt <= 0 ? 1.0 : ((turnedAt - v) / turnedAt).clamp(0.0, 1.0);
      final t = u * _seconds(closeDuration);
      final c = _close(u);
      final sc = start.cancel;
      return (
        field: Rect.lerp(start.field, from, c)!,
        cancel: Rect.fromLTRB(lerp(sc.left, from.left, c), sc.top, sc.right, sc.bottom),
        blur: t < .05 ? lerp(start.blur, 1, Curves.easeOut.transform(t / .05)) : _envelope(t, .05, .11, .28),
        dim: start.dim * math.exp(-30 * t) * (1 + 30 * t),
        cancelOpacity: start.cancelOpacity * (1 - Curves.easeOut.transform((t / .13).clamp(0.0, 1.0))),
      );
    }
    final t = v * _seconds(openDuration);
    final lead = _openLead(v), rest = _openRest(v);
    return (
      field: Rect.fromLTRB(
        lerp(from.left, field.left, lead),
        lerp(from.top, field.top, rest),
        lerp(from.right, field.right, rest),
        lerp(from.bottom, field.bottom, rest),
      ),
      cancel: Rect.lerp(from, cancel, rest)!,
      blur: v == 1 ? 0 : _envelope(t, .11, .16, .36),
      dim: v == 1 ? 1 : _settle(t, 40),
      cancelOpacity: Curves.easeOut.transform((t / .12).clamp(0.0, 1.0)),
    );
  }

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _query = TextEditingController();
  List<String> _recent = const [];

  @override
  void initState() {
    super.initState();
    if (widget.results == null) _loadRecent();
  }

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  Future<void> _loadRecent() async {
    final recent = await DialerPrefs.instance.recentSearches();
    if (mounted) setState(() => _recent = recent);
  }

  Future<void> _remember() async {
    final q = _query.text.trim();
    if (q.isNotEmpty) await DialerPrefs.instance.updateRecentSearch(q);
    await _loadRecent();
  }

  void _open(Widget page) {
    _remember();
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  void _setQuery(String q) {
    _query.value = TextEditingValue(
      text: q,
      selection: TextSelection.collapsed(offset: q.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final contactsRepo = ContactsRepository.instance;
    final padding = MediaQuery.paddingOf(context);
    final animation = ModalRoute.of(context)?.animation ?? kAlwaysCompleteAnimation;
    final background = Theme.of(context).scaffoldBackgroundColor;
    bool closing() => animation.status == AnimationStatus.reverse || animation.status == AnimationStatus.dismissed;
    double dim() => SearchScreen.morphAt(
      from: Rect.zero,
      field: Rect.zero,
      cancel: Rect.zero,
      v: animation.value,
      closing: closing(),
      turnedAt: widget.turnedAt?.call() ?? 1,
    ).dim;

    return Scaffold(
      // The page below dims away under this one as it opens.
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: animation,
              builder: (context, _) => ColoredBox(color: background.withValues(alpha: background.a * dim())),
            ),
          ),
          AnimatedBuilder(
            animation: animation,
            builder: (context, results) => Opacity(opacity: dim(), child: results),
            child: ListenableBuilder(
              listenable: Listenable.merge([_query, contactsRepo.contacts]),
              builder: (context, _) => CustomScrollView(
                physics: const OneUIScrollPhysics(),
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      16,
                      padding.top + 8 + _bar * headerScale(context) + 16,
                      16,
                      padding.bottom + 32,
                    ),
                    sliver: SliverMainAxisGroup(
                      slivers: widget.results?.call(context, _query.text.trim()) ?? _results(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Over the results once search is open; nothing scrolls under it before that.
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: AnimatedBuilder(
              animation: animation,
              builder: (context, scrim) =>
                  Offstage(offstage: animation.status != AnimationStatus.completed, child: scrim),
              child: const OneUIStatusBarScrim(),
            ),
          ),
          // ColorOS: the search field across the top, Cancel beside it.
          Positioned(
            left: _edge,
            right: _edge,
            top: padding.top + _top,
            child: HeaderScaled(
              child: SizedBox(
                height: _bar,
                child: LayoutBuilder(
                  builder: (context, box) => _morphingHeader(context, animation, box.maxWidth, closing),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static const double _edge = 16;
  static const double _top = 8;

  /// The field and Cancel, laid out at the morph's rects (not scaled, so their blur reads the
  /// backdrop at its size), in one stable tree so the field keeps its focus and text.
  Widget _morphingHeader(BuildContext context, Animation<double> animation, double width, bool Function() closing) {
    final cancelWidth = SearchBarRow.cancelWidth(context);
    final field = Rect.fromLTWH(0, 0, width - SearchBarRow.gap - cancelWidth, _bar);
    final cancel = Rect.fromLTWH(width - cancelWidth, 0, cancelWidth, _bar);
    final scale = headerScale(context);
    final top = MediaQuery.paddingOf(context).top + _top;
    final fieldContent = SearchField(
      bare: true,
      controller: _query,
      onSubmitted: widget.results == null ? (_) => _remember() : null,
      hint: widget.hint ?? context.l10n.searchContacts,
    );
    final cancelLabel = SearchBarRow.cancelLabel(context, () => Navigator.of(context).maybePop());
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        // The button in the header's own coordinates (HeaderScaled lays it out 1/scale as wide).
        final page = widget.morphFrom?.call();
        final from = page == null
            ? null
            : Rect.fromLTWH(
                (page.left - _edge) / scale,
                (page.top - top) / scale,
                page.width / scale,
                page.height / scale,
              );
        final m = from == null
            ? null
            : SearchScreen.morphAt(
                from: from,
                field: field,
                cancel: cancel,
                v: animation.value,
                closing: closing(),
                turnedAt: widget.turnedAt?.call() ?? 1,
              );
        final full = OneUIEffectsController.instance.isFull;
        final blur = full ? m?.blur ?? 0 : 0.0;
        final fieldRect = m?.field ?? field, cancelRect = m?.cancel ?? cancel;
        final cancelOpacity = m?.cancelOpacity ?? 1;
        // Button-sized, the field shows only the button's centred magnifier.
        final reveal = ((fieldRect.width - _bar) / _bar).clamp(0.0, 1.0);
        // Closing, its text goes with Cancel, before the field is back to the button.
        final text = closing() ? math.min(reveal, cancelOpacity) : reveal;
        const corners = BorderRadius.all(Radius.circular(_bar / 2));
        // What's on the pills blurs mid-morph; the glass stays sharp (blurred, its thin rims
        // vanished and the pills with them).
        Widget blurred(Widget child) => ImageFiltered(
          enabled: blur > .01,
          imageFilter: ImageFilter.blur(sigmaX: SearchScreen.maxBlur * blur, sigmaY: SearchScreen.maxBlur * blur),
          child: child,
        );
        return Stack(
          clipBehavior: Clip.none,
          children: [
            // Contents inside their glass, so a press lights and squeezes it.
            Positioned.fromRect(
              rect: fieldRect,
              child: CallGlass(
                radius: _bar / 2,
                child: blurred(
                  ClipRSuperellipse(
                    borderRadius: corners,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Laid out at its full width, revealed as the glass grows.
                        Opacity(
                          opacity: text,
                          child: OverflowBox(
                            alignment: Alignment.centerLeft,
                            minWidth: field.width,
                            maxWidth: field.width,
                            child: fieldContent,
                          ),
                        ),
                        // Last, so the field keeps its state when it comes and goes: where the
                        // field's own magnifier is, drifting to the button's centre.
                        if (reveal < 1)
                          Positioned(
                            left: lerpDouble((_bar - 26) / 2, 16, reveal)!,
                            top: (_bar - 26) / 2,
                            child: IgnorePointer(
                              child: Opacity(opacity: 1 - reveal, child: const Icon(Icons.search_rounded, size: 26)),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fromRect(
              rect: cancelRect,
              child: Opacity(
                opacity: cancelOpacity,
                child: CallGlass(
                  radius: _bar / 2,
                  child: blurred(
                    ClipRSuperellipse(
                      borderRadius: corners,
                      child: OverflowBox(minWidth: cancel.width, maxWidth: cancel.width, child: cancelLabel),
                    ),
                  ),
                ),
              ),
            ),
            // ColorOS lights the morphing pills as one soft blob (last, so the pills keep their state).
            if (blur > .01)
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _BlobPainter(
                      fieldRect,
                      cancelRect,
                      cancelOpacity,
                      context.palette.textPrimary.withValues(alpha: .16 * blur),
                      SearchScreen.maxBlur * blur,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  static const double _bar = 48;

  List<Widget> _results(BuildContext context) {
    final contactsRepo = ContactsRepository.instance;
    final query = _query.text.trim();
    final hits = searchContacts(contactsRepo.contacts.value, query);
    return [
      if (query.isEmpty && _recent.isNotEmpty)
        SliverToBoxAdapter(
          child: _Card(
            padding: const EdgeInsets.fromLTRB(20, 14, 12, 20),
            children: [
              Row(
                children: [
                  Expanded(child: _Label(context.l10n.recentSearches)),
                  TextButton(
                    onPressed: () async {
                      await DialerPrefs.instance.clearRecentSearches();
                      await _loadRecent();
                    },
                    child: Text(
                      context.l10n.clearAll,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: context.palette.accentText),
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final s in _recent)
                    _RecentChip(
                      label: s,
                      onTap: () => _setQuery(s),
                      onRemove: () async {
                        await DialerPrefs.instance.updateRecentSearch(s, remove: true);
                        await _loadRecent();
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      if (query.isNotEmpty && hits.isEmpty)
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(top: 200),
            child: Center(
              child: Text(
                context.l10n.noResultsFound,
                style: TextStyle(fontSize: 22, color: context.palette.textSecondary),
              ),
            ),
          ),
        ),
      // Lazy card: a short query can match hundreds of contacts.
      if (hits.isNotEmpty) ...[
        SliverToBoxAdapter(
          child: _SectionHeader(title: context.l10n.navContacts, count: hits.length),
        ),
        _CardSliver(
          itemCount: hits.length,
          itemBuilder: (context, i) {
            final h = hits[i];
            return _ResultRow(
              avatar: ContactAvatar(id: h.contact.id, name: h.contact.name, size: 36),
              title: _highlighted(h.contact.name, h.nameRange, 19, color: context.palette.textPrimary),
              subtitle: _highlighted(h.number, h.numberRange, 15, color: context.palette.textSecondary),
              divider: i > 0,
              onTap: () => _open(ContactDetailsScreen(contactId: h.contact.id)),
            );
          },
        ),
      ],
    ];
  }

  Widget _highlighted(String text, (int, int)? range, double size, {required Color color}) {
    final style = TextStyle(fontSize: size, color: color);
    if (range == null) return Text(text, style: style, maxLines: 1, overflow: TextOverflow.ellipsis);
    final (start, end) = range;
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          TextSpan(text: text.substring(0, start)),
          TextSpan(
            text: text.substring(start, end),
            style: TextStyle(color: context.palette.accentText, fontWeight: FontWeight.w600),
          ),
          TextSpan(text: text.substring(end)),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: context.palette.textSecondary);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
      child: Row(
        children: [
          Expanded(child: Text(title, style: style)),
          Text(context.l10n.foundCount(count), style: style),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.children, this.padding = EdgeInsets.zero});

  final List<Widget> children;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: padding,
      decoration: ShapeDecoration(color: context.palette.card, shape: OneUITheme.cardShape),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Text(
      text,
      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: context.palette.textSecondary),
    ),
  );
}

class _RecentChip extends StatelessWidget {
  const _RecentChip({required this.label, required this.onTap, required this.onRemove});

  final String label;
  final VoidCallback onTap, onRemove;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.palette.pill,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 6, 6, 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: const TextStyle(fontSize: 15)),
              const SizedBox(width: 10),
              Semantics(
                button: true,
                label: context.l10n.removeItem(label),
                child: GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(color: OneUITheme.surfacePillActive, shape: BoxShape.circle),
                    child: Icon(Icons.close_rounded, size: 18, color: context.palette.textSecondary),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({
    required this.avatar,
    required this.title,
    required this.subtitle,
    required this.divider,
    required this.onTap,
  });

  final Widget avatar, title, subtitle;
  final bool divider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            avatar,
            const SizedBox(width: 16),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  border: divider
                      ? Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.10), width: 0.8))
                      : null,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [title, const SizedBox(height: 4), subtitle],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// [_Card] as a sliver: result rows build as they scroll in.
class _CardSliver extends StatelessWidget {
  const _CardSliver({required this.itemCount, required this.itemBuilder});

  final int itemCount;
  final NullableIndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.only(bottom: 12),
      sliver: DecoratedSliver(
        decoration: ShapeDecoration(color: context.palette.card, shape: OneUITheme.cardShape),
        sliver: SliverList.builder(itemCount: itemCount, itemBuilder: itemBuilder),
      ),
    );
  }
}

/// The field and Cancel as one lit shape while they morph (Cancel grows out of it and back).
class _BlobPainter extends CustomPainter {
  _BlobPainter(this.field, this.cancel, this.cancelOpacity, this.color, this.sigma);

  final Rect field, cancel;
  final double cancelOpacity, sigma;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    Path pill(Rect r) => Path()..addRRect(RRect.fromRectAndRadius(r, Radius.circular(r.shortestSide / 2)));
    final grown = cancel.deflate((1 - cancelOpacity) * cancel.shortestSide / 2);
    final shape = grown.isEmpty ? pill(field) : Path.combine(PathOperation.union, pill(field), pill(grown));
    canvas.drawPath(
      shape,
      Paint()
        ..color = color
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, sigma),
    );
  }

  @override
  bool shouldRepaint(_BlobPainter old) =>
      old.field != field ||
      old.cancel != cancel ||
      old.cancelOpacity != cancelOpacity ||
      old.color != color ||
      old.sigma != sigma;
}
