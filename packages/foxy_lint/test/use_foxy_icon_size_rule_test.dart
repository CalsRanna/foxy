// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_icon_size.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyIconSizeRuleTest);
  });
}

@reflectiveTest
class UseFoxyIconSizeRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = UseFoxyIconSize();
    super.setUp();
  }

  void test_numericIconSize_reports() async {
    await assertDiagnostics(
      r'''
class Icon {
  const Icon(Object icon, {double? size});
}
const icon = Icon(0, size: 16);
''',
      [lint(85, 2)],
    );
  }

  void test_tokenIconSize_doesNotReport() async {
    await assertNoDiagnostics(r'''
abstract final class FoxyTheme {
  static const double iconSizeMd = 16;
}
class Icon {
  const Icon(Object icon, {double? size});
}
const icon = Icon(0, size: FoxyTheme.iconSizeMd);
''');
  }
}
