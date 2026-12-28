import 'package:flutter/material.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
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
    final colors = FoxyTheme.colorsOf(context);
    final failed = item.countFailed;
    final countColor = colors.mutedForeground;
    final nameColor = failed
        ? colors.mutedForeground.withValues(alpha: FoxyTheme.alphaStrong)
        : colors.foreground;

    final checkbox = ShadCheckbox(
      icon: FoxyTheme.checkboxIcon(context),
      value: item.selected,
      enabled: item.canSelect,
      checkboxPadding: EdgeInsets.zero,
      onChanged: item.canSelect ? widget.onChanged : null,
    );

    final row = ColoredBox(
      color: _hovered && item.canSelect
          ? colors.accent.withValues(alpha: FoxyTheme.alphaStrong)
          : FoxyTheme.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: FoxyTheme.spacingMd,
          vertical: FoxyTheme.spacingSm,
        ),
        child: Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            checkbox,
            Expanded(
              child: Text(
                item.dbcFileName,
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeBody,
                  color: nameColor,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(
              width: 96,
              child: Text(
                failed ? '—' : item.countLabel(context.t),
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeSmall,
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
