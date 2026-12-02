// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_bare_shad_dialog.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoBareShadDialogRuleTest);
  });
}

@reflectiveTest
class NoBareShadDialogRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = NoBareShadDialog();
    super.setUp();
  }

  void test_bareShadDialog_reports() async {
    await assertDiagnostics(
      r'''
class ShadDialog {
  const ShadDialog();
}
const d = ShadDialog();
''',
      [lint(53, 10)],
    );
  }

  void test_foxyDialog_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyDialog {
  const FoxyDialog();
}
const d = FoxyDialog();
''');
  }
}
