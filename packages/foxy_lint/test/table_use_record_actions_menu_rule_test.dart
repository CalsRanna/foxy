// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/table_use_record_actions_menu.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(TableUseRecordActionsMenuRuleTest);
  });
}

@reflectiveTest
class TableUseRecordActionsMenuRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_list_page.dart';

  @override
  void setUp() {
    rule = TableUseRecordActionsMenu();
    super.setUp();
  }

  void test_rawContextMenuShow_reports() async {
    await assertDiagnostics(
      r'''
class FoxyDataTable<T> {
  const FoxyDataTable();
}
class FoxyContextMenu {
  static void show() {}
}
void build() {
  const FoxyDataTable<int>();
  FoxyContextMenu.show();
}
''',
      [lint(149, 22)],
    );
  }

  void test_showRecordActionsMissingBusy_reports() async {
    const source = r'''
class FoxyDataTable<T> {
  const FoxyDataTable();
}
class FoxyContextMenu {
  static void showRecordActions({bool busy = false}) {}
}
void build() {
  const FoxyDataTable<int>();
  FoxyContextMenu.showRecordActions();
}
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('showRecordActions'), 17),
    ]);
  }

  void test_showRecordActionsWithBusy_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyDataTable<T> {
  const FoxyDataTable();
}
class FoxyContextMenu {
  static void showRecordActions({bool busy = false}) {}
}
void build() {
  const FoxyDataTable<int>();
  FoxyContextMenu.showRecordActions(busy: false);
}
''');
  }
}
