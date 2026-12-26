// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_bare_shad_badge.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoBareShadBadgeRuleTest);
  });
}

@reflectiveTest
class NoBareShadBadgeRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = NoBareShadBadge();
    super.setUp();
  }

  void test_bareShadBadge_reports() async {
    const code = r'''
class ShadBadge {
  const ShadBadge();
  const ShadBadge.secondary();
}
const a = ShadBadge();
const b = ShadBadge.secondary();
''';
    await assertDiagnostics(code, [
      lint(
        code.indexOf('const a = ShadBadge()') + 'const a = '.length,
        'ShadBadge'.length,
      ),
      lint(
        code.indexOf('const b = ShadBadge.secondary()') + 'const b = '.length,
        'ShadBadge.secondary'.length,
      ),
    ]);
  }

  void test_foxyBadge_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyBadge {
  const FoxyBadge.neutral();
}
const a = FoxyBadge.neutral();
''');
  }
}
