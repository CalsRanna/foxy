import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Header button that opens Lorekeeper in a new blank session with the current
/// detail record attached as clearable context above the composer.
class AskAgentActionButton extends StatelessWidget {
  final AgentRecordContext recordContext;
  final RouterFacade? routerFacade;

  const AskAgentActionButton({
    super.key,
    required this.recordContext,
    this.routerFacade,
  });

  @override
  Widget build(BuildContext context) {
    const tooltip = '向博学者询问此记录';
    return ShadTooltip(
      builder: (_) => const Text(tooltip),
      child: ShadButton.outline(
        width: FoxyTheme.buttonSizeSm,
        height: FoxyTheme.buttonSizeSm,
        padding: EdgeInsets.zero,
        onPressed: () {
          final router = routerFacade ?? GetIt.instance.get<RouterFacade>();
          router.navigateToAgent(recordContext: recordContext);
        },
        child: const Icon(
          LucideIcons.astroid,
          size: FoxyTheme.iconSizeSm,
          semanticLabel: tooltip,
        ),
      ),
    );
  }
}
