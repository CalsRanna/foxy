import 'package:flutter/widgets.dart';

/// Supplied by the host so shared widgets doesn't depend on an app catalog.
class FoxyUiLabels extends InheritedWidget {
  final String Function(int) results;
  final String newRecord;
  final String search;
  final String reset;
  final String create;
  final String edit;
  final String copy;
  final String delete;
  final String noData;
  final String previous;
  final String next;
  final String back;
  final String forward;
  final String jump;
  final String page;

  const FoxyUiLabels({
    super.key,
    required super.child,
    required this.results,
    required this.newRecord,
    required this.search,
    required this.reset,
    required this.create,
    required this.edit,
    required this.copy,
    required this.delete,
    required this.noData,
    required this.previous,
    required this.next,
    required this.back,
    required this.forward,
    required this.jump,
    required this.page,
  });

  @override
  bool updateShouldNotify(FoxyUiLabels oldWidget) =>
      results != oldWidget.results ||
      newRecord != oldWidget.newRecord ||
      search != oldWidget.search ||
      reset != oldWidget.reset ||
      create != oldWidget.create ||
      edit != oldWidget.edit ||
      copy != oldWidget.copy ||
      delete != oldWidget.delete ||
      noData != oldWidget.noData ||
      previous != oldWidget.previous ||
      next != oldWidget.next ||
      back != oldWidget.back ||
      forward != oldWidget.forward ||
      jump != oldWidget.jump ||
      page != oldWidget.page;

  static FoxyUiLabels? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FoxyUiLabels>();
}
