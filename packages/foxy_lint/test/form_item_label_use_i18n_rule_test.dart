// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/form_item_label_use_i18n.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(FormItemLabelUseI18nRuleTest);
  });
}

@reflectiveTest
class FormItemLabelUseI18nRuleTest extends AnalysisRuleTest {
  static const _stubs = r'''
class FoxyFormItem {
  const FoxyFormItem({String? label, Object? child});
}
class FoxyMessage {
  final String? literal;
  const FoxyMessage.literal(String this.literal);
  const FoxyMessage.of(String id) : literal = null;
}
class FoxyMetadataMessages {
  static const FoxyMessage guid = FoxyMessage.of('guid');
}
class CommonTerms<R> {
  String get save => 'Save';
}
class SampleFieldsTerms<R> {
  String get name => 'Name';
  String slot(String index) => 'Slot $index';
}
class SampleTerms<R> {
  SampleFieldsTerms<R> get fields => SampleFieldsTerms<R>();
}
class ModulesTerms<R> {
  SampleTerms<R> get sample => SampleTerms<R>();
}
class FoxyTexts {
  CommonTerms<String> get common => CommonTerms<String>();
  ModulesTerms<String> get modules => ModulesTerms<String>();
  String resolve(FoxyMessage message) => message.literal ?? '';
  String resolveOr(FoxyMessage? message, String fallback) =>
      message == null ? fallback : resolve(message);
}
class BuildContext {
  FoxyTexts get t => FoxyTexts();
}
''';

  @override
  String get testFileName => 'feature/sample/page/sample_view.dart';

  @override
  void setUp() {
    rule = FormItemLabelUseI18n();
    super.setUp();
  }

  void test_conditionalBothBranchesI18n_doesNotReport() async {
    await assertNoDiagnostics(
      '$_stubs\n'
      r'''
Object build(BuildContext context, bool flag) => FoxyFormItem(
  label: flag ? context.t.common.save : context.t.modules.sample.fields.name,
);
''',
    );
  }

  void test_conditionalBranchLiteral_reports() async {
    final source =
        '$_stubs\n'
        r'''
Object build(BuildContext context, bool flag) => FoxyFormItem(
  label: flag ? context.t.common.save : 'GUID',
);
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf("label: flag ? context.t.common.save : 'GUID'"),
        "label: flag ? context.t.common.save : 'GUID'".length,
      ),
    ]);
  }

  void test_helperAndParameterTracing_doNotReport() async {
    await assertNoDiagnostics(
      '$_stubs\n'
      r'''
Object _row(String label) => FoxyFormItem(label: label);
String _pick(BuildContext context) => context.t.common.save;
String _pickResolved(BuildContext context, FoxyMessage message) =>
    context.t.resolve(message);
Object build(BuildContext context) {
  return [
    FoxyFormItem(label: _pick(context)),
    FoxyFormItem(label: _pickResolved(context, FoxyMetadataMessages.guid)),
    _row(context.t.modules.sample.fields.name),
    _row(context.t.modules.sample.fields.slot('1')),
  ];
}
''',
    );
  }

  void test_i18nLabelForms_doNotReport() async {
    await assertNoDiagnostics(
      '$_stubs\n'
      r'''
Object build(BuildContext context) => [
  FoxyFormItem(label: context.t.common.save),
  FoxyFormItem(label: context.t.modules.sample.fields.name),
  FoxyFormItem(label: context.t.modules.sample.fields.slot('1')),
  FoxyFormItem(label: context.t.resolve(FoxyMetadataMessages.guid)),
  FoxyFormItem(label: context.t.resolve(const FoxyMessage.of('guid'))),
  FoxyFormItem(label: context.t.resolveOr(FoxyMetadataMessages.guid, '')),
  FoxyFormItem(label: null),
  FoxyFormItem(child: Object()),
];
''',
    );
  }

  void test_literalMessageInResolve_reports() async {
    final source =
        '$_stubs\n'
        r'''
Object build() {
  final msg = FoxyMessage.literal('GUID');
  return [
    FoxyFormItem(label: context.t.resolve(FoxyMessage.literal('ID'))),
    FoxyFormItem(label: context.t.resolve(msg)),
  ];
}
BuildContext context = BuildContext();
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf("label: context.t.resolve(FoxyMessage.literal('ID'))"),
        "label: context.t.resolve(FoxyMessage.literal('ID'))".length,
      ),
      lint(
        source.indexOf('label: context.t.resolve(msg)'),
        'label: context.t.resolve(msg)'.length,
      ),
    ]);
  }

  void test_literalMessageThroughParameter_reports() async {
    final source =
        '$_stubs\n'
        r'''
String _label(BuildContext context, FoxyMessage message) =>
    context.t.resolve(message);
Object build(BuildContext context) => FoxyFormItem(
  label: _label(context, FoxyMessage.literal('ID')),
);
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf("FoxyMessage.literal('ID')"),
        "FoxyMessage.literal('ID')".length,
      ),
    ]);
  }

  void test_literalThroughHelperReturn_reports() async {
    final source =
        '$_stubs\n'
        r'''
String _label() => 'GUID';
Object build() => FoxyFormItem(label: _label());
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('label: _label()'), 'label: _label()'.length),
    ]);
  }

  void test_literalThroughParameter_reports() async {
    final source =
        '$_stubs\n'
        r'''
Object _row(String label) => FoxyFormItem(label: label);
Object build() => _row('ID');
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("'ID'"), "'ID'".length),
    ]);
  }

  void test_literalThroughVariable_reports() async {
    final source =
        '$_stubs\n'
        r'''
Object build() {
  final bad = 'GUID';
  return [FoxyFormItem(label: bad)];
}
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('label: bad'), 'label: bad'.length),
    ]);
  }

  void test_localVariableInitializerTracing_doesNotReport() async {
    await assertNoDiagnostics(
      '$_stubs\n'
      r'''
Object build(BuildContext context) {
  final label = context.t.common.save;
  return [FoxyFormItem(label: label)];
}
''',
    );
  }

  void test_stringLiterals_report() async {
    final source =
        '$_stubs\n'
        r'''
Object build() => [
  const FoxyFormItem(label: 'GUID'),
  const FoxyFormItem(label: 'ID'),
  const FoxyFormItem(label: 'Base URL'),
];
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("label: 'GUID'"), "label: 'GUID'".length),
      lint(source.indexOf("label: 'ID'"), "label: 'ID'".length),
      lint(source.indexOf("label: 'Base URL'"), "label: 'Base URL'".length),
    ]);
  }

  void test_switchAllBranchesI18n_doesNotReport() async {
    await assertNoDiagnostics(
      '$_stubs\n'
      r'''
Object build(BuildContext context, int value) => FoxyFormItem(
  label: switch (value) {
    0 => context.t.common.save,
    _ => context.t.modules.sample.fields.name,
  },
);
''',
    );
  }

  void test_switchBranchLiteral_reports() async {
    final source =
        '$_stubs\n'
        r'''
Object build(BuildContext context, int value) => FoxyFormItem(
  label: switch (value) {
    0 => 'ID',
    _ => context.t.common.save,
  },
);
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf('label: switch (value)'),
        '''label: switch (value) {
    0 => 'ID',
    _ => context.t.common.save,
  }'''
            .length,
      ),
    ]);
  }
}
