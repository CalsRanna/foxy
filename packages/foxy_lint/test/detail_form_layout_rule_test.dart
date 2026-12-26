// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/detail_form_layout.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(DetailFormLayoutRuleTest);
  });
}

@reflectiveTest
class DetailFormLayoutRuleTest extends AnalysisRuleTest {
  static const _widgets = '''
class FoxyFormRow {
  FoxyFormRow.detail({required List<Object> children});
  FoxyFormRow.dialog({required List<Object> children});
}
class Row { Row({required List<Object> children}); }
class Column { Column({required List<Object> children}); }
class Expanded { Expanded({required Object child, int flex = 1}); }
class Flexible { Flexible({required Object child}); }
class ListenableBuilder { ListenableBuilder({required Object Function() builder}); }
class SizedBox { const SizedBox(); }
class Spacer {}
class Button {}
class SignalBuilder { SignalBuilder({required Object Function() builder}); }
class FoxyFormItem {}
class FoxyFormSection { FoxyFormSection({String? title, required List<Object> children}); }
class FoxyDetailFormScope { FoxyDetailFormScope({required Object child}); }
class FoxyFormDialog { FoxyFormDialog({required Object child}); }
''';
  static const _field = 'Expanded(child: FoxyFormItem())';
  static const _empty = 'Expanded(child: const SizedBox())';

  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  void setUp() {
    rule = DetailFormLayout();
    super.setUp();
  }

  void test_conditionalHelper_reports() async {
    const source =
        '''
$_widgets
class View {
  Object build() => FoxyFormSection(children: [_row(FoxyFormItem(), FoxyFormItem())]);
  Object _row(Object a, Object b, [Object? c, Object? d]) {
    return Row(children: [
      Expanded(child: a), Expanded(child: b),
      if (c != null) Expanded(child: c),
      if (d != null) Expanded(child: d),
    ]);
  }
}
''';
    await assertDiagnostics(source, [lint(source.indexOf('Row(children:'), 3)]);
  }

  void test_detailRowBuildersAndDynamicFields_allowed() async {
    await assertNoDiagnostics('''
$_widgets
Object build(List<Object> fields) {
  final item = ListenableBuilder(builder: () => FoxyFormItem());
  final pair = [item, ListenableBuilder(builder: () => FoxyFormItem())];
  return FoxyFormSection(children: [
    FoxyFormRow.detail(children: [item, ListenableBuilder(builder: () => FoxyFormItem())]),
    FoxyFormRow.detail(children: [...pair, ...pair]),
    FoxyFormRow.detail(children: [
      ...pair, item, if (fields.isEmpty) item, if (fields.isNotEmpty) item,
    ]),
    FoxyFormRow.detail(children: [for (final field in fields) field]),
  ]);
}
''');
  }

  void test_detailRowDynamicLists_allowed() async {
    await assertNoDiagnostics('''
$_widgets
List<Object> fields(bool show) {
  if (show) return [FoxyFormItem()];
  return [];
}
Object build(bool show) {
  final items = <Object>[];
  items.add(FoxyFormItem());
  return FoxyFormSection(children: [
    FoxyFormRow.detail(children: items),
    FoxyFormRow.detail(children: [...items]),
    if (show) FoxyFormRow.detail(children: fields(show)),
  ]);
}
''');
  }

  void test_detailRowHiddenLayout_reports() async {
    const source =
        '''
$_widgets
Object build() {
  final Object item = $_field;
  final fields = [item];
  return FoxyFormSection(children: [
    FoxyFormRow.detail(children: fields),
    FoxyFormRow.detail(children: [$_field]),
    FoxyFormRow.detail(children: [Flexible(child: FoxyFormItem())]),
    FoxyFormRow.detail(children: [Spacer()]),
    FoxyFormRow.detail(children: [const SizedBox()]),
  ]);
}
''';
    await assertDiagnostics(source, [
      for (final row in 'FoxyFormRow.detail(children:'.allMatches(source))
        lint(row.start, 'FoxyFormRow.detail'.length),
    ]);
  }

  void test_detailRowInvalidWidths_report() async {
    const source =
        '''
$_widgets
final fields = [FoxyFormItem(), FoxyFormItem(), FoxyFormItem(), FoxyFormItem()];
Object build(bool show) => FoxyFormSection(children: [
  FoxyFormRow.detail(children: []),
  FoxyFormRow.detail(children: [...fields, FoxyFormItem()]),
  FoxyFormRow.detail(children: [...[...fields], FoxyFormItem()]),
  FoxyFormRow.detail(children: [...fields, if (show) FoxyFormItem() else Button()]),
  FoxyFormRow.detail(children: [...fields, show ? FoxyFormItem() : Button()]),
]);
''';
    await assertDiagnostics(source, [
      for (final row in 'FoxyFormRow.detail(children:'.allMatches(source))
        lint(row.start, 'FoxyFormRow.detail'.length),
    ]);
  }

