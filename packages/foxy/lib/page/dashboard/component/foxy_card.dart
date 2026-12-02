import 'package:flutter/material.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Dashboard card: title + content in a [ShadCard] container.
///
/// Implemented on top of [ShadCard] so dashboard cards share the same
/// radius, borders and color tokens as every other card in the app.
///
/// The title style is intentionally owned here rather than reusing
/// [FoxyHeader]: card headings stay one tier below page titles so the
/// dashboard maintains a clear typographic hierarchy.
///
/// The [child] is passed through unpadded; call sites add their own
/// padding (dashboard components carry their own `Padding`).
class FoxyCard extends StatelessWidget {
  final Widget? title;
  final Widget child;

  const FoxyCard({super.key, this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final textStyle = TextStyle(
      color: colors.foreground,
      fontSize: FoxyFontSize.body,
      fontWeight: FontWeight.w600,
    );
    return ShadCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: DefaultTextStyle.merge(style: textStyle, child: title!),
            ),
            Divider(color: colors.border, height: 1, thickness: 1),
          ],
          child,
        ],
      ),
    );
  }
}
