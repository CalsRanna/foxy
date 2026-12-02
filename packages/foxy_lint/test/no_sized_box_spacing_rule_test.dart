// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_sized_box_spacing.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoSizedBoxSpacingRuleTest);
  });
}

@reflectiveTest
class NoSizedBoxSpacingRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = NoSizedBoxSpacing();
    super.setUp();
  }

  void test_childOrEmptyOrBothAxes_doesNotReport() async {
    await assertNoDiagnostics(r'''
class SizedBox {
  const SizedBox({double? width, double? height, Object? child});
}
const a = SizedBox();
const b = SizedBox(width: 16, height: 16);
const c = SizedBox(width: 120, child: 0);
''');
  }

  void test_singleAxisNumericSizedBox_reports() async {
    await assertDiagnostics(
      r'''
class SizedBox {
  const SizedBox({double? width, double? height, Object? child});
}
const a = SizedBox(width: 8);
const b = SizedBox(height: 16);
''',
      [lint(95, 18), lint(125, 20)],
    );
  }
}
