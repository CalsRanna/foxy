import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

/// Header button that opens Lorekeeper in a new blank session with the current
/// detail record attached as clearable context above the composer.
class AskAgentActionButton extends StatefulWidget {
  static final _instances = <_AskAgentActionButtonState>[];

  final AgentRecordContext recordContext;
  final RouterFacade? routerFacade;

  const AskAgentActionButton({
    super.key,
    required this.recordContext,
    this.routerFacade,
  });

  @override
  State<AskAgentActionButton> createState() => _AskAgentActionButtonState();

  /// Triggers the active visible button on the top route for the global
  /// Ask Lorekeeper keyboard shortcut.
  static bool triggerActive() {
    for (var i = _instances.length - 1; i >= 0; i--) {
      final instance = _instances[i];
      if (!instance.mounted || !instance._isVisible) continue;
      instance._openAgent();
      return true;
    }
    return false;
  }
}

class _AskAgentActionButtonState extends State<AskAgentActionButton> {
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
    final label = context.t.metadata(FoxyShortcut.askAgent.label);
    return FoxyIconButton.outline(
      icon: HugeIcons.strokeRoundedAiSparkles,
      size: FoxyIconButtonSize.sm,
      // The icon alone does not convey asking about the current record.
      // ignore: foxy_lint/no_unapproved_tooltip
      tooltip: label,
      onPressed: _openAgent,
    );
  }

  @override
  void dispose() {
    AskAgentActionButton._instances.remove(this);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    AskAgentActionButton._instances.add(this);
  }

  void _openAgent() {
    final router = widget.routerFacade ?? GetIt.instance.get<RouterFacade>();
    router.navigateToAgent(recordContext: widget.recordContext);
  }
}
