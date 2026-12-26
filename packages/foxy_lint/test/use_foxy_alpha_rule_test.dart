// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_alpha.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyAlphaRuleTest);
  });
}

@reflectiveTest
class UseFoxyAlphaRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = UseFoxyAlpha();
    super.setUp();
  }

  void test_numericAlphaLiterals_report() async {
    const code = r'''
class Color {
  const Color();
  Color withValues({double? alpha}) => this;
  Color withOpacity(double opacity) => this;
}
class Opacity {
  const Opacity({required double opacity});
}
Object build(bool enabled) {
  final c = const Color();
  final a = c.withValues(alpha: 0.12);
  final b = c.withOpacity(0.5);
  final d = Opacity(opacity: enabled ? 1 : 0.5);
  return (a, b, d);
}
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('0.12'), '0.12'.length),
      lint(code.indexOf('0.5'), '0.5'.length),
      lint(code.lastIndexOf('0.5'), '0.5'.length),
    ]);
  }

  void test_themeTokensAndZero_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyTheme {
  static const double alphaSubtle = 0.12;
  static const double alphaMuted = 0.40;
  static const double alphaStrong = 0.72;
}
class Color {
  const Color();
  Color withValues({double? alpha}) => this;
}
class Opacity {
  const Opacity({required double opacity});
}
Object build(bool enabled) {
  final c = const Color();
  final a = c.withValues(alpha: FoxyTheme.alphaSubtle);
  final b = c.withValues(alpha: 0);
  final d = c.withValues(alpha: 0.0);
  final e = Opacity(opacity: enabled ? 1 : 0);
  final f = Opacity(opacity: enabled ? 1.0 : FoxyTheme.alphaMuted);
  return (a, b, d, e, f);
}
''');
  }
}
