// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_hardcoded_chinese_texts.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoHardcodedChineseTextsPageRuleTest);
    defineReflectiveTests(NoHardcodedChineseTextsViewModelRuleTest);
    defineReflectiveTests(NoHardcodedChineseTextsEntityRuleTest);
    defineReflectiveTests(NoHardcodedChineseTextsPickerRuleTest);
    defineReflectiveTests(NoHardcodedChineseTextsSharedUiRuleTest);
    defineReflectiveTests(NoHardcodedChineseTextsScopeExemptionTest);
    defineReflectiveTests(NoHardcodedChineseTextsToolScopeTest);
  });
}

const _foxyTextsStub = r'''
class FoxyTexts {
  static const chinese = FoxyTexts._();
  static const english = FoxyTexts._();
  const FoxyTexts._();
}
''';

@reflectiveTest
class NoHardcodedChineseTextsEntityRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/entity/sample_entity.dart';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_chineseReferenceInEntity_reports() async {
    const source =
        '''
$_foxyTextsStub
FoxyTexts fallback() => FoxyTexts.chinese;
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyTexts.chinese'), 'FoxyTexts.chinese'.length),
    ]);
  }
}

@reflectiveTest
class NoHardcodedChineseTextsPageRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_page.dart';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_chineseReferenceInPage_reports() async {
    const source =
        '''
$_foxyTextsStub
Object build() => FoxyTexts.chinese;
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyTexts.chinese'), 'FoxyTexts.chinese'.length),
    ]);
  }

  void test_explicitTextsParameterInPage_doesNotReport() async {
    await assertNoDiagnostics('''
$_foxyTextsStub
Object build(FoxyTexts texts) => texts;
''');
  }

  void test_prefixedChineseReferenceInPage_reports() async {
    newFile('$testPackageLibPath/texts_stub.dart', _foxyTextsStub);
    const source = '''
import 'package:test/texts_stub.dart' as i18n;

Object build() => i18n.FoxyTexts.chinese;
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf('i18n.FoxyTexts.chinese'),
        'i18n.FoxyTexts.chinese'.length,
      ),
    ]);
  }
}

@reflectiveTest
class NoHardcodedChineseTextsPickerRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/picker/sample_entity_picker_delegates.dart';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_chineseReferenceInPicker_reports() async {
    const source =
        '''
$_foxyTextsStub
Object build() => FoxyTexts.chinese;
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyTexts.chinese'), 'FoxyTexts.chinese'.length),
    ]);
  }
}

@reflectiveTest
class NoHardcodedChineseTextsScopeExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'shared/ui/foxy_text_scope.dart';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_foxyTextScopeFallback_doesNotReport() async {
    await assertNoDiagnostics('''
$_foxyTextsStub
Object fallback() => FoxyTexts.chinese;
''');
  }
}

@reflectiveTest
class NoHardcodedChineseTextsSharedUiRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'shared/ui/form/sample_field.dart';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_chineseReferenceInSharedUi_reports() async {
    const source =
        '''
$_foxyTextsStub
Object build() => FoxyTexts.chinese;
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyTexts.chinese'), 'FoxyTexts.chinese'.length),
    ]);
  }
}

@reflectiveTest
class NoHardcodedChineseTextsToolScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/agent/tool/find_foxy_feature_tool.dart';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_chineseReferenceInAgentTool_doesNotReport() async {
    await assertNoDiagnostics('''
$_foxyTextsStub
Object resolve() => FoxyTexts.chinese;
''');
  }
}

@reflectiveTest
class NoHardcodedChineseTextsViewModelRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/view_model/sample_view_model.dart';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_chineseReferenceInViewModel_reports() async {
    const source =
        '''
$_foxyTextsStub
Object load() => FoxyTexts.chinese;
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('FoxyTexts.chinese'), 'FoxyTexts.chinese'.length),
    ]);
  }
}
