import 'package:flutter/widgets.dart';

/// Ambient scope supplying localized UI strings to shared `foxy_ui` widgets
/// without coupling `foxy_ui` to an application i18n catalog.
class FoxyUiLabels extends InheritedWidget {
  final FoxyUiStrings data;

  const FoxyUiLabels({super.key, required this.data, required super.child});

  @override
  bool updateShouldNotify(FoxyUiLabels oldWidget) => data != oldWidget.data;

  static FoxyUiStrings of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FoxyUiLabels>()?.data ??
      FoxyUiStrings.fallback;
}

/// Immutable bundle of localized UI strings consumed by `foxy_ui` widgets.
///
/// Falls back to [FoxyUiStrings.fallback] (Chinese) when widgets are rendered
/// outside a host [FoxyUiLabels] scope.
@immutable
final class FoxyUiStrings {
  static const fallback = FoxyUiStrings(
    back: '向前跳页',
    copy: '复制',
    create: '新增',
    delete: '删除',
    edit: '编辑',
    forward: '向后跳页',
    jump: '跳至',
    newRecord: '新建',
    next: '下一页',
    noData: '暂无数据',
    page: '页',
    previous: '上一页',
    reset: '重置',
    results: _defaultResults,
    search: '查询',
  );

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

  const FoxyUiStrings({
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
  int get hashCode => Object.hash(
    back,
    copy,
    create,
    delete,
    edit,
    forward,
    jump,
    newRecord,
    next,
    noData,
    page,
    previous,
    reset,
    results,
    search,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FoxyUiStrings &&
        back == other.back &&
        copy == other.copy &&
        create == other.create &&
        delete == other.delete &&
        edit == other.edit &&
        forward == other.forward &&
        jump == other.jump &&
        newRecord == other.newRecord &&
        next == other.next &&
        noData == other.noData &&
        page == other.page &&
        previous == other.previous &&
        reset == other.reset &&
        results == other.results &&
        search == other.search;
  }

  static String _defaultResults(int count) => '共 $count 条';
}
