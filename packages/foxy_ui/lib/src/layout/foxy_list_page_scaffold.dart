import 'package:flutter/widgets.dart';
import 'package:foxy_ui/src/layout/foxy_header.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Keeps list actions on the table toolbar even when the table is rebuilt
/// independently or a summary sits between the header and the table.
class FoxyListPageScaffold extends InheritedWidget {
  final Widget filterButton;
  final List<Widget> conditions;

  FoxyListPageScaffold({
    super.key,
    required String title,
    required this.filterButton,
    required this.conditions,
    required Widget child,
  }) : super(
         child: Padding(
           padding: const EdgeInsets.all(FoxyTheme.spacingLg),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             spacing: FoxyTheme.spacingLg,
             children: [
               FoxyHeader(title),
               Expanded(child: child),
             ],
           ),
         ),
       );

  @override
  bool updateShouldNotify(FoxyListPageScaffold oldWidget) =>
      filterButton != oldWidget.filterButton ||
      conditions != oldWidget.conditions;

  static FoxyListPageScaffold? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FoxyListPageScaffold>();
}
