import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxy_ui/src/form/foxy_form_help_scope.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Form row: label on the left + input widget on the right.
///
/// Switches to a compact stacked layout when horizontal space is tight so
/// inputs never crush in narrow windows.
///
/// Layout only: creates no inputs and holds no Controller. When [help] is
/// provided (directly or through an enclosing [FoxyFormHelpScope]), the label
/// renders a subtle dotted underline and opens a semantic help popover on
/// hover or click.
class FoxyFormItem extends StatelessWidget {
  /// Minimum cell width for a label and input to fit side by side.
  static const minInlineWidth = 210.0;

  static const _maxLabelWidth = 12;

  final String? label;
  final String? fieldKey;
  final FoxyFormFieldHelp? help;
  final Widget child;

  const FoxyFormItem({
    super.key,
    this.label,
    this.fieldKey,
    this.help,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    assert(
      _labelWidth(label) <= _maxLabelWidth,
      'FoxyFormItem label must not exceed the width of 6 Chinese characters: '
      '$label',
    );
    final hasLabel = label != null && label!.isNotEmpty;
    if (!hasLabel) return child;

    final effectiveHelp =
        help ?? FoxyFormHelpScope.maybeOf(context)?.resolve(child, fieldKey);
    final labelColor = FoxyTheme.colorsOf(context).mutedForeground;
    final labelStyle = TextStyle(
      color: labelColor,
      fontSize: FoxyTheme.fontSizeSmall,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < minInlineWidth) {
          final labelWidget = effectiveHelp == null
              ? Text(label!, style: labelStyle)
              : _FoxyFieldHelpLabel(
                  label: label!,
                  style: labelStyle,
                  alignEnd: false,
                  help: effectiveHelp,
                );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingXs,
            children: [labelWidget, child],
          );
        }
        final labelWidget = effectiveHelp == null
            ? Text(label!, textAlign: TextAlign.end, style: labelStyle)
            : _FoxyFieldHelpLabel(
                label: label!,
                style: labelStyle,
                alignEnd: true,
                help: effectiveHelp,
              );
        return Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            SizedBox(width: 80, child: labelWidget),
            Expanded(child: child),
          ],
        );
      },
    );
  }

  static bool _isWhitespace(int rune) {
    return rune == 0x20 || rune == 0x09 || rune == 0x0A || rune == 0x0D;
  }

  static bool _isWideCharacter(int rune) {
    return (rune >= 0x3400 && rune <= 0x4DBF) ||
        (rune >= 0x4E00 && rune <= 0x9FFF) ||
        (rune >= 0xF900 && rune <= 0xFAFF) ||
        (rune >= 0x20000 && rune <= 0x2FA1F) ||
        (rune >= 0x3000 && rune <= 0x303F) ||
        (rune >= 0xFF01 && rune <= 0xFF60);
  }

  static int _labelWidth(String? label) {
    if (label == null) return 0;
    return label.runes.fold(0, (width, rune) {
      if (_isWhitespace(rune)) return width;
      return width + (_isWideCharacter(rune) ? 2 : 1);
    });
  }
}

class _FoxyDottedUnderlinePainter extends CustomPainter {
  final Color color;

  const _FoxyDottedUnderlinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dotWidth = 1.5;
    const gap = 2.5;
    final y = size.height - 0.5;
    for (double x = 0; x < size.width; x += dotWidth + gap) {
      final end = (x + dotWidth).clamp(0.0, size.width);
      canvas.drawLine(Offset(x, y), Offset(end, y), paint);
    }
  }

  @override
  bool shouldRepaint(_FoxyDottedUnderlinePainter oldDelegate) =>
      color != oldDelegate.color;
}

class _FoxyFieldHelpCard extends StatelessWidget {
  final FoxyFormFieldHelp help;

  const _FoxyFieldHelpCard({required this.help});

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final baseStyle = ShadTheme.of(context).textTheme.small.copyWith(
      color: colors.foreground,
      fontSize: FoxyTheme.fontSizeSmall,
      fontWeight: FoxyTheme.fontWeightRegular,
      height: FoxyTheme.lineHeightCompact,
    );
    return DefaultTextStyle(
      style: baseStyle,
      textAlign: TextAlign.start,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 280),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingSm,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: FoxyTheme.spacingSm,
              children: [
                Flexible(
                  child: Text(
                    help.title,
                    textAlign: TextAlign.start,
                    style: baseStyle.copyWith(
                      fontWeight: FoxyTheme.fontWeightSemibold,
                    ),
                  ),
                ),
                if (help.column != null && help.column!.isNotEmpty)
                  Text(
                    help.column!,
                    textAlign: TextAlign.start,
                    style: baseStyle.copyWith(
                      color: colors.mutedForeground,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
              ],
            ),
            Text(
              help.summary,
              textAlign: TextAlign.start,
              style: baseStyle.copyWith(height: FoxyTheme.lineHeightBody),
            ),
            if (help.details.isNotEmpty)
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: FoxyTheme.spacingXs,
                children: [
                  for (final entry in help.details)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(minWidth: 32),
                          child: Text(
                            entry.key,
                            textAlign: TextAlign.start,
                            style: baseStyle.copyWith(
                              color: colors.primary,
                              fontWeight: FoxyTheme.fontWeightSemibold,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            entry.value,
                            textAlign: TextAlign.start,
                            style: baseStyle,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            if (help.footnote != null && help.footnote!.isNotEmpty)
              Text(
                help.footnote!,
                textAlign: TextAlign.start,
                style: baseStyle.copyWith(color: colors.mutedForeground),
              ),
          ],
        ),
      ),
    );
  }
}

