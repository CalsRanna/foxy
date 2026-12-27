import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Standard text and icon-text button for Foxy UI.
///
/// Wraps [ShadButton.raw] so disabled buttons consistently display
/// [SystemMouseCursors.forbidden] outside the internal [AbsorbPointer] and
/// restricts callers to the supported variants and sizes. When [disabledTooltip]
/// is provided, hovering a disabled button explains why it is unavailable.
class FoxyButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final bool enabled;
  final FoxyButtonSize size;
  final double? width;
  final Widget? leading;
  final Widget? trailing;
  final Color? backgroundColor;
  final String? disabledTooltip;
  final ShadButtonVariant _variant;

  const FoxyButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.enabled = true,
    this.size = FoxyButtonSize.regular,
    this.width,
    this.leading,
    this.trailing,
    this.backgroundColor,
    this.disabledTooltip,
  }) : _variant = ShadButtonVariant.primary;

  const FoxyButton.destructive({
    super.key,
    required this.onPressed,
    required this.child,
    this.enabled = true,
    this.size = FoxyButtonSize.regular,
    this.width,
    this.leading,
    this.trailing,
    this.backgroundColor,
    this.disabledTooltip,
  }) : _variant = ShadButtonVariant.destructive;

  const FoxyButton.ghost({
    super.key,
    required this.onPressed,
    required this.child,
    this.enabled = true,
    this.size = FoxyButtonSize.regular,
    this.width,
    this.leading,
    this.trailing,
    this.backgroundColor,
    this.disabledTooltip,
  }) : _variant = ShadButtonVariant.ghost;

  const FoxyButton.outline({
    super.key,
    required this.onPressed,
    required this.child,
    this.enabled = true,
    this.size = FoxyButtonSize.regular,
    this.width,
    this.leading,
    this.trailing,
    this.backgroundColor,
    this.disabledTooltip,
  }) : _variant = ShadButtonVariant.outline;

  @override
  Widget build(BuildContext context) {
    final shadSize = switch (size) {
      FoxyButtonSize.regular => ShadButtonSize.regular,
      FoxyButtonSize.sm => ShadButtonSize.sm,
    };
    final button = ShadButton.raw(
      variant: _variant,
      size: shadSize,
      width: width,
      enabled: enabled,
      backgroundColor: backgroundColor,
      leading: leading,
      trailing: trailing,
      onPressed: onPressed,
      child: child,
    );
    final tooltip = disabledTooltip;
    if (!enabled && tooltip != null && tooltip.isNotEmpty) {
      return _FoxyButtonDisabledTooltip(label: tooltip, child: button);
    }
    return MouseRegion(
      cursor: enabled ? MouseCursor.defer : SystemMouseCursors.forbidden,
      child: button,
    );
  }
}

/// Size tier for [FoxyButton].
enum FoxyButtonSize {
  /// Default 36px desktop button aligned with form inputs.
  regular,

  /// Compact 32px button for headers, rows, and dense toolbars.
  sm,
}

class _FoxyButtonDisabledTooltip extends StatefulWidget {
  final String label;
  final Widget child;

  const _FoxyButtonDisabledTooltip({required this.label, required this.child});

  @override
  State<_FoxyButtonDisabledTooltip> createState() =>
      _FoxyButtonDisabledTooltipState();
}

class _FoxyButtonDisabledTooltipState
    extends State<_FoxyButtonDisabledTooltip> {
  final _controller = ShadTooltipController();

  @override
  Widget build(BuildContext context) {
    // Render disabled-reason tooltip explicitly configured via disabledTooltip.
    // ignore: foxy_lint/no_unapproved_tooltip
    return ShadTooltip(
      controller: _controller,
      builder: (_) => Text(widget.label),
      child: MouseRegion(
        cursor: SystemMouseCursors.forbidden,
        onEnter: (_) => _controller.show(),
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
