// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/picker_field_requires_meaning.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(PickerFieldRequiresMeaningRuleTest);
  });
}

@reflectiveTest
class PickerFieldRequiresMeaningRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_view.dart';

  @override
  void setUp() {
    rule = PickerFieldRequiresMeaning();
    super.setUp();
  }

  void test_annotatedEntityFieldWithDynamicOptions_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyFieldMeaning {
  const FoxyFieldMeaning.enumValues(String label, {required Map<int, String> values});
}
class FoxyEnumPicker<T> {
  const FoxyEnumPicker({required Object controller, required Map<int, String> options});
}
class SampleEntity {
  @FoxyFieldMeaning.enumValues('Type', values: {0: 'A'})
  final int kind;
  const SampleEntity(this.kind);
}
class SampleViewModel {
  SampleEntity? entity;
  final Object kindController = Object();
}
Map<int, String> dynamicOptions() => {0: 'A'};
Object build(SampleViewModel viewModel) => FoxyEnumPicker<int>(
  controller: viewModel.kindController,
  options: dynamicOptions(),
);
''');
  }

  void test_constFlagsOnLinkedRowWithoutAnnotation_reports() async {
    const source = r'''
class FoxyFlagPicker {
  const FoxyFlagPicker({required Object controller, required List<int> flags});
}
class SampleEntity {
  final int mask;
  const SampleEntity(this.mask);
}
class SampleViewModel {
  final items = <SampleEntity>[];
  final Object maskController = Object();
}
class Form {
  final viewModel = SampleViewModel();
}
const kFlags = [1, 2];
Object build(Form form) => FoxyFlagPicker(
  controller: form.viewModel.maskController,
  flags: kFlags,
);
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('FoxyFlagPicker'), 'FoxyFlagPicker'.length),
    ]);
  }

  void test_constOptionsInViewWithoutAnnotation_reports() async {
    const source = r'''
class FoxyEnumPicker<T> {
  const FoxyEnumPicker({required Object controller, required Map<int, String> options});
}
class SampleEntity {
  final int kind;
  const SampleEntity(this.kind);
}
class SampleViewModel {
  SampleEntity? entity;
  final Object kindController = Object();
}
const kOptions = <int, String>{0: 'A'};
Object build(SampleViewModel viewModel) => FoxyEnumPicker<int>(
  controller: viewModel.kindController,
  options: kOptions,
);
''';
    await assertDiagnostics(source, [
      lint(
        source.lastIndexOf('FoxyEnumPicker<int>'),
        'FoxyEnumPicker<int>'.length,
      ),
    ]);
  }

  void test_entityPickersCheckOnlyDefiniteTargets() async {
    const source = r'''
class FoxyFullEntity {
  final String table;
  const FoxyFullEntity({required this.table});
}
class FoxyFullField {
  final String name;
  final bool key;
  const FoxyFullField(this.name, {required this.key});
}
class FoxyFieldMeaning {
  final String? referenceTable;
  final String? referenceColumn;
  const FoxyFieldMeaning.reference(this.referenceTable, this.referenceColumn);
  const FoxyFieldMeaning.conditional() : referenceTable = null, referenceColumn = null;
  const FoxyFieldMeaning.enumValues() : referenceTable = null, referenceColumn = null;
}
class FoxyEntityPicker<T> {
  const FoxyEntityPicker({required Object controller});
}
class FoxySignedEntityPicker {
  const FoxySignedEntityPicker({required Object controller});
}
@FoxyFullEntity(table: 'foxy.dbc_item')
class TargetEntity {
  @FoxyFullField('ID', key: true)
  final int id = 0;
}
class BriefTargetEntity {}
class SampleEntity {
  @FoxyFieldMeaning.reference('foxy.dbc_item', 'ID')
  final int valid = 0;
  @FoxyFieldMeaning.reference('item_template', 'ID')
  final int wrongTable = 0;
  @FoxyFieldMeaning.reference('foxy.dbc_item', 'entry')
  final int wrongColumn = 0;
  @FoxyFieldMeaning.conditional()
  final int variable = 0;
  @FoxyFieldMeaning.enumValues()
  final int enumeration = 0;
  final int missing = 0;
}
class VM {
  SampleEntity? entity;
  final validController = 0;
  final wrongTableController = 0;
  final wrongColumnController = 0;
  final variableController = 0;
  final enumerationController = 0;
  final missingController = 0;
}
List<Object> build(VM vm) => [
  FoxyEntityPicker<BriefTargetEntity>(controller: vm.validController),
  FoxyEntityPicker<BriefTargetEntity>(controller: vm.wrongTableController),
  FoxyEntityPicker<BriefTargetEntity>(controller: vm.wrongColumnController),
  FoxyEntityPicker<BriefTargetEntity>(controller: vm.variableController),
  FoxyEntityPicker<BriefTargetEntity>(controller: vm.enumerationController),
  FoxyEntityPicker<BriefTargetEntity>(controller: vm.missingController),
  FoxySignedEntityPicker(controller: vm.variableController),
  FoxySignedEntityPicker(controller: vm.validController),
  FoxySignedEntityPicker(controller: vm.missingController),
];
''';
    const picker = 'FoxyEntityPicker<BriefTargetEntity>';
    const signed = 'FoxySignedEntityPicker';
    await assertDiagnostics(source, [
      for (final field in [
        'wrongTable',
        'wrongColumn',
        'enumeration',
        'missing',
      ])
        lint(
          source.indexOf('$picker(controller: vm.${field}Controller'),
          picker.length,
        ),
      for (final field in ['valid', 'missing'])
        lint(
          source.indexOf('$signed(controller: vm.${field}Controller'),
          signed.length,
        ),
    ]);
  }

  void test_literalColumnResolvesControllerAlias_reports() async {
    const source = r'''
class FoxyFullField {
  final String name;
  const FoxyFullField(this.name);
}
class FoxyFlagPicker {
  const FoxyFlagPicker({required Object controller, required String placeholder});
}
class SampleEntity {
  @FoxyFullField('SchoolMask')
  final int schoolMask;
  const SampleEntity(this.schoolMask);
}
class SampleViewModel {
  SampleEntity? entity;
  final Object schoolMaskFlagController = Object();
}
Object build(SampleViewModel vm) => FoxyFlagPicker(
  controller: vm.schoolMaskFlagController,
  placeholder: 'SchoolMask',
);
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('FoxyFlagPicker('), 'FoxyFlagPicker'.length),
    ]);
  }

  void test_nonConstOptionsWithoutAnnotation_reports() async {
    const source = r'''
class FoxyEnumPicker<T> {
  const FoxyEnumPicker({required Object controller, required Map<int, String> options});
}
class SampleEntity {
  final int kind;
  const SampleEntity(this.kind);
}
class SampleViewModel {
  SampleEntity? entity;
  final Object kindController = Object();
}
Map<int, String> dynamicOptions() => {0: 'A'};
Object build(SampleViewModel viewModel) => FoxyEnumPicker<int>(
  controller: viewModel.kindController,
  options: dynamicOptions(),
);
''';
    await assertDiagnostics(source, [
      lint(
        source.lastIndexOf('FoxyEnumPicker<int>'),
        'FoxyEnumPicker<int>'.length,
      ),
    ]);
  }

  void test_uiOnlyControllerNotOnEntity_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyEnumPicker<T> {
  const FoxyEnumPicker({required Object controller, required Map<int, String> options});
}
class SampleEntity {
  final int id;
  const SampleEntity(this.id);
}
class SampleViewModel {
  SampleEntity? entity;
  final Object modeController = Object();
}
Map<int, String> dynamicOptions() => {0: 'A'};
Object build(SampleViewModel viewModel) => FoxyEnumPicker<int>(
  controller: viewModel.modeController,
  options: dynamicOptions(),
);
''');
  }
}
