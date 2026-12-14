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
    return ShadButton.outline(
      size: ShadButtonSize.sm,
      height: FoxyTheme.buttonSizeSm,
      onPressed: () {
        final router = routerFacade ?? GetIt.instance.get<RouterFacade>();
        router.navigateToAgent(recordContext: recordContext);
      },
      child: const Text('问博学者'),
    );
  }
}
