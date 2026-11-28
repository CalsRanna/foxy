import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class FoxyHeader extends StatelessWidget {
  final String title;
  const FoxyHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    final foreground = ShadTheme.maybeOf(context)?.colorScheme.foreground;
    return Semantics(
      header: true,
      child: Text(
        title,
        style: TextStyle(
          color: foreground,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
        ),
      ),
    );
  }
}