class _FoxyFieldHelpLabel extends StatefulWidget {
  final String label;
  final TextStyle style;
  final bool alignEnd;
  final FoxyFormFieldHelp help;

  const _FoxyFieldHelpLabel({
    required this.label,
    required this.style,
    required this.alignEnd,
    required this.help,
  });

  @override
  State<_FoxyFieldHelpLabel> createState() => _FoxyFieldHelpLabelState();
}

class _FoxyFieldHelpLabelState extends State<_FoxyFieldHelpLabel> {
  static const _hoverShowDelay = FoxyTheme.motionNormal;
  static const _hoverHideDelay = FoxyTheme.motionFast;

  final _controller = ShadPopoverController();
  Timer? _showTimer;
  Timer? _hideTimer;
  var _labelHovered = false;
  var _popoverHovered = false;
  var _pinned = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final active = _labelHovered || _popoverHovered || _pinned;
    final textColor = active ? colors.foreground : widget.style.color;
    final underlineColor = active
        ? colors.primary
        : colors.mutedForeground.withValues(alpha: FoxyTheme.alphaMuted);

    final labelChip = MouseRegion(
      cursor: SystemMouseCursors.help,
      onEnter: (_) => _onLabelEnter(),
      onExit: (_) => _onLabelExit(),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _onTap,
        child: CustomPaint(
          painter: _FoxyDottedUnderlinePainter(color: underlineColor),
          child: Text(
            widget.label,
            textAlign: widget.alignEnd ? TextAlign.end : TextAlign.start,
            style: widget.style.copyWith(color: textColor),
          ),
        ),
      ),
    );

    final popover = ShadPopover(
      controller: _controller,
      closeOnTapOutside: true,
      anchor: const ShadAnchorAuto(offset: Offset(0, FoxyTheme.spacingXs)),
      padding: const EdgeInsets.all(FoxyTheme.spacingMd),
      decoration: ShadDecoration(
        color: colors.popover,
        border: ShadBorder.all(
          color: colors.border,
          radius: BorderRadius.circular(FoxyTheme.radiusMd),
        ),
        shadows: FoxyTheme.elevatedShadow(colors),
      ),
      popover: (_) => MouseRegion(
        onEnter: (_) => _onPopoverEnter(),
        onExit: (_) => _onPopoverExit(),
        child: _FoxyFieldHelpCard(help: widget.help),
      ),
      child: labelChip,
    );

    if (!widget.alignEnd) return popover;
    return Align(alignment: Alignment.centerRight, child: popover);
  }

  @override
  void dispose() {
    _showTimer?.cancel();
    _hideTimer?.cancel();
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onControllerChanged);
  }

  void _onControllerChanged() {
    if (!_controller.isOpen && _pinned) {
      setState(() => _pinned = false);
    }
  }

  void _onLabelEnter() {
    _hideTimer?.cancel();
    if (!_labelHovered) setState(() => _labelHovered = true);
    if (_controller.isOpen) return;
    _showTimer?.cancel();
    _showTimer = Timer(_hoverShowDelay, () {
      if (!mounted || !_labelHovered) return;
      _controller.show();
    });
  }

  void _onLabelExit() {
    _showTimer?.cancel();
    if (_labelHovered) setState(() => _labelHovered = false);
    _scheduleHoverHide();
  }

  void _onPopoverEnter() {
    _hideTimer?.cancel();
    if (!_popoverHovered) setState(() => _popoverHovered = true);
  }

  void _onPopoverExit() {
    if (_popoverHovered) setState(() => _popoverHovered = false);
    _scheduleHoverHide();
  }

  void _onTap() {
    _showTimer?.cancel();
    _hideTimer?.cancel();
    if (_pinned && _controller.isOpen) {
      setState(() => _pinned = false);
      _controller.hide();
      return;
    }
    setState(() => _pinned = true);
    _controller.show();
  }

  void _scheduleHoverHide() {
    if (_pinned) return;
    _hideTimer?.cancel();
    _hideTimer = Timer(_hoverHideDelay, () {
      if (!mounted || _pinned || _labelHovered || _popoverHovered) return;
      _controller.hide();
    });
  }
}
