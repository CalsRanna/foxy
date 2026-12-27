import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Standard text and icon-text button for Foxy UI.
///
/// Wraps [ShadButton.raw] so disabled buttons consistently display
/// [SystemMouseCursors.forbidden] outside the internal [AbsorbPointer] and
/// restricts callers to the supported variants and sizes.
class FoxyButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final bool enabled;
  final FoxyButtonSize size;
  final double? width;
  final Widget? leading;
  final Widget? trailing;
  final Color? backgroundColor;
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
  }) : _variant = ShadButtonVariant.outline;

  @override
  Widget build(BuildContext context) {
    final shadSize = switch (size) {
      FoxyButtonSize.regular => ShadButtonSize.regular,
      FoxyButtonSize.sm => ShadButtonSize.sm,
    };
    return MouseRegion(
      cursor: enabled ? MouseCursor.defer : SystemMouseCursors.forbidden,
      child: ShadButton.raw(
        variant: _variant,
        size: shadSize,
        width: width,
        enabled: enabled,
        backgroundColor: backgroundColor,
        leading: leading,
        trailing: trailing,
        onPressed: onPressed,
        child: child,
      ),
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
