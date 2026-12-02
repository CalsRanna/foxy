import 'package:flutter/material.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/view_model/workflow/dbc_export_item.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class DbcExportTableRow extends StatefulWidget {
  final DbcExportItem item;
  final ValueChanged<bool> onChanged;

  const DbcExportTableRow({
    super.key,
    required this.item,
    required this.onChanged,
  });

  @override
  State<DbcExportTableRow> createState() => _DbcExportTableRowState();
}

class _DbcExportTableRowState extends State<DbcExportTableRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final colors = ShadTheme.of(context).colorScheme;
    final failed = item.countFailed;
    final countColor = colors.mutedForeground;
    final nameColor = failed
        ? colors.mutedForeground.withValues(alpha: 0.7)
        : colors.foreground;

    final checkbox = ShadCheckbox(
      value: item.selected,
      enabled: item.canSelect,
      checkboxPadding: EdgeInsets.zero,
      onChanged: item.canSelect ? widget.onChanged : null,
    );

    final row = ColoredBox(
      color: _hovered && item.canSelect
          ? colors.accent.withValues(alpha: 0.85)
          : Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          spacing: FoxySpacing.sm,
          children: [
            checkbox,
            Expanded(
              child: Text(
                item.dbcFileName,
                textAlign: TextAlign.start,
                style: FoxyTheme.monoStyle.copyWith(
                  fontSize: FoxyFontSize.body,
                  color: nameColor,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(
              width: 96,
              child: Text(
                failed ? '—' : item.recordCountLabel,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: FoxyFontSize.small,
                  color: countColor,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (!item.canSelect) return row;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onChanged(!item.selected),
        child: row,
      ),
    );
  }
}
