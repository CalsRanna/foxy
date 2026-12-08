import 'package:flutter/material.dart';
import 'package:foxy_ui/foxy_ui.dart';

class SettingGroup extends StatelessWidget {
  final String? title;
  final List<Widget> children;

  const SettingGroup({super.key, this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final divider = Divider(
      height: 1,
      thickness: 1,
      color: theme.colors.border,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title case final title?)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeBody,
                  fontWeight: FontWeight.w600,
                  color: theme.colors.foreground,
                ),
              ),
            ),
          ),
        divider,
        ...children.expand(
          (child) => [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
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
      spacing: FoxyTheme.spacingMd,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingXs,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
              Text(
                description,
                style: theme.textTheme.muted.copyWith(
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
      spacing: FoxyTheme.spacingMd,
      children: [header, content!],
    );
  }
}
