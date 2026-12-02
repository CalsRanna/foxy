// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/english_comments.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(EnglishCommentsRuleTest);
    defineReflectiveTests(EnglishCommentsGeneratedFileTest);
  });
}

@reflectiveTest
class EnglishCommentsGeneratedFileTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample.g.dart';

  @override
  void setUp() {
    rule = EnglishComments();
    super.setUp();
  }

  void test_generatedFile_doesNotReport() async {
    await assertNoDiagnostics('''
// \u4e2d\u6587\u6ce8\u91ca
const value = 1;
''');
  }
}

@reflectiveTest
class EnglishCommentsRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = EnglishComments();
    super.setUp();
  }

  void test_chineseBlockAndTrailingComments_reports() async {
    const source = '''
/// \u6587\u6863
const label = '// \u4e2d\u6587\u754c\u9762'; // \u884c\u5c3e
/* Block comment
   \u4e2d\u6587\u3002 */
// \u6587\u4ef6\u672b\u5c3e
''';
    await assertDiagnostics(source, [
      lint(0, 6),
      lint(32, 5),
      lint(38, 26),
      lint(65, 7),
    ]);
  }

  void test_englishCommentsAndChineseUiStrings_doesNotReport() async {
    await assertNoDiagnostics('''
/// English doc comment.
const label = '\u4e2d\u6587\u754c\u9762'; // Trailing English comment.
''');
  }
}
