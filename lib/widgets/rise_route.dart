import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show PredictiveBackEvent;
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../features/in_call/call_controls.dart';
import 'call_glyph.dart';
import 'press_glow.dart';

/// The keypad sheet's motion, shared by pages that rise like it: up on a soft spring that
/// settles without a bounce, down quickly, speeding up as it goes (Material's emphasized
/// accelerate).
final kSheetRise = GlassSpringCurve(
  SpringDescription.withDampingRatio(mass: 1, stiffness: 300, ratio: .85),
  const Duration(milliseconds: 450),
);
const kSheetDrop = Cubic(0.3, 0, 0.8, 0.15);

/// A page that slides up from the bottom like the keypad sheet, and back down when closed.
class RisePageRoute<T> extends PageRoute<T> {
  RisePageRoute({required this.builder});

  final WidgetBuilder builder;

  /// Android's Remove animations: no slide at all.
  bool get _still => navigator != null && MediaQuery.maybeDisableAnimationsOf(navigator!.context) == true;

  @override
  Duration get transitionDuration => _still ? Duration.zero : const Duration(milliseconds: 450);

  @override
  Duration get reverseTransitionDuration => _still ? Duration.zero : const Duration(milliseconds: 240);

  // See-through, so the page below shows above it while it slides. Kept see-through once
  // open too: an opaque page stops the page below painting, and bringing it back cost a
  // ~200 ms frame as the page started down.
  @override
  bool get opaque => false;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) =>
      // Its glass pills share one backdrop read, like pages on the theme's slide.
      BackdropGroup(child: GlassBackdropGroup(child: builder(context)));

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    child = _BackGesture(route: this, child: child);
    if (MediaQuery.disableAnimationsOf(context)) return FadeTransition(opacity: animation, child: child);
    return SlideTransition(
      // Linear during Android's back swipe, so the page follows the finger down.
      position:
          (popGestureInProgress
                  ? animation
                  : CurvedAnimation(parent: animation, curve: kSheetRise, reverseCurve: kSheetDrop.flipped))
              .drive(Tween(begin: const Offset(0, 1), end: Offset.zero)),
      child: child,
    );
  }
}

/// Hands Android's predictive back swipe to [route], as the theme's page transition does
/// for Material pages; without it the page only drops once the swipe is released.
class _BackGesture extends StatefulWidget {
  const _BackGesture({required this.route, required this.child});
  final PageRoute<dynamic> route;
  final Widget child;

  @override
  State<_BackGesture> createState() => _BackGestureState();
}

class _BackGestureState extends State<_BackGesture> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  bool handleStartBackGesture(PredictiveBackEvent backEvent) {
    final route = widget.route;
    if (backEvent.isButtonEvent || !route.isCurrent || !route.popGestureEnabled) return false;
    route.handleStartBackGesture(progress: 1 - backEvent.progress);
    return true;
  }

  @override
  void handleUpdateBackGestureProgress(PredictiveBackEvent backEvent) =>
      widget.route.handleUpdateBackGestureProgress(progress: 1 - backEvent.progress);

  @override
  void handleCancelBackGesture() => widget.route.handleCancelBackGesture();

  @override
  void handleCommitBackGesture() => widget.route.handleCommitBackGesture();

  @override
  Widget build(BuildContext context) => widget.child;
}

/// ColorOS 17's Contacts + opening (measured from a recording, then slowed to taste): the
/// button's green circle grows into the page on a soft spring, about 80% of the way 190 ms in
/// and settled by ~400 ms. The green fades out as the page shows through and the + fades first.
/// Behind it the tab dims (no blur: a full-screen backdrop read every frame cost too much). It
/// closes back into the button, shrinking around the screen's middle before heading there and
/// turning green once it's small; back closes it the same way.
final kGrow = GlassSpringCurve(
  SpringDescription.withDampingRatio(mass: 1, stiffness: 260, ratio: 1),
  const Duration(milliseconds: 600),
);

/// [kGrow]'s close: a little quicker.
final kGrowBack = GlassSpringCurve(
  SpringDescription.withDampingRatio(mass: 1, stiffness: 360, ratio: 1),
  const Duration(milliseconds: 550),
);

/// A page that grows out of [from] (in the navigator's coordinates), a [color] circle such
/// as the Contacts tab's green +, and shrinks back into it when closed.
class GrowPageRoute<T> extends PageRoute<T> {
  GrowPageRoute({required this.builder, required this.from, required this.color, required this.icon, this.hiding});

  final WidgetBuilder builder;
  final Rect from;
  final Color color;
  final IconData icon;

  /// True from the push until the page is fully back in the button: the button hides meanwhile,
  /// since the card is it (else two show while the card lands).
  final ValueNotifier<bool>? hiding;

  @override
  TickerFuture didPush() {
    animation!.addStatusListener(_landed);
    return super.didPush();
  }

  void _landed(AnimationStatus status) {
    if (status == AnimationStatus.dismissed) hiding?.value = false;
  }

  @override
  void dispose() {
    hiding?.value = false;
    super.dispose();
  }

  bool get _still => navigator != null && MediaQuery.maybeDisableAnimationsOf(navigator!.context) == true;

  @override
  Duration get transitionDuration => _still ? Duration.zero : const Duration(milliseconds: 600);

  @override
  Duration get reverseTransitionDuration => _still ? Duration.zero : const Duration(milliseconds: 550);

