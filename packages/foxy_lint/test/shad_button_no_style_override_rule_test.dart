// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/shad_button_no_style_override.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(ShadButtonNoStyleOverrideExemptionTest);
    defineReflectiveTests(ShadButtonNoStyleOverrideRuleTest);
  });
}

@reflectiveTest
class ShadButtonNoStyleOverrideExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/button/foxy_icon_button.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = ShadButtonNoStyleOverride();
    super.setUp();
  }

  void test_foxyIconButtonImplementation_doesNotReport() async {
    await assertNoDiagnostics(r'''
class EdgeInsets { static const zero = EdgeInsets(); const EdgeInsets(); }
class ShadButton {
  const ShadButton.raw({EdgeInsets? padding});
}
const a = ShadButton.raw(padding: EdgeInsets.zero);
''');
  }
}

@reflectiveTest
class ShadButtonNoStyleOverrideRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = ShadButtonNoStyleOverride();
    super.setUp();
  }

  void test_hoverBackgroundAndPaddingOverrides_report() async {
    const code = r'''
class EdgeInsets {
  static const zero = EdgeInsets();
  const EdgeInsets();
  const EdgeInsets.symmetric({double horizontal = 0});
}
class ShadButton {
  const ShadButton.ghost({Object? hoverBackgroundColor, EdgeInsets? padding});
}
const a = ShadButton.ghost(hoverBackgroundColor: 0, padding: EdgeInsets.zero);
const b = ShadButton.ghost(padding: EdgeInsets.symmetric(horizontal: 12));
''';
    await assertDiagnostics(code, [
      lint(
        code.indexOf('hoverBackgroundColor: 0'),
        'hoverBackgroundColor: 0'.length,
      ),
      lint(
        code.indexOf('padding: EdgeInsets.zero'),
        'padding: EdgeInsets.zero'.length,
      ),
      lint(
        code.indexOf('padding: EdgeInsets.symmetric(horizontal: 12)'),
        'padding: EdgeInsets.symmetric(horizontal: 12)'.length,
      ),
    ]);
  }
}
