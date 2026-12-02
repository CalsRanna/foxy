import 'package:flutter/material.dart';
import 'package:foxy_widget/src/token/foxy_font_size.dart';
import 'package:foxy_widget/src/token/foxy_spacing.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Form row: label on the left + input widget on the right.
///
/// Switches to a compact stacked layout when horizontal space is tight so
/// inputs never crush in narrow windows.
///
/// Layout only: creates no inputs and holds no Controller.
class FoxyFormItem extends StatelessWidget {
  static const _maxLabelWidth = 12;
  static const _stackBreakpoint = 220.0;

  final String? label;
  final Widget child;

  const FoxyFormItem({super.key, this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    assert(
      _labelWidth(label) <= _maxLabelWidth,
      'FoxyFormItem label must not exceed the width of 6 Chinese characters: '
      '$label',
    );
    final hasLabel = label != null && label!.isNotEmpty;
    if (!hasLabel) return child;

    final labelColor =
        ShadTheme.maybeOf(context)?.colorScheme.mutedForeground ??
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.72);
    final labelStyle = TextStyle(
      color: labelColor,
      fontSize: FoxyFontSize.small,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < _stackBreakpoint) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: FoxySpacing.xs,
            children: [
              Text(label!, style: labelStyle),
              child,
            ],
          );
        }
        return Row(
          spacing: FoxySpacing.sm,
          children: [
            SizedBox(
              width: 80,
              child: Text(label!, textAlign: TextAlign.end, style: labelStyle),
            ),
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
