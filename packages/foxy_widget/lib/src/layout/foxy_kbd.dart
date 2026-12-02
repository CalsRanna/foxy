import 'package:flutter/material.dart';
import 'package:foxy_widget/src/token/foxy_font_size.dart';
import 'package:foxy_widget/src/token/foxy_radius.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Compact keyboard-shortcut badge with monospace typography.
class FoxyKbd extends StatelessWidget {
  static const _monospaceFallback = [
    'SF Mono',
    'Menlo',
    'Consolas',
    'monospace',
    'Microsoft YaHei UI',
  ];

  final String label;

  const FoxyKbd(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    final shadColors = ShadTheme.maybeOf(context)?.colorScheme;
    final materialColors = Theme.of(context).colorScheme;
    final background = shadColors?.muted ?? materialColors.surfaceContainer;
    final border =
        shadColors?.border ?? materialColors.outline.withValues(alpha: 0.35);
    final foreground =
        shadColors?.mutedForeground ??
        materialColors.onSurface.withValues(alpha: 0.65);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(FoxyRadius.sm),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'monospace',
          fontFamilyFallback: _monospaceFallback,
          fontFeatures: const [FontFeature.tabularFigures()],
          fontSize: FoxyFontSize.small,
          fontWeight: FontWeight.w500,
          color: foreground,
          height: 1.2,
        ),
      ),
    );
  }
}
