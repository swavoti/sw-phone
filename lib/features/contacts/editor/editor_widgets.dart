import 'package:flutter/material.dart';

import '../../../theme/one_ui_theme.dart';
import '../../../widgets/cos_dialog.dart';
import '../../../widgets/one_ui_floating_menu.dart';
import 'contact_form.dart';
import '../../../l10n/l10n.dart';

/// ColorOS's rounded flat card holding editor rows.
class EditorCard extends StatelessWidget {
  const EditorCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(0, 4, 4, 4),
      decoration: ShapeDecoration(color: context.palette.card, shape: SquircleBorder(borderRadius: BorderRadius.circular(20))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
    );
  }
}

/// Icon on the left + content + optional trailing control, ColorOS's editor rows.
class EditorRow extends StatelessWidget {
  const EditorRow({super.key, this.icon, this.iconColor, required this.child, this.trailing});

  final IconData? icon;
  final Color? iconColor;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 60),
      child: Row(
        // Icon and trailing stay level with the first line when the row grows (expanded name).
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 56,
            height: 60,
            child: icon == null ? null : Icon(icon, size: 24, color: iconColor ?? context.palette.textPrimary),
          ),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 60),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [child],
              ),
            ),
          ),
          SizedBox(width: 48, height: 60, child: trailing == null ? null : Center(child: trailing)),
        ],
      ),
    );
  }
}

/// ColorOS's borderless field (placeholder only), stateless over [value]. [divider] draws a
/// hairline under it, between stacked fields in one card (Company / Job title).
class EditorField extends StatelessWidget {
  const EditorField({
    super.key,
    required this.hint,
    required this.value,
    required this.onChanged,
    this.keyboardType,
    this.maxLines = 1,
    this.autofocus = false,
    this.focusNode,
    this.capitalization = TextCapitalization.sentences,
    this.divider = false,
  });

  final String hint;
  final String value;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboardType;
  final int? maxLines;
  final bool autofocus;
  final FocusNode? focusNode;
  final TextCapitalization capitalization;
  final bool divider;

  static final _hairline = UnderlineInputBorder(borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.08)));

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: value,
      onChanged: onChanged,
      autofocus: autofocus,
      focusNode: focusNode,
      keyboardType: keyboardType,
      maxLines: maxLines,
      minLines: 1,
      textCapitalization: capitalization,
      style: TextStyle(fontSize: 18, color: context.palette.textPrimary),
      cursorColor: context.palette.accent,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 18, color: context.palette.textTertiary),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 19),
        enabledBorder: divider ? _hairline : InputBorder.none,
        focusedBorder: divider ? _hairline : InputBorder.none,
      ),
    );
  }
}

/// Green "Mobile ˅" label above a field; opens the label menu (with "Custom").
class LabelButton extends StatefulWidget {
  const LabelButton({super.key, required this.label, required this.options, required this.onChanged});

  final String label;
  final List<String> options;
  final ValueChanged<String> onChanged;

  @override
  State<LabelButton> createState() => _LabelButtonState();
}

class _LabelButtonState extends State<LabelButton> {
  final _anchor = GlobalKey();

  Future<void> _custom() async {
    final text = await showCosTextInput(
      context,
      title: context.l10n.customLabel,
      initialValue: widget.options.contains(widget.label) ? '' : widget.label,
      confirmLabel: context.l10n.ok,
    );
    if (text != null && text.trim().isNotEmpty) widget.onChanged(text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: InkWell(
        key: _anchor,
        borderRadius: BorderRadius.circular(8),
        onTap: () => OneUIFloatingMenu.show(
          context: context,
          anchorKey: _anchor,
          items: [
            for (final o in widget.options)
              OneUIFloatingMenuItem(label: labelDisplay(context.l10n, o), onTap: () => widget.onChanged(o)),
            OneUIFloatingMenuItem(label: context.l10n.custom, onTap: _custom),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(labelDisplay(context.l10n, widget.label), style: const TextStyle(fontSize: 17)),
              const SizedBox(width: 2),
              Icon(Icons.arrow_drop_down_rounded, size: 22, color: context.palette.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}

/// ColorOS's red ⊖ remove control.
class RemoveButton extends StatelessWidget {
  const RemoveButton({super.key, required this.onPressed, this.tooltip});

  final VoidCallback onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip ?? context.l10n.remove,
      onPressed: onPressed,
      icon: Icon(Icons.remove_circle_rounded, size: 22, color: context.palette.error),
    );
  }
}

/// ColorOS's one-line labelled value: "Mobile ▾ | 0300 1234567".
class InlineLabeledField extends StatelessWidget {
  const InlineLabeledField({super.key, required this.label, required this.field});

  final Widget label;
  final Widget field;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        label,
        Container(
          width: 1,
          height: 18,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          color: context.palette.textSecondary.withValues(alpha: .5),
        ),
        Expanded(child: field),
      ],
    );
  }
}

/// Green "+" row ("Add phone number").
class AddRow extends StatelessWidget {
  const AddRow({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: SquircleBorder(borderRadius: BorderRadius.circular(16)),
      child: EditorRow(
        icon: Icons.add_rounded,
        iconColor: context.palette.accent,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Text(label, style: TextStyle(fontSize: 18, color: context.palette.textTertiary)),
        ),
      ),
    );
  }
}

/// A collapsed section ("Email", "Work info") that opens when tapped.
class PlaceholderRow extends StatelessWidget {
  const PlaceholderRow({super.key, required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: OneUITheme.cardShape,
      child: EditorRow(
        icon: icon,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Text(label, style: TextStyle(fontSize: 18, color: context.palette.textSecondary)),
        ),
      ),
    );
  }
}

/// Label choices per field, in Samsung's order.
abstract final class EditorLabels {
  static const phone = ['mobile', 'home', 'work', 'main', 'workFax', 'homeFax', 'pager', 'other'];
  static const email = ['home', 'work', 'other'];
  static const address = ['home', 'work', 'other'];
  static const date = ['birthday', 'anniversary', 'other'];
  static const website = ['homepage', 'blog', 'profile', 'home', 'work', 'other'];
  static const relation = [
    'assistant',
    'brother',
    'child',
    'domesticPartner',
    'father',
    'friend',
    'manager',
    'mother',
    'parent',
    'partner',
    'referredBy',
    'relative',
    'sister',
    'spouse',
  ];
}
