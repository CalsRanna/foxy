import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Compact keyboard-shortcut badge.
class FoxyKbd extends StatelessWidget {
  final String label;

  const FoxyKbd(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final background = colors.muted;
    final border = colors.border;
    final foreground = colors.mutedForeground;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: FoxyTheme.fontSizeSmall,
          fontWeight: FontWeight.w500,
          color: foreground,
          height: 1.2,
        ),
      ),
    );
  }
}
