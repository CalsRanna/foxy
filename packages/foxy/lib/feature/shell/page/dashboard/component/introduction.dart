import 'package:flutter/material.dart';
import 'package:foxy/feature/shell/page/dashboard/component/dashboard_card.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';

class Introduction extends StatelessWidget {
  const Introduction({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Text(
      context.t.shell.introduction.description,
      style: TextStyle(
        fontSize: FoxyTheme.fontSizeBody,
        height: FoxyTheme.lineHeightBody,
      ),
    );
    return DashboardCard(
      title: Text(context.t.shell.introduction.introduction),
      child: Padding(
        padding: const EdgeInsets.all(FoxyTheme.spacingLg),
        child: text,
      ),
    );
  }
}
