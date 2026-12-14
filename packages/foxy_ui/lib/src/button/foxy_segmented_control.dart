import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Single-choice segmented control with a recessed track and elevated active
/// segment.
class FoxySegmentedControl<T> extends StatelessWidget {
  final List<FoxySegmentedOption<T>> options;
  final T value;
  final ValueChanged<T> onChanged;
  final bool enabled;

  const FoxySegmentedControl({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return Opacity(
      opacity: enabled ? 1 : FoxyTheme.alphaMuted,
      child: Container(
        // 3px track inset pairs with 28px item height + 2px border to match
        // buttonSizeLg (36px).
        // ignore: foxy_lint/use_foxy_padding
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: colors.muted,
          borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxyTheme.spacingXs,
          children: options
              .map(
                (option) => _FoxySegmentedItem(
                  label: option.label,
                  selected: option.value == value,
                  enabled: enabled,
                  onTap: () => onChanged(option.value),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

/// Option entry displayed by [FoxySegmentedControl].
class FoxySegmentedOption<T> {
  final T value;
  final String label;

  const FoxySegmentedOption({required this.value, required this.label});
}

class _FoxySegmentedItem extends StatefulWidget {
  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  const _FoxySegmentedItem({
    required this.label,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  @override
  State<_FoxySegmentedItem> createState() => _FoxySegmentedItemState();
}

class _FoxySegmentedItemState extends State<_FoxySegmentedItem> {
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final backgroundColor = widget.selected
        ? colors.card
        : (_hovered && widget.enabled ? colors.accent : FoxyTheme.transparent);
    final foregroundColor = widget.selected
        ? colors.foreground
        : colors.mutedForeground;

    return MouseRegion(
      cursor: widget.enabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        button: true,
        selected: widget.selected,
        enabled: widget.enabled,
        label: widget.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.enabled ? widget.onTap : null,
          child: Container(
            height: FoxyTheme.buttonSizeSm,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingMd,
            ),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
            ),
            child: Text(
              widget.label,
              style: TextStyle(
                fontSize: FoxyTheme.fontSizeSmall,
                fontWeight: FoxyTheme.fontWeightMedium,
                color: foregroundColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
