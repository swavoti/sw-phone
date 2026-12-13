import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../app/layout.dart';
import '../core/haptics/haptics.dart';
import '../l10n/l10n.dart';
import '../features/in_call/call_controls.dart';
import '../theme/one_ui_theme.dart';
import 'call_glass.dart';
import 'one_ui_status_bar_scrim.dart';

/// A header icon on its own round grey background (search, menu, cancel).
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({super.key, required this.icon, required this.tooltip, required this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CallGlass(
      child: IconButton(
        tooltip: tooltip,
        onPressed: onTap,
        // Exactly 48: Material would pad a smaller one to a 48 dp tap target anyway.
        style: IconButton.styleFrom(
          foregroundColor: context.palette.textPrimary,
          fixedSize: const Size.square(48),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        icon: Icon(icon, size: 26),
      ),
    );
  }
}

/// Segmented tabs in a grey pill (All | Missed), the selected one on a lighter thumb that
/// moves like ColorOS 17's (see [thumbAt]).
class FilterTabs extends StatefulWidget {
  const FilterTabs({
    super.key,
    required this.labels,
    required this.index,
    required this.onChanged,
    this.bare = false,
    this.blur = true,
  });

  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;

  /// Without its own glass body, for a parent that draws one (the Calls header morph).
  final bool bare;

  /// False skips the backdrop blur ([CallGlass.blur]), for tabs on the plain page.
  final bool blur;

  /// A springy curve, once the thumb's; the floating menu's highlight and the Calls and
  /// Contacts headers still move on it.
  static Curve get thumbSpring => _FilterTabsState.thumbSpring;

  /// How long a move of the thumb takes to settle.
  static const thumbMove = Duration(milliseconds: 600);

  // Fitted to a 120 fps ColorOS 17 recording (zero start velocity each).
  static final _lead = GlassSpringCurve(
    SpringDescription.withDampingRatio(mass: 1, stiffness: 296, ratio: .86),
    thumbMove,
  );
  static final _trail = GlassSpringCurve(
    SpringDescription.withDampingRatio(mass: 1, stiffness: 166, ratio: .92),
    thumbMove,
  );

  /// The thumb [v] of the way through a move from edges [fromLeft]..[fromRight] to tab [to]
  /// (edges in tab widths): its left and right edges, and how much of its height it's
  /// squashed by. Like ColorOS 17's, its leading edge sets off first (half way at ~95 ms) and
  /// the trailing one follows (a third of the way then), so it stretches toward the tab,
  /// never more than a quarter tab, and lands with no swing. It squashes ~13% at once and
  /// fills back out as its trailing edge arrives.
  @visibleForTesting
  static (double, double, double) thumbAt(double fromLeft, double fromRight, int to, double v) {
    final rightwards = to > fromLeft;
    final lead = _lead.transform(v), trail = _trail.transform(v);
    var left = fromLeft + (to - fromLeft) * (rightwards ? trail : lead);
    var right = fromRight + (to + 1 - fromRight) * (rightwards ? lead : trail);
    const stretch = 1.25;
    if (right - left > stretch) rightwards ? left = right - stretch : right = left + stretch;
    final seconds = v * thumbMove.inMicroseconds / Duration.microsecondsPerSecond;
    final squash =
        .127 * Curves.easeOut.transform((seconds / .027).clamp(0.0, 1.0)) * ((1 - trail) / .3).clamp(0.0, 1.0);
    return (left, right, squash);
  }

  /// The pill's size for these [labels].
  static Size sizeFor(BuildContext context, List<String> labels) =>
      Size(labels.length * _tabWidthFor(context, labels) + 2 * _FilterTabsState._inset, _FilterTabsState._height);

  static TextStyle _labelStyle(BuildContext context, {Color? color}) => TextStyle(
    fontFamily: DefaultTextStyle.of(context).style.fontFamily,
    fontFamilyFallback: DefaultTextStyle.of(context).style.fontFamilyFallback,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: color,
  );

  /// Each tab is as wide as the longest label needs (German, Russian), from 74 up to 120 dp (less when four must fit);
  /// a label longer still scales down.
  static double _tabWidthFor(BuildContext context, List<String> labels) {
    var widest = 0.0;
    for (final label in labels) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: _labelStyle(context)),
        textDirection: TextDirection.ltr,
        // Unscaled, as the pill's size never followed the text size: a scaled label shrinks to fit.
        maxLines: 1,
      )..layout();
      widest = math.max(widest, painter.width);
      painter.dispose();
    }
    // Four tabs (Recordings) still fit across the screen.
    final most = math.min(120.0, (MediaQuery.sizeOf(context).width - 48) / labels.length);
    return (widest + 20).clamp(math.min(_FilterTabsState._minTabWidth, most), most).floorToDouble();
  }

  @override
  State<FilterTabs> createState() => _FilterTabsState();
}

