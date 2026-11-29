import 'package:flutter/material.dart';
import 'package:foxy/view_model/workflow/dbc_export_item.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class DbcExportTableRow extends StatelessWidget {
  final DbcExportItem item;
  final ValueChanged<bool> onChanged;

  const DbcExportTableRow({
    super.key,
    required this.item,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final failed = item.countFailed;
    final countColor = colors.mutedForeground;
    final nameColor = failed
        ? colors.mutedForeground.withValues(alpha: 0.7)
        : colors.foreground;

    final checkbox = ShadCheckbox(
      value: item.selected,
      enabled: item.canSelect,
      onChanged: item.canSelect ? onChanged : null,
    );

    const padding = EdgeInsets.symmetric(horizontal: 12, vertical: 8);
    final content = Row(
      spacing: 10,
      children: [
        checkbox,
        Expanded(
          child: Text(
            item.dbcFileName,
            textAlign: TextAlign.start,
            style: TextStyle(fontSize: 13, color: nameColor),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(
          width: 96,
          child: Text(
            failed ? '—' : item.recordCountLabel,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 12,
              color: countColor,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
    return item.canSelect
        ? ShadButton.ghost(
            width: double.infinity,
            height: 0,
            expands: true,
            onPressed: () => onChanged(!item.selected),
            padding: padding,
            child: content,
          )
        : Padding(padding: padding, child: content);
  }
}
