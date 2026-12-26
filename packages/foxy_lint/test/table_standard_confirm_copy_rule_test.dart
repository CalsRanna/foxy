// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/table_standard_confirm_copy.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(TableStandardConfirmCopyRuleTest);
    defineReflectiveTests(TableStandardConfirmCopyViewTest);
  });
}

@reflectiveTest
class TableStandardConfirmCopyRuleTest extends AnalysisRuleTest {
  static const _types = '''
class FoxyDataTable<T> {
  const FoxyDataTable();
}
class FoxyContextMenu {
  static void showRecordActions({required bool busy, void Function()? onCopy, void Function()? onDelete}) {}
}
class SampleViewModel {
  void copy(int key) {}
  void destroy(int key) {}
  void removeRelation(int key) {}
}
class DialogUtil {
  static final instance = DialogUtil();
  void confirm({required String title, String? description}) {}
  void copyRecord(Object context, void Function() write) {}
  void deleteRecord(Object context, void Function() write) {}
  void confirmDelete() {}
}
''';

  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_list_page.dart';

  @override
  void setUp() {
    rule = TableStandardConfirmCopy();
    super.setUp();
  }

  void test_aliasAndTearOff_report() async {
    const source =
        '''
$_types
void build(String title) {
  const FoxyDataTable<int>();
  final dialogs = DialogUtil.instance;
  dialogs.confirm(title: title);
  final ask = DialogUtil.instance.confirm;
  ask(title: title);
}
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('confirm(title:'), 7),
      lint(source.indexOf('confirm;'), 7),
    ]);
  }

  void test_directCallsWithStandardText_report() async {
    const source =
        '''
$_types
void build() {
  const FoxyDataTable<int>();
  DialogUtil.instance.confirm(
    title: '确认删除',
    description: '确定要删除这条记录吗？此操作不可撤销。',
  );
  DialogUtil.instance.confirm(
    title: '确认复制',
    description: '确定要复制这条记录吗？',
  );
}
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('confirm(\n'), 7),
      lint(source.lastIndexOf('confirm(\n'), 7),
    ]);
  }

  void test_directRecordWrites_report() async {
    const source =
        '''
$_types
void build(SampleViewModel viewModel) {
  const FoxyDataTable<int>();
  final vm = viewModel;
  FoxyContextMenu.showRecordActions(
    busy: false,
    onCopy: () => vm.copy(12),
    onDelete: () => viewModel.destroy(12),
  );
}
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('copy(12)'), 4),
      lint(source.indexOf('destroy(12)'), 7),
    ]);
  }

  void test_helperAndWrongConfirmation_report() async {
    const source =
        '''
$_types
void remove(SampleViewModel vm) => vm.removeRelation(12);
void build(Object context, SampleViewModel vm) {
  const FoxyDataTable<int>();
  DialogUtil.instance.copyRecord(context, () => vm.destroy(12));
}
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('removeRelation(12)'), 'removeRelation'.length),
      lint(source.indexOf('destroy(12)'), 7),
    ]);
  }

  void test_menuCallbackAndFieldNames_doNotReport() async {
    await assertNoDiagnostics('''
$_types
class Row {
  final int copy;
  Row(this.copy);
}
void build(Object context, SampleViewModel vm, Row row, void Function() copy) {
  const FoxyDataTable<int>();
  void remove(int key) => DialogUtil.instance.deleteRecord(context, () => vm.destroy(key));
  FoxyContextMenu.showRecordActions(
    busy: false,
    onCopy: () => DialogUtil.instance.copyRecord(context, copy),
    onDelete: () => remove(row.copy),
  );
}
''');
  }

  void test_nonTableConfirmation_doesNotReport() async {
    await assertNoDiagnostics('''
$_types
void build() {
  DialogUtil.instance.confirm(title: 'Disconnect');
}
''');
  }

  void test_wrappersAndUnrelatedConfirm_doNotReport() async {
    await assertNoDiagnostics('''
$_types
class Other {
  void confirm() {}
  void copy() {}
  void destroy() {}
}
void build(Object context, SampleViewModel vm) {
  const FoxyDataTable<int>();
  final dialogs = DialogUtil.instance;
  dialogs.copyRecord(context, () => vm.copy(12));
  dialogs.deleteRecord(context, () => vm.destroy(12));
  dialogs.deleteRecord(context, () => vm.removeRelation(12));
  dialogs.deleteRecord(context, () => [12].forEach((key) => vm.destroy(key)));
  DialogUtil.instance.confirmDelete();
  Other().confirm();
  Other().copy();
  Other().destroy();
}
''');
  }
}

@reflectiveTest
class TableStandardConfirmCopyViewTest
    extends TableStandardConfirmCopyRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample_sub_view.dart';
}
