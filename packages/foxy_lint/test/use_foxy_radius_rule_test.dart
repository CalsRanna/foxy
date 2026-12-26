// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_radius.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyRadiusRuleTest);
  });
}

@reflectiveTest
class UseFoxyRadiusRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = UseFoxyRadius();
    super.setUp();
  }

  void test_numericCircularRadius_reports() async {
    await assertDiagnostics(
      r'''
class Radius {
  const Radius.circular(double radius);
}
class BorderRadius {
  BorderRadius.circular(double radius);
}
const a = Radius.circular(8);
final b = BorderRadius.circular(4);
''',
      [lint(146, 1), lint(182, 1)],
    );
  }

  void test_tokenRadius_doesNotReport() async {
    await assertNoDiagnostics(r'''
abstract final class FoxyTheme {
  static const double radiusMd = 8;
}
class Radius {
  const Radius.circular(double radius);
}
const a = Radius.circular(FoxyTheme.radiusMd);
''');
  }
}
