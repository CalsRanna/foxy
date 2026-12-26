// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_spacing.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxySpacingRuleTest);
  });
}

@reflectiveTest
class UseFoxySpacingRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = UseFoxySpacing();
    super.setUp();
  }

  void test_numericSpacingAndRunSpacing_reports() async {
    await assertDiagnostics(
      r'''
class Wrap {
  const Wrap({double spacing = 0, double runSpacing = 0});
}
const wrap = Wrap(spacing: 8, runSpacing: 16);
''',
      [lint(101, 1), lint(116, 2)],
    );
  }

  void test_tokenSpacing_doesNotReport() async {
    await assertNoDiagnostics(r'''
abstract final class FoxyTheme {
  static const double spacingSm = 8;
}
class Wrap {
  const Wrap({double spacing = 0, double runSpacing = 0});
}
const wrap = Wrap(spacing: FoxyTheme.spacingSm, runSpacing: FoxyTheme.spacingSm);
''');
  }
}
