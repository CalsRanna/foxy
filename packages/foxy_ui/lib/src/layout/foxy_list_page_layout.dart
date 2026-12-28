import 'package:flutter/material.dart';
import 'package:foxy_ui/src/button/foxy_button.dart';
import 'package:foxy_ui/src/foxy_ui_defaults.dart';
import 'package:foxy_ui/src/foxy_ui_labels.dart';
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
         filters.length >= 1 && filters.length <= 6,
         'FoxyListPageLayout accepts 1 to 6 filter inputs.',
       );

  @override
  Widget build(BuildContext context) {
    final actions = Row(
      spacing: FoxyTheme.spacingSm,
      children: [
        FoxyButton(
          onPressed: onSearch,
          child: Text(
            FoxyUiLabels.maybeOf(context)?.search ??
                FoxyUiDefaults.commonSearch,
          ),
        ),
        FoxyButton.ghost(
          onPressed: onReset,
          child: Text(
            FoxyUiLabels.maybeOf(context)?.reset ?? FoxyUiDefaults.commonReset,
          ),
        ),
      ],
    );
    final lastRow = filters.length > 3 ? filters.sublist(3) : filters;
    final filterCard = ShadCard(
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxyTheme.spacingSm,
        children: [
          if (filters.length > 3)
            Row(
              spacing: FoxyTheme.spacingLg,
              children: [
                for (final filter in filters.take(3)) Expanded(child: filter),
                const Spacer(),
              ],
            ),
          Row(
            spacing: FoxyTheme.spacingLg,
            children: [
              for (final filter in lastRow) Expanded(child: filter),
              Expanded(flex: 4 - lastRow.length, child: actions),
            ],
          ),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: FoxyTheme.spacingLg,
        children: [
          FoxyHeader(title),
          filterCard,
          Expanded(child: child),
        ],
      ),
    );
  }
}
