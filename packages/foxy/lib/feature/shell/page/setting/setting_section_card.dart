import 'package:flutter/material.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class SettingGroup extends StatelessWidget {
  final String? title;
  final List<Widget> children;

  const SettingGroup({super.key, this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final divider = Divider(
      height: 1,
      thickness: 1,
      color: theme.colorScheme.border,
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
                  fontSize: FoxyFontSize.body,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.foreground,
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
    final theme = ShadTheme.of(context);
    final header = Row(
      spacing: FoxySpacing.md,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxySpacing.xs,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
              Text(
                description,
                style: theme.textTheme.muted.copyWith(
                  color: theme.colorScheme.mutedForeground,
                  fontSize: FoxyFontSize.small,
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
      spacing: FoxySpacing.md,
      children: [header, content!],
    );
  }
}
