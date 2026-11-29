import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foxy/page/dashboard/component/foxy_card.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ShortcutGuide extends StatelessWidget {
  const ShortcutGuide({super.key});

  @override
  Widget build(BuildContext context) {
    final isMac = !kIsWeb && Platform.isMacOS;
    final mod = isMac ? '⌘' : 'Ctrl+';

    return FoxyCard(
      title: const Text('快捷操作'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            _ShortcutRow(label: '快速跳转模块', shortcut: '${mod}K'),
            _ShortcutRow(label: '展开/收起侧栏', shortcut: '${mod}B'),
            _ShortcutRow(label: '保存当前表单', shortcut: '${mod}S'),
            _ShortcutRow(
              label: '一键导出 DBC + MPQ',
              shortcut: isMac ? '⌘⇧E' : 'Ctrl+Shift+E',
            ),
            _ShortcutRow(label: '打开设置', shortcut: '$mod,'),
          ],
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
      spacing: 8,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 12.5, color: colors.foreground),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: colors.muted,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: colors.border),
          ),
          child: Text(
            shortcut,
            style: FoxyTheme.monoStyle.copyWith(
              fontSize: 11,
              color: colors.mutedForeground,
            ),
          ),
        ),
      ],
    );
  }
}
