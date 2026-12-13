import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/app_info.dart';
import '../../core/billing/tips.dart';
import '../../core/prefs/dialer_prefs.dart';
import '../../core/telecom/telecom_bridge.dart';
import '../../l10n/l10n.dart';
import '../../theme/one_ui_theme.dart';
import '../../widgets/call_glass.dart';
import '../../widgets/cos_artwork.dart';
import '../../widgets/cos_subpage.dart';
import '../../widgets/one_ui_group_card.dart';
import '../../widgets/one_ui_toast.dart';
import '../../widgets/place_call.dart';
import '../../widgets/press_glow.dart';

/// Settings › Support One Dialer: the app is free; anyone who wants to can leave a tip, or help
/// for free (rate, share).
class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  List<ProductDetails>? _tips; // null while loading
  bool _tipped = false;
  late final StreamSubscription<TipResult> _results;

  @override
  void initState() {
    super.initState();
    _results = Tips.instance.results.stream.listen(_onResult);
    DialerPrefs.instance.tipped().then((t) => mounted && t ? setState(() => _tipped = true) : null);
    Tips.instance.load().then(
      (tips) => mounted ? setState(() => _tips = tips) : null,
      onError: (_) {
        if (mounted) setState(() => _tips = const []);
      },
    );
  }

  @override
  void dispose() {
    _results.cancel();
    super.dispose();
  }

  void _onResult(TipResult result) {
    if (!mounted) return;
    final l10n = context.l10n;
    if (result == TipResult.thanks) setState(() => _tipped = true);
    OneUIToast.show(context, switch (result) {
      TipResult.thanks => l10n.tipThanks,
      TipResult.pending => l10n.tipPending,
      TipResult.failed => l10n.tipFailed,
    }, long: true);
  }

  void _openUrl(String url) => openOrToast(context, () => TelecomBridge.instance.openSystemSettings('url:$url'));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tips = _tips;
    final names = {'tip_small': l10n.tipSmall, 'tip_medium': l10n.tipMedium, 'tip_large': l10n.tipLarge};
    return CosSubpage(
      title: l10n.supportOneDialer,
      children: [
        _Hero(tipped: _tipped),
        const SizedBox(height: 20),
        TipPicker(
          tips: tips == null
              ? null
              : [
                  for (final tip in tips)
                    (name: names[tip.id] ?? tip.title, price: tip.price, buy: () => Tips.instance.buy(tip)),
                ],
        ),
        OneUIGroupCard(
          items: [
            OneUIGroupItem(title: l10n.rateOnPlay, onTap: () => _openUrl(AppInfo.playStoreUrl)),
            OneUIGroupItem(
              title: l10n.shareApp,
              onTap: () => SharePlus.instance.share(ShareParams(text: l10n.shareAppText(AppInfo.playStoreUrl))),
            ),
          ],
        ),
      ],
    );
  }
}

/// The artwork card at the top: what the app promises, or a thank-you once they've tipped.
class _Hero extends StatelessWidget {
  const _Hero({required this.tipped});

