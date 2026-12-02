// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_bare_shad_sonner.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoBareShadSonnerRuleTest);
  });
}

@reflectiveTest
class NoBareShadSonnerRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = NoBareShadSonner();
    super.setUp();
  }

  void test_dialogUtilSuccess_doesNotReport() async {
    await assertNoDiagnostics(r'''
class DialogUtil {
  void success(String message) {}
}
void f(DialogUtil util) => util.success('ok');
''');
  }

  void test_shadSonnerOf_reports() async {
    await assertDiagnostics(
      r'''
class ShadSonner {
  static ShadSonner of(Object context) => ShadSonner();
}
void f(Object context) {
  ShadSonner.of(context);
}
''',
      [lint(104, 22)],
    );
  }
}
