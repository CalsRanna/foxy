import 'package:flutter/material.dart';
import 'package:foxy_ui/src/layout/foxy_header.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shared list-page shell: page header, 4-column filter bar card, and a
/// bounded content region for the table section.
class FoxyListPageLayout extends StatelessWidget {
  final String title;
  final List<Widget> filters;
  final VoidCallback onSearch;
  final VoidCallback onReset;
  final Widget child;

  const FoxyListPageLayout({
    super.key,
    required this.title,
    required this.filters,
    required this.onSearch,
    required this.onReset,
    required this.child,
  }) : assert(
         filters.length >= 1 && filters.length <= 3,
         'FoxyListPageLayout accepts 1 to 3 filter inputs.',
       );

  @override
  Widget build(BuildContext context) {
    final actions = Row(
      spacing: FoxyTheme.spacingSm,
      children: [
        ShadButton(
          onPressed: onSearch,
          size: ShadButtonSize.sm,
          height: FoxyTheme.buttonSizeLg,
          child: const Text('查询'),
        ),
        ShadButton.ghost(
          onPressed: onReset,
          size: ShadButtonSize.sm,
          height: FoxyTheme.buttonSizeLg,
          child: const Text('重置'),
        ),
      ],
    );
    final filterCard = ShadCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        spacing: FoxyTheme.spacingMd,
        children: [
          ...filters.map((filter) => Expanded(child: filter)),
          Expanded(flex: 4 - filters.length, child: actions),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: FoxyTheme.spacingMd,
        children: [
          FoxyHeader(title),
          filterCard,
          Expanded(child: child),
        ],
      ),
    );
  }
}