class _FilterTabsState extends State<FilterTabs> with SingleTickerProviderStateMixin {
  late int _index = widget.index;
  late final _move = AnimationController(vsync: this, duration: FilterTabs.thumbMove, value: 1);

  /// The thumb's edges, in tab widths, where the current move began.
  late double _fromLeft = _index.toDouble(), _fromRight = _index + 1.0;

  @override
  void didUpdateWidget(FilterTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index != oldWidget.index && widget.index != _index) _moveTo(widget.index);
  }

  @override
  void dispose() {
    _move.dispose();
    super.dispose();
  }

  (double, double, double) get _thumb => FilterTabs.thumbAt(_fromLeft, _fromRight, _index, _move.value);

  /// Starts the thumb's move from wherever it is now (mid-move too).
  void _moveTo(int i) {
    final (left, right, _) = _thumb;
    _fromLeft = left;
    _fromRight = right;
    setState(() => _index = i);
    if (MediaQuery.disableAnimationsOf(context)) {
      _move.value = 1;
    } else {
      _move.forward(from: 0);
    }
  }

  /// On touch down, as ColorOS does: moves the highlight this frame and hands the (heavier)
  /// list change to the next, so the move starts without waiting on the rebuild.
  void _select(int i) {
    if (i == _index) return;
    _moveTo(i);
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.onChanged(i));
  }

  static const double _minTabWidth = 74;
  static const double _height = 48; // as tall as the round buttons
  static const double _inset = 4;

  /// Springier than the call screen's toggle: swings past and settles back.
  static final thumbSpring = GlassSpringCurve(
    SpringDescription.withDampingRatio(mass: 1, stiffness: 260, ratio: .6),
    const Duration(milliseconds: 600),
  );

  @override
  Widget build(BuildContext context) {
    final tabWidth = FilterTabs._tabWidthFor(context, widget.labels);
    final content = Container(
      height: _height,
      padding: const EdgeInsets.all(_inset),
      child: SizedBox(
        width: tabWidth * widget.labels.length,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Painted on its own layer as it moves, so the move doesn't re-lay out the pill or
            // repaint the blur behind it each frame.
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _ThumbPainter(
                    this,
                    _index,
                    tabWidth,
                    context.palette.isLight ? const Color(0x14000000) : const Color(0x3DFFFFFF),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                for (var i = 0; i < widget.labels.length; i++)
                  Semantics(
                    button: true,
                    selected: i == _index,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapDown: (_) => _select(i),
                      // Accessibility's tap (a touch has already selected it on the way down).
                      onTap: () => _select(i),
                      child: SizedBox(
                        width: tabWidth,
                        child: Center(
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            // Replaces the inherited style, so it carries the theme's font itself.
                            style: FilterTabs._labelStyle(
                              context,
                              color: i == _index ? context.palette.textPrimary : context.palette.textSecondary,
                            ),
                            // Past the widest tab, scales a label down instead of wrapping it.
                            child: FittedBox(fit: BoxFit.scaleDown, child: Text(widget.labels[i], maxLines: 1)),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
    return widget.bare ? content : CallGlass(radius: _height / 2, blur: widget.blur, child: content);
  }
}

class _ThumbPainter extends CustomPainter {
  _ThumbPainter(this.tabs, this.index, this.tabWidth, this.color) : super(repaint: tabs._move);

  final _FilterTabsState tabs;
  final int index;
  final double tabWidth;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final (left, right, squash) = tabs._thumb;
    final inset = size.height * squash / 2;
    final rect = Rect.fromLTRB(left * tabWidth, inset, right * tabWidth, size.height - inset);
    final radius = math.min(_FilterTabsState._height / 2 - _FilterTabsState._inset, rect.shortestSide / 2);
    canvas.drawPath(
      RoundedSuperellipseBorder(borderRadius: BorderRadius.all(Radius.circular(radius))).getOuterPath(rect),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_ThumbPainter old) =>
      old.index != index || old.tabWidth != tabWidth || old.color != color || old.tabs != tabs;
}

/// A selection-mode header pill's label (Cancel, Select all / Deselect all): ColorOS's text
/// pill, without its glass, so a header can morph the glass around it. A changed label
/// cross-fades.
class SelectionPillLabel extends StatelessWidget {
  const SelectionPillLabel({super.key, required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  static const double _padding = 18;

  static TextStyle _style(BuildContext context) =>
      TextStyle(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: -0.2, color: context.palette.textPrimary);

  /// The pill's width for [text]: measured, so it fits any language.
  static double widthFor(BuildContext context, String text) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: DefaultTextStyle.of(context).style.merge(_style(context))),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final width = painter.width;
    painter.dispose();
    return (width + 2 * _padding).ceilToDouble();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: text,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Haptics.select();
          onTap();
        },
        child: Center(
          child: AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 180),
            child: Text(text, key: ValueKey(text), maxLines: 1, softWrap: false, style: _style(context)),
          ),
        ),
      ),
    );
  }
}

