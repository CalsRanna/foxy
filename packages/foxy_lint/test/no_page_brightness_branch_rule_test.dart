// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_page_brightness_branch.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoPageBrightnessBranchRuleTest);
  });
}

@reflectiveTest
class NoPageBrightnessBranchRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = NoPageBrightnessBranch();
    super.setUp();
  }

  void test_brightnessBranching_reports() async {
    const code = r'''
enum Brightness { light, dark }
class ThemeLike {
  Brightness get brightness => Brightness.light;
  bool get isDark => false;
}
final t = ThemeLike();
final a = t.isDark;
final b = t.brightness == Brightness.dark;
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('t.isDark'), 't.isDark'.length),
      lint(
        code.indexOf('t.brightness == Brightness.dark'),
        't.brightness == Brightness.dark'.length,
      ),
    ]);
  }

  void test_defaultParameterPassthrough_doesNotReport() async {
    await assertNoDiagnostics(r'''
enum Brightness { light, dark }
Brightness resolve({Brightness brightness = Brightness.light}) => brightness;
''');
  }
}
