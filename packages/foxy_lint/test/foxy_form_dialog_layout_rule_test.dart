// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/foxy_form_dialog_layout.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(FoxyFormDialogLayoutRuleTest);
  });
}

@reflectiveTest
class FoxyFormDialogLayoutRuleTest extends AnalysisRuleTest {
  static const _widgets = '''
class FoxyFormRow {
  FoxyFormRow.detail({required List<Object> children});
  FoxyFormRow.dialog({required List<Object> children});
}
class Row { Row({required List<Object> children}); }
class Column { Column({required List<Object> children}); }
class Expanded { Expanded({required Object child, int flex = 1}); }
class SizedBox { const SizedBox(); }
class Spacer { Spacer(); }
class FoxyFormItem { FoxyFormItem({String? label, Object? child}); }
class FoxyNumberInput {}
class FoxyFormDialog { FoxyFormDialog({Object? child, Object? actions}); }
''';
  static const _field = "Expanded(child: FoxyFormItem(label: 'ID'))";
  static const _empty = 'Expanded(child: const SizedBox())';
  static const _four = 'Row(children: [$_field, $_field, $_field, $_field])';

  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  void setUp() {
    rule = FoxyFormDialogLayout();
    super.setUp();
  }

  void test_detailRowInDialog_reports() async {
    await _expectInvalidRow(
      "FoxyFormRow.detail(children: [FoxyFormItem(label: 'ID')])",
    );
  }

  void test_dialogBuilder_reports() async {
    const source =
        '''
$_widgets
class SampleView {
  Object build() => FoxyFormDialog(child: _buildDialogForm());
  Object _buildDialogForm() => $_four;
}
''';
    await assertDiagnostics(source, [lint(source.indexOf(_four), 3)]);
  }

  void test_dialogChild_reports() async {
    await _expectInvalidRow(_four);
  }

  void test_extractedFormFields_reports() async {
    const source =
        '''
$_widgets
class SampleFormFields {
  Object build() => $_four;
}
''';
    await assertDiagnostics(source, [lint(source.indexOf(_four), 3)]);
  }

  void test_fourColumns_reports() async {
    const field = "FoxyFormItem(label: 'ID')";
    await _expectInvalidRow(
      'FoxyFormRow.dialog(children: [$field, $field, $field, $field])',
    );
  }

  void test_fullWidthField_reports() async {
    const source =
        '''
$_widgets
final dialog = FoxyFormDialog(child: Column(children: [FoxyFormItem(label: 'ID')]));
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyFormItem(label:'), 12),
    ]);
  }

  void test_handwrittenRow_reports() async {
    await _expectInvalidRow('Row(children: [$_field, $_field])');
  }

  void test_manualSpacer_reports() async {
    await _expectInvalidRow('Row(children: [$_field, $_field, Spacer()])');
  }

  void test_nonUniformFlex_reports() async {
    await _expectInvalidRow(
      "Row(children: [Expanded(flex: 2, child: FoxyFormItem(label: 'ID')), $_field, $_empty])",
    );
  }

  void test_sharedFieldAndDynamicLabel_allowed() async {
    await assertNoDiagnostics('''
$_widgets
class Fields {
  FoxyFormItem get name => FoxyFormItem(label: 'Name');
}
class ValueListenableBuilder {
  ValueListenableBuilder({required Object Function(bool) builder});
}
class SampleDialogForm {
  Object build(Fields fields) => FoxyFormRow.dialog(children: [
    fields.name,
    ValueListenableBuilder(builder: (linked) {
      return FoxyFormItem(label: linked ? 'Link' : 'ID');
    }),
  ]);
}
''');
  }

  void test_sharedFieldOutsideGrid_reports() async {
    const source =
        '''
$_widgets
class Fields {
  FoxyFormItem get name => FoxyFormItem(label: 'Name');
}
class SampleDialogForm {
  Object build(Fields fields) => Column(children: [fields.name]);
}
''';
    await assertDiagnostics(source, [lint(source.indexOf('fields.name'), 11)]);
  }

  void test_stackedLabel_reports() async {
    await _expectInvalidRow(
      "Row(children: [Expanded(child: Column(children: ['ID', FoxyNumberInput()])), $_empty, $_empty])",
    );
  }

  void test_threeColumnsAndStandaloneDetail_allowed() async {
    await assertNoDiagnostics('''
$_widgets
class SampleDetailView {
  Object build() => $_four;
  Object dialog() => FoxyFormDialog(
    child: Column(children: [
      FoxyFormRow.dialog(children: [FoxyFormItem(label: 'ID')]),
      FoxyFormRow.dialog(children: [
        FoxyFormItem(label: 'ID'),
        FoxyFormItem(label: 'Name'),
        FoxyFormItem(label: 'Level'),
      ]),
    ]),
    actions: $_four,
  );
}
''');
  }

  void test_unlabeledField_reports() async {
    await _expectInvalidRow('FoxyFormRow.dialog(children: [FoxyFormItem()])');
  }

  Future<void> _expectInvalidRow(String row) async {
    final source = '${_widgets}final dialog = FoxyFormDialog(child: $row);';
    await assertDiagnostics(source, [
      lint(source.indexOf(row), row.indexOf('(')),
    ]);
  }
}
