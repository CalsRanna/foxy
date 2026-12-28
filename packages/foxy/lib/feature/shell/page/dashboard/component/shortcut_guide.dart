import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/feature/shell/page/dashboard/component/dashboard_card.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';

class ShortcutGuide extends StatelessWidget {
  const ShortcutGuide({super.key});

  @override
  Widget build(BuildContext context) {
    final isMac = !kIsWeb && Platform.isMacOS;

    return DashboardCard(
      title: Text(context.t.shell.shortcutGuide.quickAction),
      child: Padding(
        padding: const EdgeInsets.all(FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: FoxyTheme.spacingSm,
          children: FoxyShortcut.values
              .where((shortcut) => shortcut.showInGuide)
              .map(
                (shortcut) => _ShortcutRow(
                  label: context.t.metadata(shortcut.label),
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
    final colors = FoxyTheme.colorsOf(context);
    return Row(
      spacing: FoxyTheme.spacingSm,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeBody,
              color: colors.foreground,
            ),
          ),
        ),
        FoxyKbd(shortcut),
      ],
    );
  }
}
