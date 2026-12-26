// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_disallowed_button.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoDisallowedButtonRuleTest);
  });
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
class ShadButton {
  const ShadButton();
  const ShadButton.outline();
  const ShadButton.ghost();
  const ShadButton.destructive();
}
class FoxyIconButton {
  const FoxyIconButton.ghost();
}
const a = ShadButton();
const b = ShadButton.outline();
const c = ShadButton.ghost();
const d = ShadButton.destructive();
const e = FoxyIconButton.ghost();
''');
  }

  void test_disallowedButtons_report() async {
    const code = r'''
class ElevatedButton { const ElevatedButton(); }
class IconButton { const IconButton(); }
class ShadIconButton { const ShadIconButton(); }
class ShadButton {
  const ShadButton.secondary();
  const ShadButton.link();
}
const a = ElevatedButton();
const b = IconButton();
const c = ShadIconButton();
const d = ShadButton.secondary();
const e = ShadButton.link();
''';
    await assertDiagnostics(code, [
      lint(229, 14),
      lint(257, 10),
      lint(281, 14),
      lint(309, 20),
      lint(343, 15),
    ]);
  }
}
