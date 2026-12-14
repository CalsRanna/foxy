import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/integrity/model/where_used_models.dart';
import 'package:foxy/feature/integrity/page/where_used_sheet.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Lightweight header button that opens [WhereUsedSheet] for persisted records
/// whose table has incoming foreign-key edges in [ReferenceGraph].
class WhereUsedActionButton extends StatelessWidget {
  final String table;
  final String? column;
  final int? id;
  final String? recordKey;
  final String? recordName;
  final ReferenceGraph? graph;

  const WhereUsedActionButton({
    super.key,
    required this.table,
    required this.id,
    this.column,
    this.recordKey,
    this.recordName,
    this.graph,
  });

  @override
  Widget build(BuildContext context) {
    final targetId = id;
    if (targetId == null || targetId <= 0) return const SizedBox.shrink();

    final referenceGraph = graph ?? GetIt.instance.get<ReferenceGraph>();
    if (!referenceGraph.hasIncomingReferences(table, targetColumn: column)) {
      return const SizedBox.shrink();
    }

    final displayKey = recordKey ?? '#$targetId';
    const tooltip = '查看引用此记录的位置';
    return ShadTooltip(
      builder: (_) => const Text(tooltip),
      child: ShadButton.outline(
        width: FoxyTheme.buttonSizeSm,
        height: FoxyTheme.buttonSizeSm,
        padding: EdgeInsets.zero,
        onPressed: () => WhereUsedSheet.show(
          context,
          target: WhereUsedTarget(
            table: table,
            column: column,
            id: targetId,
            recordKey: displayKey,
            displayName: recordName,
          ),
        ),
        child: const Icon(
          LucideIcons.link,
          size: FoxyTheme.iconSizeSm,
          semanticLabel: tooltip,
        ),
      ),
    );
  }
}
