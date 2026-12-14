import 'package:flutter/material.dart';
import 'package:foxy_ui/foxy_ui.dart';

class SettingGroup extends StatelessWidget {
  final String? title;
  final List<Widget> children;

  const SettingGroup({super.key, this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    const divider = Divider(height: 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title case final title?)
          Padding(
            padding: const EdgeInsets.only(bottom: FoxyTheme.spacingMd),
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeSmall,
                  fontWeight: FoxyTheme.fontWeightMedium,
                  color: theme.colors.mutedForeground,
                ),
              ),
            ),
          ),
        divider,
        ...children.expand(
          (child) => [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: FoxyTheme.spacingLg,
              ),
              child: child,
            ),
            divider,
          ],
        ),
      ],
    );
  }
}

class SettingItem extends StatelessWidget {
  final String title;
  final String description;
  final Widget? trailing;
  final Widget? content;

  const SettingItem({
    super.key,
    required this.title,
    required this.description,
    this.trailing,
    this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final header = Row(
      spacing: FoxyTheme.spacingLg,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingXs,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FoxyTheme.fontWeightMedium),
              ),
              Text(
                description,
                style: TextStyle(
                  color: theme.colors.mutedForeground,
                  fontSize: FoxyTheme.fontSizeSmall,
                ),
              ),
            ],
          ),
        ),
        ?trailing,
      ],
    );
    if (content == null) return header;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingLg,
      children: [header, content!],
    );
  }
}