/// A subpage's header that morphs into selection mode like the Calls tab's: Back grows into
/// Cancel, the trailing button (or nothing) into Select all, the title into [selectionTitle].
/// Only the pills' contents fade; the glass itself just changes width.
class SubpageHeader extends StatelessWidget {
  const SubpageHeader({
    super.key,
    required this.selecting,
    required this.title,
    required this.selectionTitle,
    required this.allSelected,
    required this.onCancel,
    required this.onToggleSelectAll,
    this.onBack,
    this.trailingIcon,
    this.trailingTooltip,
    this.onTrailing,
    this.extra,
  });

  final bool selecting;
  final String title;
  final String selectionTitle;
  final bool allSelected;
  final VoidCallback onCancel;
  final VoidCallback onToggleSelectAll;
  final VoidCallback? onBack;
  final IconData? trailingIcon;
  final String? trailingTooltip;
  final VoidCallback? onTrailing;

  /// A round button before the trailing one (Blocklist's +): it fades and folds away while
  /// selecting, so Cancel, the title and Select all keep their places.
  final Widget? extra;

  static const double _button = 48;
  static const double _gap = 14;

  static final _morphSpring = GlassSpringCurve(
    SpringDescription.withDampingRatio(mass: 1, stiffness: 240, ratio: .78),
    const Duration(milliseconds: 550),
  );

  static double _out(double t) => (1 - t * 2).clamp(0.0, 1.0);
  static double _in(double t) => (t * 2 - 1).clamp(0.0, 1.0);
  static double _lerp(double a, double b, double t) => a + (b - a) * t;

  Widget _icon(BuildContext context, IconData icon, String tooltip, VoidCallback? onTap) => IconButton(
    tooltip: tooltip,
    onPressed: onTap,
    style: IconButton.styleFrom(
      foregroundColor: context.palette.textPrimary,
      fixedSize: const Size.square(_button),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    ),
    icon: Icon(icon, size: 26),
  );

