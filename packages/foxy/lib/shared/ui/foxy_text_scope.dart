import 'package:flutter/widgets.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';

class FoxyTextScope extends InheritedWidget {
  static final _uiStrings = Expando<FoxyUiStrings>('FoxyUiStrings');

  final FoxyTexts texts;

  FoxyTextScope({super.key, required this.texts, required Widget child})
    : super(
        child: FoxyUiLabels(data: _stringsFor(texts), child: child),
      );

  @override
  bool updateShouldNotify(FoxyTextScope oldWidget) => texts != oldWidget.texts;

  static FoxyUiStrings _stringsFor(FoxyTexts texts) {
    return _uiStrings[texts] ??= FoxyUiStrings(
      back: texts.common.pagination.back,
      copy: texts.common.copy,
      create: texts.common.create,
      delete: texts.common.delete,
      edit: texts.common.edit,
      forward: texts.common.pagination.forward,
      jump: texts.common.pagination.jump,
      newRecord: texts.common.newRecord,
      next: texts.common.pagination.next,
      noData: texts.common.noData,
      page: texts.common.pagination.page,
      previous: texts.common.pagination.previous,
      reset: texts.common.reset,
      results: texts.common.results,
      search: texts.common.search,
    );
  }
}

extension FoxyTextContext on BuildContext {
  FoxyTexts get t =>
      dependOnInheritedWidgetOfExactType<FoxyTextScope>()?.texts ??
      FoxyTexts.chinese;
}