  // See-through, as RisePageRoute is: the tab shows (dimmed) around the growing card.
  @override
  bool get opaque => false;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) =>
      BackdropGroup(child: GlassBackdropGroup(child: builder(context)));

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // No back swipe that drags it: back closes it the way Cancel does (the editor sees to that).
    // The button hides only once the card has been drawn over it (a new route's first frame is
    // offstage), else one frame shows neither.
    if (!offstage && hiding?.value == false && animation.status == AnimationStatus.forward) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (animation.status != AnimationStatus.dismissed) hiding?.value = true;
      });
    }
    if (MediaQuery.disableAnimationsOf(context)) return FadeTransition(opacity: animation, child: child);
    return _Grow(
      animation: CurvedAnimation(parent: animation, curve: kGrow, reverseCurve: kGrowBack.flipped),
      from: from,
      color: color,
      icon: icon,
      child: child,
    );
  }
}

class _Grow extends StatefulWidget {
  const _Grow({
    required this.animation,
    required this.from,
    required this.color,
    required this.icon,
    required this.child,
  });
  final Animation<double> animation;
  final Rect from;
  final Color color;
  final IconData icon;
  final Widget child;

  @override
  State<_Grow> createState() => _GrowState();
}

class _GrowState extends State<_Grow> {
  // While it grows the page is drawn from a snapshot: its glass pills would otherwise read the
  // backdrop through the scale, which costs tens of ms a frame on Adreno.
  final _snapshot = SnapshotController();

  @override
  void dispose() {
    _snapshot.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The page stays one child throughout (identity at rest), so it keeps its state.
    final page = SnapshotWidget(controller: _snapshot, mode: SnapshotMode.permissive, child: widget.child);
    return AnimatedBuilder(
      animation: widget.animation,
      builder: (context, page) {
        final p = widget.animation.value;
        final moving = !widget.animation.isCompleted;
        _snapshot.allowSnapshotting = moving;
        final size = MediaQuery.sizeOf(context);
        final screen = Offset.zero & size;
        // Closing, ColorOS shrinks the page around the screen's middle first and heads for the
        // button only once it's small: its position runs behind its size.
        final closing = widget.animation.status == AnimationStatus.reverse;
        final card = Rect.fromCenter(
          center: Offset.lerp(widget.from.center, screen.center, closing ? 1 - math.pow(1 - p, 3).toDouble() : p)!,
          width: lerpDouble(widget.from.width, size.width, p)!,
          // Its height trails its width, so it grows as a square at first and only then stretches
          // to the page's shape (about 1.7 times as tall as wide halfway, as on ColorOS).
          height: lerpDouble(widget.from.height, size.height, math.pow(p, 1.3).toDouble())!,
        );
        // The page scales with the card's width, its top in the card's top, cut off below.
        final scale = card.width / size.width;
        // The button's circle tightens to a rounded square within the first tenth of the way, keeps
        // those 20 dp corners while it grows, and opens them to the screen's as it fills it.
        final radius = Radius.circular(
          p < .1
              ? lerpDouble(widget.from.shortestSide / 2, 20, p / .1)!
              : lerpDouble(20, 40, ((p - .8) / .2).clamp(0.0, 1.0))!,
        );
        // Opening, the green covers the page at first and is gone by 70% of the way. Closing, the
        // page stays itself until it's under half the screen, then turns green quickly with its +.
        final green = 1 - (closing ? (p - .3) / .15 : (p - .15) / .55).clamp(0.0, 1.0);
        final plus = 1 - (closing ? (p - .15) / .2 : p / .35).clamp(0.0, 1.0);
        // The tab behind is fully dimmed by 30% of the way, and stays so until the card is
        // nearly back to the button.
        final dim = (p / .3).clamp(0.0, 1.0);
        return Stack(
          children: [
            Positioned.fill(
              child: !moving
                  ? const SizedBox.shrink()
                  : IgnorePointer(
                      child: ColoredBox(color: Colors.black.withValues(alpha: .5 * dim)),
                    ),
            ),
            Positioned.fill(
              child: ClipRRect(
                clipper: _CardClip(moving ? RRect.fromRectAndRadius(card, radius) : null),
                clipBehavior: moving ? Clip.antiAlias : Clip.none,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Transform(
                      transform: Matrix4.translationValues(card.left, card.top, 0)..scaleByDouble(scale, scale, 1, 1),
                      child: page,
                    ),
                  ],
                ),
              ),
            ),
            // The button itself, lit like it (rim and glow, so nothing changes as it lands), over
            // the card and outside its clip, which would cut off the glow.
            if (green > 0)
              Positioned.fromRect(
                key: const ValueKey('grow-cover'),
                rect: card,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: green,
                    child: LitButton(
                      color: widget.color,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(radius)),
                      child: plus > 0
                          ? Opacity(
                              opacity: plus,
                              // The button's glyph: 42 on its 56 dp, at the size it's drawn.
                              child: Center(child: CallGlyph(widget.icon, size: widget.from.shortestSide * .75)),
                            )
                          : const SizedBox.expand(),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
      child: page,
    );
  }
}

class _CardClip extends CustomClipper<RRect> {
  const _CardClip(this.card);
  final RRect? card;

  @override
  RRect getClip(Size size) => card ?? RRect.fromRectAndRadius(Offset.zero & size, Radius.zero);

  @override
  bool shouldReclip(_CardClip old) => old.card != card;
}
