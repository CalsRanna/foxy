import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Standard icon-only button for Foxy UI.
///
/// Consolidates fixed icon-button sizing, zero padding, optional tooltips, and
/// non-null `onPressed` (disabling must go through [enabled]).
class FoxyIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final bool enabled;
  final FoxyIconButtonSize size;
  final String? tooltip;
  final String? semanticLabel;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? hoverForegroundColor;
  final bool circle;
  final List<BoxShadow>? shadows;
  final ShadButtonVariant _variant;

  const FoxyIconButton.destructive({
    super.key,
    required this.icon,
    required this.onPressed,
    this.enabled = true,
    this.size = FoxyIconButtonSize.md,
    this.tooltip,
    this.semanticLabel,
    this.backgroundColor,
    this.foregroundColor,
    this.hoverForegroundColor,
    this.circle = false,
    this.shadows,
  }) : _variant = ShadButtonVariant.destructive;

  const FoxyIconButton.ghost({
    super.key,
    required this.icon,
    required this.onPressed,
    this.enabled = true,
    this.size = FoxyIconButtonSize.md,
    this.tooltip,
    this.semanticLabel,
    this.backgroundColor,
    this.foregroundColor,
    this.hoverForegroundColor,
    this.circle = false,
    this.shadows,
  }) : _variant = ShadButtonVariant.ghost;

  const FoxyIconButton.outline({
    super.key,
    required this.icon,
    required this.onPressed,
    this.enabled = true,
    this.size = FoxyIconButtonSize.md,
    this.tooltip,
    this.semanticLabel,
    this.backgroundColor,
    this.foregroundColor,
    this.hoverForegroundColor,
    this.circle = false,
    this.shadows,
  }) : _variant = ShadButtonVariant.outline;

  const FoxyIconButton.primary({
    super.key,
    required this.icon,
    required this.onPressed,
    this.enabled = true,
    this.size = FoxyIconButtonSize.md,
    this.tooltip,
    this.semanticLabel,
    this.backgroundColor,
    this.foregroundColor,
    this.hoverForegroundColor,
    this.circle = false,
    this.shadows,
  }) : _variant = ShadButtonVariant.primary;

  @override
  Widget build(BuildContext context) {
    final dimension = size.dimension;
    final button = ShadButton.raw(
      variant: _variant,
      width: dimension,
      height: dimension,
      padding: EdgeInsets.zero,
      enabled: enabled,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      hoverForegroundColor: hoverForegroundColor,
      decoration: circle ? const ShadDecoration(shape: BoxShape.circle) : null,
      shadows: shadows,
      onPressed: onPressed,
      child: Icon(
        icon,
        size: size.iconSize,
        semanticLabel: semanticLabel ?? tooltip,
      ),
    );
    final label = tooltip;
    if (label == null || label.isEmpty) {
      return MouseRegion(
        cursor: enabled ? MouseCursor.defer : SystemMouseCursors.forbidden,
        child: button,
      );
    }
    return _FoxyIconTooltip(label: label, enabled: enabled, child: button);
  }
}

/// Size tier for [FoxyIconButton].
enum FoxyIconButtonSize {
  /// Inline 20px icon button inside inputs and dense rows.
  xs(FoxyTheme.buttonSizeXs, FoxyTheme.iconSizeSm),

  /// Compact 28px icon button for headers, cards, and copy controls.
  sm(FoxyTheme.buttonSizeSm, FoxyTheme.iconSizeSm),

  /// Standard 32px standalone icon button.
  md(FoxyTheme.buttonSizeMd, FoxyTheme.iconSizeMd);

  final double dimension;
  final double iconSize;

  const FoxyIconButtonSize(this.dimension, this.iconSize);
}

/// Keeps tooltip hover working when [FoxyIconButton] is disabled (where
/// [ShadButton.raw] wraps its internal gesture detector in an
/// [AbsorbPointer]) without changing widget tree identity across `enabled`
/// transitions or triggering tooltips on touch taps.
class _FoxyIconTooltip extends StatefulWidget {
  final String label;
  final bool enabled;
  final Widget child;

  const _FoxyIconTooltip({
    required this.label,
    required this.enabled,
    required this.child,
  });

  @override
  State<_FoxyIconTooltip> createState() => _FoxyIconTooltipState();
}

class _FoxyIconTooltipState extends State<_FoxyIconTooltip> {
  final _controller = ShadTooltipController();

  @override
  Widget build(BuildContext context) {
    // Render labels approved at individual FoxyIconButton call sites.
    // ignore: foxy_lint/no_unapproved_tooltip
    return ShadTooltip(
      controller: _controller,
      builder: (_) => Text(widget.label),
      child: MouseRegion(
        cursor: widget.enabled
            ? MouseCursor.defer
            : SystemMouseCursors.forbidden,
        onEnter: (_) {
          if (!widget.enabled) _controller.show();
        },
        onExit: (_) => _controller.hide(),
        child: widget.child,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
