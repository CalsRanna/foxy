import 'package:flutter/material.dart';
import 'package:foxy/page/dashboard/component/foxy_card.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Version extends StatelessWidget {
  final String coreVersion;
  final String revision;
  final String databaseVersion;
  final String softwareVersion;

  const Version({
    super.key,
    required this.coreVersion,
    required this.revision,
    required this.databaseVersion,
    required this.softwareVersion,
  });

  @override
  Widget build(BuildContext context) {
    final rows = [
      _VersionRow(label: '核心版本', value: coreVersion),
      _VersionRow(label: '核心修订', value: revision),
      _VersionRow(label: '数据库版本', value: databaseVersion),
      _VersionRow(label: '软件版本', value: softwareVersion),
    ];
    return FoxyCard(
      title: const Text('版本信息'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: FoxySpacing.sm,
          children: rows,
        ),
      ),
    );
  }
}

class _VersionRow extends StatelessWidget {
  final String label;
  final String value;

  const _VersionRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxySpacing.xs,
      children: [
        Text(
          label,
          style: TextStyle(
            color: colors.mutedForeground,
            fontSize: FoxyFontSize.small,
          ),
        ),
        SelectableText(
          value.isEmpty ? '—' : value,
          style: FoxyTheme.monoStyle.copyWith(
            color: colors.foreground,
            fontSize: FoxyFontSize.small,
          ),
        ),
      ],
    );
  }
}
