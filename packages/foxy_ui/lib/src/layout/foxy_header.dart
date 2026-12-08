import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

class FoxyHeader extends StatelessWidget {
  final String title;
  const FoxyHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    final foreground = FoxyTheme.colorsOf(context).foreground;
    return Semantics(
      header: true,
      child: Text(
        title,
        style: TextStyle(
          color: foreground,
          fontSize: FoxyTheme.fontSizeTitle,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
        ),
      ),
    );
  }
}
