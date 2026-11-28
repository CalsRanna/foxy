import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Uniform form-section area: title + card container.
///
/// Section titles and card spacing stay consistent across all modules:
/// 8px between title and card, 10px between field rows.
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
    final foreground = ShadTheme.maybeOf(context)?.colorScheme.foreground;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: TextStyle(
                color: foreground,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        ShadCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: children,
          ),
        ),
      ],
    );
  }
}
