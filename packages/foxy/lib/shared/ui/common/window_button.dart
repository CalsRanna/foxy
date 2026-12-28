import 'package:flutter/material.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:window_manager/window_manager.dart';

class WindowButton extends StatefulWidget {
  const WindowButton({super.key});

  @override
  State<WindowButton> createState() => _WindowButtonState();
}

class _WindowActionButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool destructive;

  const _WindowActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.destructive = false,
  });

  @override
  State<_WindowActionButton> createState() => _WindowActionButtonState();
}

class _WindowActionButtonState extends State<_WindowActionButton> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final active = _hovered || _focused;
    final hoverBackground = widget.destructive
        ? colors.destructive
        : colors.accent;
    // Match the target RGB with alpha 0 so AnimatedContainer fades cleanly
    // without interpolating through transparent black.
    final background = active
        ? hoverBackground
        : hoverBackground.withValues(alpha: 0);
    final foreground = active && widget.destructive
        ? colors.destructiveForeground
        : active
        ? colors.foreground
        : colors.mutedForeground;

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowFocusHighlight: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onPressed();
            return null;
          },
        ),
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          if (!_hovered) setState(() => _hovered = true);
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: Semantics(
          button: true,
          label: widget.label,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: FoxyTheme.motionDuration(context, FoxyTheme.motionFast),
              width: 32,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
                border: _focused
                    ? Border.all(
                        color: colors.ring.withValues(
                          alpha: FoxyTheme.alphaStrong,
                        ),
                      )
                    : null,
              ),
              child: Icon(
                widget.icon,
                size: FoxyTheme.iconSizeSm,
                color: foreground,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WindowButtonState extends State<WindowButton> with WindowListener {
  var isMaximized = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingXs,
      children: [
        _WindowActionButton(
          icon: HugeIcons.strokeRoundedMinus,
          label: context.t.shared.windowButton.minimize,
          onPressed: () => windowManager.minimize(),
        ),
        _WindowActionButton(
          icon: isMaximized
              ? HugeIcons.strokeRoundedCopy01
              : HugeIcons.strokeRoundedSquare,
          label: isMaximized
              ? context.t.shared.windowButton.restore
              : context.t.shared.windowButton.maximize,
          onPressed: _toggleMaximize,
        ),
        _WindowActionButton(
          icon: HugeIcons.strokeRoundedCancel01,
          label: context.t.common.close,
          destructive: true,
          onPressed: () => windowManager.close(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    windowManager.removeListener(this);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // Maximize-state changes from other paths (system snap Win+Up,
    // taskbar actions) must sync too, or the button state drifts (a
    // re-click would perform the reverse action).
    windowManager.addListener(this);
    windowManager.isMaximized().then((value) {
      if (mounted) setState(() => isMaximized = value);
    });
  }

  @override
  void onWindowMaximize() {
    setState(() => isMaximized = true);
  }

  @override
  void onWindowUnmaximize() {
    setState(() => isMaximized = false);
  }

  void _toggleMaximize() {
    if (isMaximized) {
      windowManager.unmaximize();
    } else {
      windowManager.maximize();
    }
    // State is written back by the onWindowMaximize/onWindowUnmaximize
    // events; we no longer flip it ourselves, avoiding a race with event
    // arrival order.
  }
}
