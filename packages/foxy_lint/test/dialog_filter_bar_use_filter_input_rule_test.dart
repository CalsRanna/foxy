// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/dialog_filter_bar_use_filter_input.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(DialogFilterBarUseFilterInputRuleTest);
  });
}

@reflectiveTest
class DialogFilterBarUseFilterInputRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'shared/ui/picker/sample_picker.dart';

  @override
  void setUp() {
    rule = DialogFilterBarUseFilterInput();
    super.setUp();
  }

  void test_filterBarWithFilterInputList_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyDialog {
  const FoxyDialog({Object? child});
  static Object filterBar({required List<Object> fields}) => fields;
  static Object filterInput({required void Function() onSubmitted}) =>
      onSubmitted;
}
class FoxyDataTable<T> {
  const FoxyDataTable();
}
Object build() {
  const FoxyDataTable<int>();
  return FoxyDialog(
    child: FoxyDialog.filterBar(
      fields: [FoxyDialog.filterInput(onSubmitted: () {})],
    ),
  );
}
''');
  }

  void test_filterBarWithMappedFilterInput_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyDialog {
  const FoxyDialog({Object? child});
  static Object filterBar({required List<Object> fields}) => fields;
  static Object filterInput({required void Function() onSubmitted}) =>
      onSubmitted;
}
class FoxyDataTable<T> {
  const FoxyDataTable();
}
Object build(List<int> items) {
  const FoxyDataTable<int>();
  return FoxyDialog(
    child: FoxyDialog.filterBar(
      fields: items
          .map((_) => FoxyDialog.filterInput(onSubmitted: () {}))
          .toList(),
    ),
  );
}
''');
  }

  void test_filterBarWithRawInput_reports() async {
    const source = r'''
class FoxyDialog {
  static Object filterBar({required List<Object> fields}) => fields;
}
class ShadInput {
  const ShadInput();
}
Object build() => FoxyDialog.filterBar(fields: [const ShadInput()]);
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('const ShadInput()'), 17),
    ]);
  }

  void test_pickerDialogWithoutFilterBar_reports() async {
    const source = r'''
class FoxyDialog {
  const FoxyDialog({Object? child});
}
class FoxyDataTable<T> {
  const FoxyDataTable();
}
Object build() => const FoxyDialog(child: FoxyDataTable<int>());
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyDialog(child:'), 10),
    ]);
  }
}
