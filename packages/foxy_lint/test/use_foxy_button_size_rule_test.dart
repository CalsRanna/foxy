// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_button_size.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyButtonSizeRuleTest);
  });
}

@reflectiveTest
class UseFoxyButtonSizeRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = UseFoxyButtonSize();
    super.setUp();
  }

  void test_numericButtonSizes_report() async {
    await assertDiagnostics(
      r'''
class ShadButton {
  const ShadButton({double? width, double? height});
  const ShadButton.ghost({double? width, double? height});
}
const a = ShadButton(height: 38);
const b = ShadButton.ghost(width: 28, height: 28);
''',
      [lint(162, 2), lint(201, 2), lint(213, 2)],
    );
  }

  void test_themeTokensAndInfinity_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyTheme {
  static const double buttonSizeLg = 36;
  static const double buttonSizeSm = 28;
}
class ShadButton {
  const ShadButton({double? width, double? height});
  const ShadButton.ghost({double? width, double? height});
}
const a = ShadButton(width: double.infinity, height: FoxyTheme.buttonSizeLg);
const b = ShadButton.ghost(width: FoxyTheme.buttonSizeSm, height: FoxyTheme.buttonSizeSm);
''');
  }

  void test_zeroSentinel_doesNotReport() async {
    await assertNoDiagnostics(r'''
class ShadButton {
  const ShadButton({double? width, double? height});
  const ShadButton.ghost({double? width, double? height});
}
const a = ShadButton(width: double.infinity, height: 0);
const b = ShadButton.ghost(height: 0.0);
''');
  }
}
