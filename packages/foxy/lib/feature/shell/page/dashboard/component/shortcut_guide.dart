import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/feature/shell/page/dashboard/component/foxy_card.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ShortcutGuide extends StatelessWidget {
  const ShortcutGuide({super.key});

  @override
  Widget build(BuildContext context) {
    final isMac = !kIsWeb && Platform.isMacOS;

    return FoxyCard(
      title: const Text('快捷操作'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: FoxySpacing.sm,
          children: FoxyShortcut.values
              .where((shortcut) => shortcut.showInGuide)
              .map(
                (shortcut) => _ShortcutRow(
                  label: shortcut.label,
                  shortcut: shortcut.displayLabel(isMac: isMac),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class _ShortcutRow extends StatelessWidget {
  final String label;
  final String shortcut;

  const _ShortcutRow({required this.label, required this.shortcut});

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return Row(
      spacing: FoxySpacing.sm,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: FoxyFontSize.body,
              color: colors.foreground,
            ),
          ),
        ),
        FoxyKbd(shortcut),
      ],
    );
  }
}
