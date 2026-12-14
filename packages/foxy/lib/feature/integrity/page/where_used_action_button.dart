import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/integrity/model/where_used_models.dart';
import 'package:foxy/feature/integrity/page/where_used_sheet.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Lightweight header button that opens [WhereUsedSheet] for persisted records
/// whose table has incoming foreign-key edges in [ReferenceGraph].
class WhereUsedActionButton extends StatefulWidget {
  static final _instances = <_WhereUsedActionButtonState>[];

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
  State<WhereUsedActionButton> createState() => _WhereUsedActionButtonState();

  /// Triggers the active visible button on the top route for the global
  /// Where Used keyboard shortcut.
  static bool triggerActive() {
    for (var i = _instances.length - 1; i >= 0; i--) {
      final instance = _instances[i];
      if (!instance.mounted || !instance._isVisible || !instance._canTrigger) {
        continue;
      }
      instance._openSheet();
      return true;
    }
    return false;
  }
}

class _WhereUsedActionButtonState extends State<WhereUsedActionButton> {
  bool get _canTrigger {
    final targetId = widget.id;
    if (targetId == null || targetId <= 0) return false;
    final referenceGraph = widget.graph ?? GetIt.instance.get<ReferenceGraph>();
    return referenceGraph.hasIncomingReferences(
      widget.table,
      targetColumn: widget.column,
    );
  }

  bool get _isVisible {
    if (ModalRoute.of(context)?.isCurrent != true) return false;
    var hidden = false;
    context.visitAncestorElements((element) {
      final ancestor = element.widget;
      if (ancestor is Offstage && ancestor.offstage) {
        hidden = true;
        return false;
      }
      return true;
    });
    return !hidden;
  }

  @override
  Widget build(BuildContext context) {
    if (!_canTrigger) return const SizedBox.shrink();

    final label = FoxyShortcut.whereUsed.label;
    return ShadTooltip(
      builder: (_) => Text(label),
      child: ShadButton.outline(
        width: FoxyTheme.buttonSizeSm,
        height: FoxyTheme.buttonSizeSm,
        padding: EdgeInsets.zero,
        onPressed: _openSheet,
        child: Icon(
          LucideIcons.link,
          size: FoxyTheme.iconSizeSm,
          semanticLabel: label,
        ),
      ),
    );
  }

  @override
  void dispose() {
    WhereUsedActionButton._instances.remove(this);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WhereUsedActionButton._instances.add(this);
  }

  void _openSheet() {
    final targetId = widget.id;
    if (targetId == null || targetId <= 0) return;
    final displayKey = widget.recordKey ?? '#$targetId';
    WhereUsedSheet.show(
      context,
      target: WhereUsedTarget(
        table: widget.table,
        column: widget.column,
        id: targetId,
        recordKey: displayKey,
        displayName: widget.recordName,
      ),
    );
  }
}
