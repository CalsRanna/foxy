import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Uniform form-section area: title + card container.
///
/// Section titles and card spacing stay consistent across all modules:
/// 8px between title and card, 8px between field rows.
class FoxyFormSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const FoxyFormSection({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final mutedForeground = FoxyTheme.colorsOf(context).mutedForeground;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingSm,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: FoxyTheme.spacingXs),
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: TextStyle(
                color: mutedForeground,
                fontSize: FoxyTheme.fontSizeSmall,
                fontWeight: FoxyTheme.fontWeightMedium,
              ),
            ),
          ),
        ),
        ShadCard(
          padding: const EdgeInsets.all(FoxyTheme.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingSm,
            children: children,
          ),
        ),
      ],
    );
  }
}
