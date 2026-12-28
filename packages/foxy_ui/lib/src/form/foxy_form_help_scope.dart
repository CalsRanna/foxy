import 'package:flutter/widgets.dart';

/// Structured Chinese help content rendered by [FoxyFormItem] on label hover
/// or click.
final class FoxyFormFieldHelp {
  final String title;
  final String? column;
  final String summary;
  final List<({String key, String value})> details;
  final String? footnote;

  const FoxyFormFieldHelp({
    required this.title,
    this.column,
    required this.summary,
    this.details = const [],
    this.footnote,
  });
}

/// Provides form-level field help resolution to descendant [FoxyFormItem]s
/// without coupling `foxy_ui` to application semantics tables.
class FoxyFormHelpScope extends InheritedWidget {
  final FoxyFormFieldHelp? Function(Widget child, String? fieldKey) resolve;

  const FoxyFormHelpScope({
    super.key,
    required this.resolve,
    required super.child,
  });

  @override
  bool updateShouldNotify(FoxyFormHelpScope oldWidget) =>
      resolve != oldWidget.resolve;

  static FoxyFormHelpScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<FoxyFormHelpScope>();
  }
}
