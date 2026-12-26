// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_font_size.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyFontSizeRuleTest);
  });
}

@reflectiveTest
class UseFoxyFontSizeRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = UseFoxyFontSize();
    super.setUp();
  }

  void test_conditionalNumericLiteral_reports() async {
    await assertDiagnostics(
      r'''
class TextStyle {
  const TextStyle({double? fontSize});
}
TextStyle build(bool big) => TextStyle(fontSize: big ? 20 : 14);
''',
      [lint(114, 2), lint(119, 2)],
    );
  }

  void test_numericLiteral_reports() async {
    await assertDiagnostics(
      r'''
class TextStyle {
  const TextStyle({double? fontSize});
}
const style = TextStyle(fontSize: 14);
''',
      [lint(93, 2)],
    );
  }

  void test_tokenConstant_doesNotReport() async {
    await assertNoDiagnostics(r'''
abstract final class FoxyTheme {
  static const double fontSizeBody = 14;
}
class TextStyle {
  const TextStyle({double? fontSize});
}
const style = TextStyle(fontSize: FoxyTheme.fontSizeBody);
''');
  }
}
