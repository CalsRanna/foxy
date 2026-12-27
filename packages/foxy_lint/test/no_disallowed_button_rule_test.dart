// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_disallowed_button.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoDisallowedButtonExemptionTest);
    defineReflectiveTests(NoDisallowedButtonRuleTest);
  });
}

@reflectiveTest
class NoDisallowedButtonExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/button/foxy_button.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = NoDisallowedButton();
    super.setUp();
  }

  void test_foxyButtonImplementation_doesNotReport() async {
    await assertNoDiagnostics(r'''
class ShadButton {
  const ShadButton.raw();
}
const a = ShadButton.raw();
''');
  }
}

@reflectiveTest
class NoDisallowedButtonRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = NoDisallowedButton();
    super.setUp();
  }

  void test_allowedButtons_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyButton {
  const FoxyButton();
  const FoxyButton.outline();
  const FoxyButton.ghost();
  const FoxyButton.destructive();
}
class FoxyIconButton {
  const FoxyIconButton.ghost();
}
const a = FoxyButton();
const b = FoxyButton.outline();
const c = FoxyButton.ghost();
const d = FoxyButton.destructive();
const e = FoxyIconButton.ghost();
''');
  }

  void test_disallowedButtons_report() async {
    const code = r'''
class ElevatedButton { const ElevatedButton(); }
class IconButton { const IconButton(); }
class ShadIconButton { const ShadIconButton(); }
class ShadButton {
  const ShadButton();
  const ShadButton.outline();
  const ShadButton.secondary();
  const ShadButton.link();
}
const a = ElevatedButton();
const b = IconButton();
const c = ShadIconButton();
const d = ShadButton();
const e = ShadButton.outline();
const f = ShadButton.secondary();
const g = ShadButton.link();
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('= ElevatedButton()') + 2, 'ElevatedButton'.length),
      lint(code.indexOf('= IconButton()') + 2, 'IconButton'.length),
      lint(code.indexOf('= ShadIconButton()') + 2, 'ShadIconButton'.length),
      lint(code.indexOf('= ShadButton()') + 2, 'ShadButton'.length),
      lint(
        code.indexOf('= ShadButton.outline()') + 2,
        'ShadButton.outline'.length,
      ),
      lint(
        code.indexOf('= ShadButton.secondary()') + 2,
        'ShadButton.secondary'.length,
      ),
      lint(code.indexOf('= ShadButton.link()') + 2, 'ShadButton.link'.length),
    ]);
  }
}
