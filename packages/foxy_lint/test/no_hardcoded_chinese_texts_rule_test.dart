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
    defineReflectiveTests(NoHardcodedChineseTextsFoxyUiRuleTest);
    defineReflectiveTests(NoHardcodedChineseTextsFoxyUiFallbackExemptionTest);
    defineReflectiveTests(NoHardcodedChineseTextsFoxyGameRuleTest);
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
class NoHardcodedChineseTextsFoxyGameRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/asset/sample_extractor.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_game';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_chineseSeparatorInFoxyGame_reports() async {
    const source = r'''
const separator = '、';
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("'、'"), "'、'".length),
    ]);
  }

  void test_englishSeparatorInFoxyGame_doesNotReport() async {
    await assertNoDiagnostics(r'''
const separator = ', ';
''');
  }
}

@reflectiveTest
class NoHardcodedChineseTextsFoxyUiFallbackExemptionTest
    extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/foxy_ui_labels.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_foxyUiLabelsFallback_doesNotReport() async {
    await assertNoDiagnostics(r'''
const fallback = '暂无数据';
''');
  }
}

@reflectiveTest
class NoHardcodedChineseTextsFoxyUiRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/button/foxy_button.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = NoHardcodedChineseTexts();
    super.setUp();
  }

  void test_chineseLiteralInFoxyUi_reports() async {
    const source = r'''
const label = '确定';
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("'确定'"), "'确定'".length),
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

  void test_chineseStringLiteralInPage_reports() async {
    const source = r'''
String build() => '保存';
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("'保存'"), "'保存'".length),
    ]);
  }

  void test_cjkPunctuationInInterpolation_reports() async {
    const source = r'''
String format(String a, String b) => '$a（$b）';
''';
    await assertDiagnostics(source, [
      lint(source.indexOf(r"'$a（$b）'"), r"'$a（$b）'".length),
    ]);
  }

  void test_cjkSeparatorLiteralInPage_reports() async {
    const source = r'''
const separator = '、';
''';
    await assertDiagnostics(source, [
      lint(source.indexOf("'、'"), "'、'".length),
    ]);
  }

  void test_englishStringLiteralInPage_doesNotReport() async {
    await assertNoDiagnostics(r'''
String format(String a, String b) => '$a ($b)';
''');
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
String label() => '生物模板';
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
