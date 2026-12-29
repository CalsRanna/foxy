import 'package:flutter/widgets.dart';

/// Chinese fallbacks used when the host does not provide [FoxyUiLabels].
abstract final class FoxyUiDefaults {
  static const commonCopy = '复制';
  static const commonCreate = '新增';
  static const commonDelete = '删除';
  static const commonEdit = '编辑';
  static const commonNewRecord = '新建';
  static const commonNoData = '暂无数据';
  static const commonPaginationBack = '向前跳页';
  static const commonPaginationForward = '向后跳页';
  static const commonPaginationJump = '跳至';
  static const commonPaginationNext = '下一页';
  static const commonPaginationPage = '页';
  static const commonPaginationPrevious = '上一页';
  static const commonReset = '重置';
  static const commonResults = '共 {count:int} 条';
  static const commonSearch = '查询';
}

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
