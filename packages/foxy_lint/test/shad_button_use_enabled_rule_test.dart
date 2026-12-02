// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/shad_button_use_enabled.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(ShadButtonUseEnabledRuleTest);
  });
}

@reflectiveTest
class ShadButtonUseEnabledRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = ShadButtonUseEnabled();
    super.setUp();
  }

  void test_conditionalNullOnPressed_reports() async {
    await assertDiagnostics(
      r'''
class ShadButton {
  const ShadButton({bool enabled = true, void Function()? onPressed});
  const ShadButton.outline({bool enabled = true, void Function()? onPressed});
}
Object build(bool busy, void Function() submit) {
  return [
    ShadButton(onPressed: busy ? null : submit),
    ShadButton.outline(onPressed: !busy ? submit : null),
  ];
}
''',
      [lint(247, 31), lint(304, 32)],
    );
  }

  void test_enabledFlag_doesNotReport() async {
    await assertNoDiagnostics(r'''
class ShadButton {
  const ShadButton({bool enabled = true, void Function()? onPressed});
}
Object build(bool busy, void Function() submit) {
  return ShadButton(enabled: !busy, onPressed: submit);
}
''');
  }
}
