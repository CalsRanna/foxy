import 'package:flutter/material.dart';
import 'package:foxy/feature/shell/page/dashboard/component/dashboard_card.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';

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
      _VersionRow(
        label: context.t.shell.version.coreVersion,
        value: coreVersion,
      ),
      _VersionRow(label: context.t.shell.version.coreRevision, value: revision),
      _VersionRow(
        label: context.t.shell.version.databaseVersion,
        value: databaseVersion,
      ),
      _VersionRow(
        label: context.t.shell.version.softwareVersion,
        value: softwareVersion,
      ),
    ];
    return DashboardCard(
      title: Text(context.t.shell.version.versionInformation),
      child: Padding(
        padding: const EdgeInsets.all(FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: FoxyTheme.spacingSm,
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
    final colors = FoxyTheme.colorsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingXs,
      children: [
        Text(
          label,
          style: TextStyle(
            color: colors.mutedForeground,
            fontSize: FoxyTheme.fontSizeSmall,
          ),
        ),
        SelectableText(
          value.isEmpty ? '—' : value,
          style: TextStyle(
            color: colors.foreground,
            fontSize: FoxyTheme.fontSizeSmall,
          ),
        ),
      ],
    );
  }
}
