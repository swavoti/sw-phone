import 'package:flutter/material.dart';

import '../theme/one_ui_theme.dart';
import 'call_glass.dart';
import 'round_header_controls.dart';
import '../l10n/l10n.dart';

/// ColorOS's search row: the glass search field across the top, Cancel beside it.
class SearchBarRow extends StatelessWidget {
  const SearchBarRow({super.key, required this.controller, required this.onCancel, this.onSubmitted, this.hint});

  final TextEditingController controller;
  final VoidCallback onCancel;
  final ValueChanged<String>? onSubmitted;
  final String? hint;

  static const double _bar = 48;

  /// Between the field and Cancel.
  static const double gap = 10;

  static const _cancelStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.w600);

  /// Cancel's width: measured, so it fits any language (the search page's morph lays it out
  /// at this width too).
  static double cancelWidth(BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(text: context.l10n.cancel, style: DefaultTextStyle.of(context).style.merge(_cancelStyle)),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final width = painter.width;
    painter.dispose();
    return (width + 40 + 1).ceilToDouble();
  }

  /// Cancel's label, without its glass.
  static Widget cancelLabel(BuildContext context, VoidCallback onCancel) => TextButton(
    onPressed: onCancel,
    style: TextButton.styleFrom(
      foregroundColor: context.palette.textPrimary,
      minimumSize: const Size(0, _bar),
      padding: EdgeInsets.zero,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      shape: const StadiumBorder(),
    ),
    child: Text(context.l10n.cancel, maxLines: 1, softWrap: false, style: _cancelStyle),
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SearchField(
            controller: controller,
            onSubmitted: onSubmitted,
            hint: hint ?? context.l10n.searchContacts,
          ),
        ),
        const SizedBox(width: gap),
        SizedBox(
          width: cancelWidth(context),
          child: CallGlass(radius: _bar / 2, child: cancelLabel(context, onCancel)),
        ),
      ],
    );
  }
}

/// ColorOS's search field: a glass stadium with the magnifier, the query and a clear button.
class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    required this.controller,
    this.onSubmitted,
    required this.hint,
    this.autofocus = true,
    this.blur = true,
    this.bare = false,
  });

  final TextEditingController controller;
  final ValueChanged<String>? onSubmitted;
  final String hint;

  /// False for a field that sits on a page until tapped (the number picker's).
  final bool autofocus;

  /// False skips the backdrop blur, for a field on the plain page.
  final bool blur;

  /// Only the contents, for a parent that draws the glass (the search page's morph).
  final bool bare;

  @override
  Widget build(BuildContext context) {
    final content = SizedBox(
      height: 48,
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 4),
        child: Row(
          children: [
            Icon(Icons.search_rounded, size: 26, color: context.palette.textSecondary),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: controller,
                autofocus: autofocus,
                textInputAction: TextInputAction.search,
                onSubmitted: onSubmitted,
                style: const TextStyle(fontSize: 17),
                cursorColor: context.palette.accent,
                decoration: InputDecoration.collapsed(
                  hintText: hint,
                  hintStyle: TextStyle(fontSize: 17, color: context.palette.textSecondary),
                ),
              ),
            ),
            ValueListenableBuilder(
              valueListenable: controller,
              builder: (context, value, _) => value.text.isEmpty
                  ? const SizedBox(width: 12)
                  : IconButton(
                      tooltip: context.l10n.clear,
                      onPressed: controller.clear,
                      icon: Icon(Icons.cancel_rounded, size: 22, color: context.palette.textSecondary),
                    ),
            ),
          ],
        ),
      ),
    );
    return bare ? content : CallGlass(radius: 24, blur: blur, child: content);
  }
}

/// In-place search for subpages and pickers: a search button beside [leading] that swaps the
/// header for [SearchBarRow]; Back or Cancel closes search (and clears it) before leaving.
class ExpandableSearchHeader extends StatefulWidget {
  const ExpandableSearchHeader({
    super.key,
    this.leading,
    required this.controller,
    this.hint,
    this.idle,
    this.forceIdle = false,
  }) : assert(leading != null || idle != null);
  final Widget? leading;
  final TextEditingController controller;
  final String? hint;

  /// Replaces the default [leading] + search button row; given the callback that opens search.
  final Widget Function(VoidCallback openSearch)? idle;

  /// Shows [idle] even while searching (selection mode), keeping the query.
  final bool forceIdle;
  @override
  State<ExpandableSearchHeader> createState() => _ExpandableSearchHeaderState();
}

class _ExpandableSearchHeaderState extends State<ExpandableSearchHeader> {
  bool _searching = false;

  void _close() {
    FocusScope.of(context).unfocus();
    widget.controller.clear();
    setState(() => _searching = false);
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_searching || widget.forceIdle,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop && _searching && !widget.forceIdle) _close();
    },
    child: SizedBox(
      height: 48,
      // A cross-fade only, as the Contacts header did: moving the glass would need a
      // transform over its blur, which costs tens of ms a frame on Adreno.
      child: AnimatedSwitcher(
        duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 220),
        child: _searching && !widget.forceIdle
            ? SearchBarRow(
                key: const ValueKey(true),
                controller: widget.controller,
                hint: widget.hint,
                onCancel: _close,
              )
            : widget.idle != null
            ? KeyedSubtree(key: const ValueKey(false), child: widget.idle!(() => setState(() => _searching = true)))
            : Row(
                key: const ValueKey(false),
                children: [
                  Expanded(child: widget.leading!),
                  const SizedBox(width: 8),
                  RoundIconButton(
                    icon: Icons.search_rounded,
                    tooltip: context.l10n.search,
                    onTap: () => setState(() => _searching = true),
                  ),
                ],
              ),
      ),
    ),
  );
}
