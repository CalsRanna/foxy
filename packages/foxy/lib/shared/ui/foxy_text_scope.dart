import 'package:flutter/widgets.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';

class FoxyTextScope extends InheritedWidget {
  final FoxyTexts texts;
  FoxyTextScope({super.key, required this.texts, required Widget child})
    : super(
        child: FoxyUiLabels(
          newRecord: texts.common.newRecord,
          search: texts.common.search,
          reset: texts.common.reset,
          create: texts.common.create,
          edit: texts.common.edit,
          copy: texts.common.copy,
          delete: texts.common.delete,
          noData: texts.common.noData,
          results: texts.common.results,
          previous: texts.common.pagination.previous,
          next: texts.common.pagination.next,
          back: texts.common.pagination.back,
          forward: texts.common.pagination.forward,
          jump: texts.common.pagination.jump,
          page: texts.common.pagination.page,
          child: child,
        ),
      );

  @override
  bool updateShouldNotify(FoxyTextScope oldWidget) => texts != oldWidget.texts;
}

extension FoxyTextContext on BuildContext {
  FoxyTexts get t =>
      dependOnInheritedWidgetOfExactType<FoxyTextScope>()?.texts ??
      FoxyTexts.chinese;
}