  /// A glass pill [width] wide at morph point [sel], showing [idle] then [active].
  Widget _pill(double sel, double width, Widget? idle, Widget active, double activeWidth) => SizedBox(
    width: width,
    height: _button,
    child: CallGlass(
      radius: _button / 2,
      // Clipped only mid-morph, as in the Calls header.
      child: ClipRSuperellipse(
        borderRadius: const BorderRadius.all(Radius.circular(_button / 2)),
        clipBehavior: sel == 0 || sel == 1 ? Clip.none : Clip.antiAlias,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (idle != null)
              IgnorePointer(
                ignoring: selecting,
                child: Opacity(opacity: _out(sel), child: idle),
              ),
            IgnorePointer(
              ignoring: !selecting,
              child: Opacity(
                opacity: _in(sel),
                child: OverflowBox(minWidth: activeWidth, maxWidth: activeWidth, child: active),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final cancelWidth = SelectionPillLabel.widthFor(context, l10n.cancel);
    final selectAllText = allSelected ? l10n.deselectAll : l10n.selectAll;
    final selectAllWidth = SelectionPillLabel.widthFor(context, selectAllText);
    final trailing = trailingIcon == null ? null : _icon(context, trailingIcon!, trailingTooltip ?? '', onTrailing);
    const titleStyle = TextStyle(fontSize: 22, fontWeight: FontWeight.w600, letterSpacing: -0.3);
    return SizedBox(
      height: _button,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: selecting ? 1 : 0),
        duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 550),
        curve: _morphSpring,
        builder: (context, sel, _) {
          final lead = _lerp(_button, cancelWidth, sel);
          // "N selected" centred on the header, kept clear of the wider pill on both sides.
          final side = math.max(cancelWidth, selectAllWidth) + _gap;
          return Stack(
            children: [
              Positioned.fill(
                left: side,
                right: side,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: _in(sel),
                    child: Center(
                      child: Text(selectionTitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: titleStyle),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  _pill(
                    sel,
                    lead,
                    _icon(
                      context,
                      Icons.arrow_back_rounded,
                      l10n.back,
                      onBack ?? () => Navigator.of(context).maybePop(),
                    ),
                    SelectionPillLabel(text: l10n.cancel, onTap: onCancel),
                    cancelWidth,
                  ),
                  const SizedBox(width: _gap),
                  Expanded(
                    child: Opacity(
                      opacity: _out(sel),
                      child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: titleStyle),
                    ),
                  ),
                  if (extra case final extra? when sel < 1)
                    // Clipped only mid-morph, as the pills are, so its press glow isn't cut off.
                    ClipRect(
                      clipBehavior: sel == 0 ? Clip.none : Clip.hardEdge,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        widthFactor: 1 - sel.clamp(0.0, 1.0),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: IgnorePointer(
                            ignoring: selecting,
                            child: Opacity(opacity: _out(sel), child: extra),
                          ),
                        ),
                      ),
                    ),
                  // The right pill's width also follows its label (Select all ⇄ Deselect all).
                  TweenAnimationBuilder<double>(
                    tween: Tween(end: selectAllWidth),
                    duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 600),
                    curve: FilterTabs.thumbSpring,
                    builder: (context, labelWidth, _) {
                      final from = trailing == null ? 0.0 : _button;
                      if (sel == 0 && trailing == null) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: _pill(
                          sel,
                          _lerp(from, labelWidth, sel).clamp(0.0, labelWidth + 6),
                          trailing,
                          SelectionPillLabel(text: selectAllText, onTap: onToggleSelectAll),
                          labelWidth,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

/// How far a tab's big title has shifted into its header bar (0 to 1), fed from the list's
/// scroll offset ([titleTop] is subtracted first). Never below 0: a pull past the top
/// leaves the title where it is, as ColorOS's does.
class TitleCollapse extends ValueNotifier<double> {
  TitleCollapse({required this.titleTop}) : super(0);

  final double titleTop;

  /// The title's size once in the bar (ColorOS 17: 36 px glyphs from 47).
  static const dockedScale = .766;

  /// ColorOS 17's shift, fitted to a 120 fps recording of its Calls tab: nothing for the first
  /// 20 dp of scroll, then easing out over the next 210 dp (the list moves ~4× as far).
  static double progressAt(double scrolled) {
    final x = ((scrolled - 20) / 210).clamp(0.0, 1.0);
    return 1 - (1 - x) * (1 - x);
  }

  /// The title's scale at [p]: shrinking ahead of its travel, done by p ≈ .8.
  static double scaleAt(double p) {
    final x = ((p - .15) / .65).clamp(0.0, 1.0);
    return 1 + (dockedScale - 1) * x * x * (3 - 2 * x);
  }

  /// For a `NotificationListener<ScrollUpdateNotification>` around the tab's list.
  bool track(ScrollUpdateNotification n) {
    if (n.depth == 0) value = progressAt(n.metrics.pixels - titleTop);
    return false;
  }
}

/// A tab's big title (ColorOS 17), drawn over its list: as the list scrolls it rises and
/// shrinks onto the header bar's left, level with the pills, and stays there. The list keeps
/// an empty [ShiftingTitle.spacer] where it starts. While [hidden] (the bar's left is taken:
/// selecting, typing, or pills too big to leave it room) it fades out on its way instead.
/// [switchKey] cross-fades it when it changes (Calls ⇄ N selected), not on every [text].
class ShiftingTitle extends StatelessWidget {
  const ShiftingTitle({super.key, required this.collapse, required this.text, this.hidden = false, this.switchKey});

  final TitleCollapse collapse;
  final String text;
  final bool hidden;
  final Key? switchKey;

  static const double _left = 20;

  static TextStyle _style(BuildContext context) =>
      TextStyle(fontSize: 37, fontWeight: FontWeight.w700, letterSpacing: -0.5, color: context.palette.textPrimary);

  static TextPainter _painter(BuildContext context, String text) => TextPainter(
    text: TextSpan(text: text, style: DefaultTextStyle.of(context).style.merge(_style(context))),
    textDirection: TextDirection.ltr,
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: 1,
  )..layout();

  /// The title's line height, as laid out at rest.
  static double lineHeight(BuildContext context) {
    final painter = _painter(context, 'C');
    final height = painter.height;
    painter.dispose();
    return height;
  }

  /// Where [text] ends once in the bar: headers keep their pills clear of it.
  static double rightEdge(BuildContext context, String text) {
    final painter = _painter(context, text);
    final width = painter.width;
    painter.dispose();
    return _left + width * TitleCollapse.dockedScale;
  }

  /// The title's bottom edge in the tab at [p]: the header's blur reaches down to it, so rows
  /// sliding under the title blur, as in ColorOS.
  static double bottomAt(BuildContext context, double p) {
    final top = MediaQuery.paddingOf(context).top, bar = headerBarHeight(context), line = lineHeight(context);
    final centre = top + bar + line / 2 - (bar + line) / 2 * p;
    return centre + line * TitleCollapse.scaleAt(p) / 2;
  }

  /// The room the list leaves for the title, at its top.
  static Widget spacer(BuildContext context) => SizedBox(height: lineHeight(context));

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top, bar = headerBarHeight(context), line = lineHeight(context);
    final title = AnimatedSwitcher(
      duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 220),
      layoutBuilder: (current, previous) => Stack(alignment: Alignment.centerLeft, children: [...previous, ?current]),
      child: Text(text, key: switchKey, maxLines: 1, softWrap: false, style: _style(context)),
    );
    return IgnorePointer(
      child: Padding(
        padding: EdgeInsets.only(left: _left, right: _left, top: top + bar),
        child: Align(
          alignment: Alignment.topLeft,
          child: ValueListenableBuilder(
            valueListenable: collapse,
            builder: (context, p, title) {
              final shown = hidden ? (1 - p * 2).clamp(0.0, 1.0) : 1.0;
              // Not there at all once faded, so screen readers don't read it twice.
              if (shown == 0) return const SizedBox.shrink();
              // From under the bar to the bar's middle; text only, so safe to transform.
              return Transform.translate(
                offset: Offset(0, -(bar + line) / 2 * p),
                child: Transform.scale(
                  scale: TitleCollapse.scaleAt(p),
                  alignment: Alignment.centerLeft,
                  child: Opacity(opacity: shown, child: title),
                ),
              );
            },
            child: title,
          ),
        ),
      ),
    );
  }
}

/// "N selected" in the middle of the header bar, between the selection pills (ColorOS),
/// fading and rising in as [collapse] goes from 0 to 1 (the big title shows it until then).
class HeaderTitle extends StatelessWidget {
  const HeaderTitle({super.key, required this.collapse, required this.text, this.hidden = false});

  final TitleCollapse collapse;
  final String text;

  /// While not selecting.
  final bool hidden;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Center(
          // Hiding fades, so a header can cross-fade two titles.
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: hidden ? 0 : 1),
            duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 220),
            builder: (context, visible, _) => ValueListenableBuilder(
              valueListenable: collapse,
              builder: (context, t, _) {
                final shown = visible * (t * 2 - 1).clamp(0.0, 1.0);
                // Not there at all while hidden, so screen readers don't read it twice.
                if (shown == 0) return const SizedBox.shrink();
                return Transform.translate(
                  offset: Offset(0, (1 - shown) * 10),
                  child: Text(
                    text,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.3,
                      color: context.palette.textPrimary.withValues(alpha: shown),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// A tab header's top blur ([OneUIStatusBarScrim], its `flexibleSpace`): behind the bar and,
/// while the big title shifts up into it, down to the title's bottom, so rows sliding under the
/// title blur as in ColorOS. Drawn past the app bar's own height (the bar doesn't clip).
class TitleScrim extends StatelessWidget {
  const TitleScrim({super.key, required this.collapse});

  final TitleCollapse collapse;

  @override
  Widget build(BuildContext context) {
    final bar = MediaQuery.paddingOf(context).top + headerBarHeight(context);
    return ValueListenableBuilder(
      valueListenable: collapse,
      builder: (context, p, _) {
        final height = math.max(bar, ShiftingTitle.bottomAt(context, p));
        return OverflowBox(
          alignment: Alignment.topCenter,
          minHeight: height,
          maxHeight: height,
          child: OneUIStatusBarScrim(height: height),
        );
      },
    );
  }
}
