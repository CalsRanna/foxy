// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_font_weight.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyFontWeightRuleTest);
    defineReflectiveTests(UseFoxyFontWeightThemeExemptionTest);
  });
}

@reflectiveTest
class UseFoxyFontWeightRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = UseFoxyFontWeight();
    super.setUp();
  }

  void test_fontWeightValuesAndConditional_report() async {
    const code = r'''
class FontWeight {
  const FontWeight._();
  static const w400 = FontWeight._();
  static const w500 = FontWeight._();
  static const w600 = FontWeight._();
}
abstract final class FoxyTheme {
  static const FontWeight fontWeightRegular = FontWeight.w400;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightSemibold = FontWeight.w600;
}
class TextStyle {
  const TextStyle({FontWeight? fontWeight});
}
Object build(bool strong) {
  const a = TextStyle(fontWeight: FontWeight.w600);
  final b = TextStyle(
    fontWeight: strong ? FontWeight.w500 : FoxyTheme.fontWeightMedium,
  );
  return (a, b);
}
''';
    await assertDiagnostics(code, [
      lint(
        code.indexOf('fontWeight: FontWeight.w600') + 'fontWeight: '.length,
        'FontWeight.w600'.length,
      ),
      lint(
        code.indexOf('? FontWeight.w500') + '? '.length,
        'FontWeight.w500'.length,
      ),
    ]);
  }

  void test_tokensAndNonFontWeightArguments_doNotReport() async {
    await assertNoDiagnostics(r'''
abstract final class FoxyTheme {
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightSemibold = FontWeight.w600;
}
class FontWeight {
  const FontWeight._();
  static const w500 = FontWeight._();
  static const w600 = FontWeight._();
  static const bold = FontWeight._();
}
class TextStyle {
  const TextStyle({FontWeight? fontWeight, double weight = 1});
}
const a = TextStyle(fontWeight: FoxyTheme.fontWeightSemibold);
const b = TextStyle(fontWeight: null);
const c = TextStyle(weight: 2);
const d = FontWeight.bold;
''');
  }
}

@reflectiveTest
class UseFoxyFontWeightThemeExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/theme/foxy_theme.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = UseFoxyFontWeight();
    super.setUp();
  }

  void test_themeImplementationFile_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FontWeight {
  const FontWeight._();
  static const w600 = FontWeight._();
}
class TextStyle {
  const TextStyle({FontWeight? fontWeight});
}
const a = TextStyle(fontWeight: FontWeight.w600);
''');
  }
}
