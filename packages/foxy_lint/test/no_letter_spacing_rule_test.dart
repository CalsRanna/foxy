// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_letter_spacing.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoLetterSpacingRuleTest);
    defineReflectiveTests(NoLetterSpacingThemeExemptionTest);
  });
}

@reflectiveTest
class NoLetterSpacingRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = NoLetterSpacing();
    super.setUp();
  }

  void test_letterSpacingArguments_report() async {
    const code = r'''
class TextStyle {
  const TextStyle({double? letterSpacing});
}
const a = TextStyle(letterSpacing: 0);
const b = TextStyle(letterSpacing: 1.2);
const c = TextStyle();
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('letterSpacing: 0'), 'letterSpacing: 0'.length),
      lint(code.indexOf('letterSpacing: 1.2'), 'letterSpacing: 1.2'.length),
    ]);
  }

  void test_otherArguments_doNotReport() async {
    await assertNoDiagnostics(r'''
class TextStyle {
  const TextStyle({double? fontSize, double? wordSpacing});
}
const a = TextStyle(fontSize: 14, wordSpacing: 2);
''');
  }
}

@reflectiveTest
class NoLetterSpacingThemeExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/theme/foxy_theme.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = NoLetterSpacing();
    super.setUp();
  }

  void test_themeImplementationFile_doesNotReport() async {
    await assertNoDiagnostics(r'''
class TextStyle {
  const TextStyle({double? letterSpacing});
}
const a = TextStyle(letterSpacing: 0);
''');
  }
}
