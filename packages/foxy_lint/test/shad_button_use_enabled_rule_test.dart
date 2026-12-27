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
    const code = r'''
class FoxyButton {
  const FoxyButton({bool enabled = true, void Function()? onPressed});
  const FoxyButton.outline({bool enabled = true, void Function()? onPressed});
}
class ShadButton {
  const ShadButton({bool enabled = true, void Function()? onPressed});
}
Object build(bool busy, void Function() submit) {
  return [
    FoxyButton(onPressed: busy ? null : submit),
    FoxyButton.outline(onPressed: !busy ? submit : null),
    ShadButton(onPressed: busy ? null : submit),
  ];
}
''';
    await assertDiagnostics(code, [
      lint(
        code.indexOf('onPressed: busy ? null : submit'),
        'onPressed: busy ? null : submit'.length,
      ),
      lint(
        code.indexOf('onPressed: !busy ? submit : null'),
        'onPressed: !busy ? submit : null'.length,
      ),
      lint(
        code.lastIndexOf('onPressed: busy ? null : submit'),
        'onPressed: busy ? null : submit'.length,
      ),
    ]);
  }

  void test_enabledFlag_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyButton {
  const FoxyButton({bool enabled = true, void Function()? onPressed});
}
Object build(bool busy, void Function() submit) {
  return FoxyButton(enabled: !busy, onPressed: submit);
}
''');
  }
}
