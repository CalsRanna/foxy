// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
part of 'foxy_ui_labels.dart';

/// Supplied by the host so shared widgets do not depend on an app catalog.
class FoxyUiLabels extends InheritedWidget {
  final String back;
  final String copy;
  final String create;
  final String delete;
  final String edit;
  final String forward;
  final String jump;
  final String newRecord;
  final String next;
  final String noData;
  final String page;
  final String previous;
  final String reset;
  final String Function(int) results;
  final String search;

  const FoxyUiLabels({
    super.key,
    required super.child,
    required this.back,
    required this.copy,
    required this.create,
    required this.delete,
    required this.edit,
    required this.forward,
    required this.jump,
    required this.newRecord,
    required this.next,
    required this.noData,
    required this.page,
    required this.previous,
    required this.reset,
    required this.results,
    required this.search,
  });

  @override
  bool updateShouldNotify(FoxyUiLabels oldWidget) =>
      back != oldWidget.back ||
      copy != oldWidget.copy ||
      create != oldWidget.create ||
      delete != oldWidget.delete ||
      edit != oldWidget.edit ||
      forward != oldWidget.forward ||
      jump != oldWidget.jump ||
      newRecord != oldWidget.newRecord ||
      next != oldWidget.next ||
      noData != oldWidget.noData ||
      page != oldWidget.page ||
      previous != oldWidget.previous ||
      reset != oldWidget.reset ||
      results != oldWidget.results ||
      search != oldWidget.search;

  static FoxyUiLabels? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FoxyUiLabels>();
}