  final bool tipped;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // On the artwork (dimmed dark in both themes), so always light text.
    const promise = TextStyle(fontSize: 14.5, height: 1.4, color: Colors.white70);
    return ClipRSuperellipse(
      borderRadius: BorderRadius.circular(28),
      child: Stack(
        children: [
          // The silk sits low, in its own band under the text, never behind a line of it.
          const Positioned.fill(child: CosArtwork(waveShift: .45, blur: 3, dim: .35)),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 88),
            child: Column(
              children: [
                // The heart on a round of call glass, lit green once they've tipped.
                CallGlass(
                  radius: 36,
                  blur: false,
                  child: SizedBox.square(
                    dimension: 72,
                    child: Icon(Icons.favorite_rounded, size: 34, color: tipped ? context.palette.green : Colors.white),
                  ),
                ),
                const SizedBox(height: 18),
                if (tipped) ...[
                  Text(
                    l10n.supportThanksTitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.3,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                Text(l10n.supportIntro, textAlign: TextAlign.center, style: promise),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

typedef Tip = ({String name, String price, VoidCallback buy});

/// Leave a tip: three tiles side by side when every price and name fits a tile at full size,
/// otherwise (a long price or name, a big font, a narrow screen) one full-width row per tip.
@visibleForTesting
class TipPicker extends StatelessWidget {
  const TipPicker({super.key, required this.tips});

  /// Null while loading; empty when Play has none to offer.
  final List<Tip>? tips;

  static const _gap = 10.0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tips = this.tips;
    if (tips == null || tips.isEmpty) {
      return OneUIGroupCard(
        headerTitle: l10n.leaveATip,
        items: [
          if (tips == null)
            OneUIGroupItem(
              title: l10n.tipsLoading,
              enabled: false,
              trailing: const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)),
            )
          else
            OneUIGroupItem(title: l10n.tipsUnavailable, enabled: false, trailing: const SizedBox.shrink()),
        ],
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final tileWidth = (constraints.maxWidth - _gap * (tips.length - 1)) / tips.length;
        double width(String text, TextStyle style) {
          final painter = TextPainter(
            text: TextSpan(text: text, style: style),
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
            maxLines: 1,
          )..layout();
          final w = painter.width;
          painter.dispose();
          return w;
        }

        final room = tileWidth - 2 * _TipTile.inset;
        // One size for every price, so the tiles match: as large as the widest price allows,
        // but no smaller than 3/4 of it before tiles give way to rows.
        final widest = tips.map((t) => width(t.price, _TipTile.priceStyle)).reduce(max);
        final priceScale = min(1.0, room / widest);
        final fits = priceScale >= .75 && tips.every((t) => width(t.name, _TipTile.nameStyle) <= room);
        if (!fits) {
          return OneUIGroupCard(
            headerTitle: l10n.leaveATip,
            items: [for (final t in tips) OneUIGroupItem(title: t.name, value: t.price, onTap: t.buy)],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Headed and spaced like OneUIGroupCard, so the tiles line up with the cards.
            Padding(
              padding: const EdgeInsets.only(left: 18, bottom: 8, top: 4),
              child: Text(l10n.leaveATip, style: TextStyle(fontSize: 15, color: context.palette.textSecondary)),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                children: [
                  for (final (i, t) in tips.indexed) ...[
                    if (i > 0) const SizedBox(width: _gap),
                    Expanded(
                      child: _TipTile(price: t.price, name: t.name, priceScale: priceScale, onTap: t.buy),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

/// One tip as a glass tile: its price large, its name under it.
class _TipTile extends StatelessWidget {
  const _TipTile({required this.price, required this.name, required this.priceScale, required this.onTap});

  final String price, name;

  /// Shared by all three tiles (see [TipPicker]).
  final double priceScale;
  final VoidCallback onTap;

  static const _radius = 20.0;

  /// Shared with [TipPicker]'s check that every tip fits a tile.
  static const inset = 8.0;
  static const priceStyle = TextStyle(fontSize: 17, fontWeight: FontWeight.w600);
  static const nameStyle = TextStyle(fontSize: 13);

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: '$name, $price',
    excludeSemantics: true,
    child: PressGlow(
      radius: _radius,
      // On the plain page: the glass body without a backdrop read.
      child: CallGlass(
        radius: _radius,
        blur: false,
        child: Material(
          color: Colors.transparent,
          shape: SquircleBorder(borderRadius: BorderRadius.circular(_radius)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            splashColor: context.palette.textPrimary.withValues(alpha: 0.08),
            highlightColor: Colors.transparent,
            // Its full third of the row: PressGlow loosens the width, which would shrink the tile
            // to its text.
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: inset, vertical: 18),
              child: Column(
                children: [
                  // A fixed line keeps the three tiles one height.
                  SizedBox(
                    height: 28,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        price,
                        maxLines: 1,
                        style: priceStyle.copyWith(fontSize: priceStyle.fontSize! * priceScale),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: nameStyle.copyWith(color: context.palette.textSecondary),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
