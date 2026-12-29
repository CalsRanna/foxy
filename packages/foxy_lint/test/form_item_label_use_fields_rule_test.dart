// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/form_item_label_use_fields.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(FormItemLabelUseFieldsRuleTest);
  });
}

@reflectiveTest
class FormItemLabelUseFieldsRuleTest extends AnalysisRuleTest {
  static const _stubs = r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}
extension type CommonTerms<R>._(Object _) {
  String get save => 'Save';
}
extension type SampleFieldsTerms<R>._(Object _) {
  String get name => 'Name';
  String slot(String index) => 'Slot $index';
}
extension type SampleTitlesTerms<R>._(Object _) {
  String get details => 'Details';
}
extension type SampleTerms<R>._(Object _) {
  SampleFieldsTerms<R> get fields => SampleFieldsTerms._(_);
  SampleTitlesTerms<R> get titles => SampleTitlesTerms._(_);
}
extension type ModulesTerms<R>._(Object _) {
  SampleTerms<R> get sample => SampleTerms._(_);
}
class FoxyTexts {
  CommonTerms<String> get common => CommonTerms._(this);
  ModulesTerms<String> get modules => ModulesTerms._(this);
  String definition(String label) => label;
  String fieldDefinition(String label) => label;
  String metadata(String label) => label;
}
class BuildContext {
  FoxyTexts get t => FoxyTexts();
}
''';

  @override
  String get testFileName => 'feature/sample/page/sample_view.dart';

  @override
  void setUp() {
    rule = FormItemLabelUseFields();
    super.setUp();
  }

  void test_chineseOrLongLiteral_reports() async {
    const source =
        '$_stubs\n'
        r'''
Object build() => [
  const FoxyFormItem(label: '名称'),
  const FoxyFormItem(label: 'VeryLongFieldLabel'),
];
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("label: '名称'"), "label: '名称'".length),
      lint(
        source.indexOf("label: 'VeryLongFieldLabel'"),
        "label: 'VeryLongFieldLabel'".length,
      ),
    ]);
  }

  void test_definitionOrMetadataLookup_reports() async {
    const source =
        '$_stubs\n'
        r'''
Object build(BuildContext context) => [
  FoxyFormItem(label: context.t.definition('foo')),
  FoxyFormItem(label: context.t.metadata('bar')),
];
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf("label: context.t.definition('foo')"),
        "label: context.t.definition('foo')".length,
      ),
      lint(
        source.indexOf("label: context.t.metadata('bar')"),
        "label: context.t.metadata('bar')".length,
      ),
    ]);
  }

  void test_indirectHelperPassingNonFields_reports() async {
    const source =
        '$_stubs\n'
        r'''
Object _row(String label) => FoxyFormItem(label: label);
String _pick(BuildContext context) => context.t.common.save;
Object build(BuildContext context) {
  final bad = context.t.modules.sample.titles.details;
  return [
    _row(context.t.common.save),
    FoxyFormItem(label: bad),
    FoxyFormItem(label: _pick(context)),
  ];
}
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf('context.t.common.save)'),
        'context.t.common.save'.length,
      ),
      lint(source.indexOf('label: bad'), 'label: bad'.length),
      lint(
        source.indexOf('label: _pick(context)'),
        'label: _pick(context)'.length,
      ),
    ]);
  }

  void test_nonFieldsTerms_reports() async {
    const source =
        '$_stubs\n'
        r'''
Object build(BuildContext context) => [
  FoxyFormItem(label: context.t.common.save),
  FoxyFormItem(label: context.t.modules.sample.titles.details),
];
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf('label: context.t.common.save'),
        'label: context.t.common.save'.length,
      ),
      lint(
        source.indexOf('label: context.t.modules.sample.titles.details'),
        'label: context.t.modules.sample.titles.details'.length,
      ),
    ]);
  }

  void test_validFieldsAndShortAscii_doesNotReport() async {
    await assertNoDiagnostics(
      '$_stubs\n'
      r'''
Object _row(String label) => FoxyFormItem(label: label);
String _pick(BuildContext context, bool flag) =>
    flag ? context.t.modules.sample.fields.name : context.t.fieldDefinition('x');
Object build(BuildContext context, bool flag) {
  final fields = context.t.modules.sample.fields;
  return [
    FoxyFormItem(label: context.t.modules.sample.fields.name),
    FoxyFormItem(label: fields.name),
    FoxyFormItem(label: fields.slot('1')),
    FoxyFormItem(label: context.t.fieldDefinition('foo')),
    const FoxyFormItem(label: 'Base URL'),
    const FoxyFormItem(label: 'POI X'),
    _row(context.t.modules.sample.fields.name),
    FoxyFormItem(label: _pick(context, flag)),
  ];
}
''',
    );
  }
}