  void test_detailRowsWithOneOrFourFields_allowed() async {
    await assertNoDiagnostics('''
$_widgets
class View {
  Object _field() => FoxyFormItem();
  Object build() {
    final input = FoxyFormItem();
    final rows = [
      FoxyFormRow.detail(children: [input, _field(), _field(), _field()]),
      FoxyFormRow.detail(children: [input]),
    ];
    return FoxyDetailFormScope(child: FoxyFormSection(children: rows));
  }
}
''');
  }

  void test_dialogAndActions_allowed() async {
    await assertNoDiagnostics('''
$_widgets
final dialog = FoxyFormDialog(child: FoxyFormSection(children: [
  Row(children: [$_field, $_field, $_empty]),
]));
final actions = FoxyDetailFormScope(child: Row(children: [Expanded(child: Button()), Button()]));
final outside = Row(children: [$_field, $_field]);
''');
  }

  void test_dialogRowInDetail_reports() async {
    const row = 'FoxyFormRow.dialog(children: [FoxyFormItem()])';
    const source = '${_widgets}final form = FoxyFormSection(children: [$row]);';
    await assertDiagnostics(source, [
      lint(source.indexOf(row), 'FoxyFormRow.dialog'.length),
    ]);
  }

  void test_dynamicChildren_reports() async {
    const source =
        '''
$_widgets
Object build(List<Object> cells) =>
    FoxyFormSection(children: [Row(children: cells)]);
''';
    await assertDiagnostics(source, [lint(source.indexOf('Row(children:'), 3)]);
  }

  void test_extraColumn_reports() async {
    const row =
        'FoxyFormRow.detail(children: [FoxyFormItem(), FoxyFormItem(), '
        'FoxyFormItem(), FoxyFormItem(), FoxyFormItem()])';
    const source = '${_widgets}final form = FoxyFormSection(children: [$row]);';
    await assertDiagnostics(source, [
      lint(source.indexOf(row), 'FoxyFormRow.detail'.length),
    ]);
  }

  void test_fullWidthField_reports() async {
    const source =
        '''
$_widgets
final form = FoxyDetailFormScope(child: Column(children: [FoxyFormItem()]));
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyFormItem()'), 12),
    ]);
  }

  void test_handwrittenEqualCells_reports() async {
    await _expectInvalidRow('$_field, $_field, $_field, $_field');
  }

  void test_legacySectionTitle_reports() async {
    const source =
        '''
$_widgets
final form = FoxyDetailFormScope(
  child: FoxyFormSection(title: '\u57fa\u7840\u4fe1\u606f', children: []),
);
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("'\u57fa\u7840\u4fe1\u606f'"), 6),
    ]);
  }

  void test_localRows_reports() async {
    const source =
        '''
$_widgets
Object build() {
  final rows = [Row(children: [$_field, $_field])];
  return FoxyFormSection(children: rows);
}
''';
    await assertDiagnostics(source, [lint(source.indexOf('Row(children:'), 3)]);
  }

  void test_manualPlaceholder_reports() async {
    const row = 'FoxyFormRow.detail(children: [FoxyFormItem(), $_empty])';
    const source = '${_widgets}final form = FoxyFormSection(children: [$row]);';
    await assertDiagnostics(source, [
      lint(source.indexOf(row), 'FoxyFormRow.detail'.length),
    ]);
  }

  void test_missingCells_reports() async {
    await _expectInvalidRow('$_field, $_field');
  }

  void test_spanningCell_reports() async {
    await _expectInvalidRow(
      'Expanded(flex: 2, child: FoxyFormItem()), $_field, $_field, $_empty',
    );
  }

  void test_spreadCannotHideMissingCells_reports() async {
    await _expectInvalidRow('...[$_field, $_field]');
  }

  void test_standardSectionTitle_allowed() async {
    await assertNoDiagnostics('''
$_widgets
final form = FoxyDetailFormScope(
  child: FoxyFormSection(title: '\u57fa\u672c\u4fe1\u606f', children: []),
);
''');
  }

  void test_topLevelRowInBuilder_reports() async {
    const source =
        '''
$_widgets
Object fields() => Row(children: [$_field, $_field]);
final form = FoxyDetailFormScope(child: SignalBuilder(builder: () => fields()));
''';
    await assertDiagnostics(source, [lint(source.indexOf('Row(children:'), 3)]);
  }

  Future<void> _expectInvalidRow(String cells) async {
    final source =
        '''
$_widgets
final form = FoxyFormSection(children: [Row(children: [$cells])]);
''';
    await assertDiagnostics(source, [lint(source.indexOf('Row(children:'), 3)]);
  }
}
