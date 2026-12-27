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
