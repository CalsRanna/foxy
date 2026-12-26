import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Keeps the width of every field stable even on an incomplete row.
class FoxyFormRow extends StatelessWidget {
  final List<Widget> children;
  final CrossAxisAlignment crossAxisAlignment;
  final int _columns;

  const FoxyFormRow.detail({
    super.key,
    required this.children,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  }) : _columns = 4,
       assert(children.length >= 1 && children.length <= 4);

  const FoxyFormRow.dialog({super.key, required this.children})
    : _columns = 3,
      crossAxisAlignment = CrossAxisAlignment.center,
      assert(children.length >= 1 && children.length <= 3);

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: FoxyTheme.spacingSm,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        for (final field in children) Expanded(child: field),
        for (var i = children.length; i < _columns; i++)
          const Expanded(child: SizedBox()),
      ],
    );
  }
}
