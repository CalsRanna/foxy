// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_padding.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyPaddingRuleTest);
    defineReflectiveTests(UseFoxyPaddingThemeExemptionTest);
  });
}

@reflectiveTest
class UseFoxyPaddingRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = UseFoxyPadding();
    super.setUp();
  }

  void test_edgeInsetsDirectional_reports() async {
    const code = r'''
class EdgeInsetsDirectional {
  const EdgeInsetsDirectional.only({double start = 0});
  const EdgeInsetsDirectional.fromSTEB(double s, double t, double e, double b);
}
const a = EdgeInsetsDirectional.only(start: 0);
const b = EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0);
''';
    await assertDiagnostics(code, [
      lint(
        code.indexOf('EdgeInsetsDirectional.only(start: 0)'),
        'EdgeInsetsDirectional.only(start: 0)'.length,
      ),
      lint(
        code.indexOf('EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0)'),
        'EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0)'.length,
      ),
    ]);
  }

  void test_numericEdgeInsetsLiterals_report() async {
    const code = r'''
class EdgeInsets {
  const EdgeInsets.all(double value);
  const EdgeInsets.symmetric({double horizontal = 0, double vertical = 0});
  const EdgeInsets.only({double top = 0, double bottom = 0});
  const EdgeInsets.fromLTRB(double l, double t, double r, double b);
}
Object build(bool compact) {
  const a = EdgeInsets.all(16);
  const b = EdgeInsets.symmetric(horizontal: 12, vertical: 8);
  final c = EdgeInsets.only(top: compact ? 4 : 0);
  const d = EdgeInsets.fromLTRB(0, 10, 0, 0);
  return (a, b, c, d);
}
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('16'), '16'.length),
      lint(code.indexOf('12'), '12'.length),
      lint(code.indexOf('vertical: 8') + 'vertical: '.length, '8'.length),
      lint(code.indexOf('? 4') + '? '.length, '4'.length),
      lint(code.indexOf('10'), '10'.length),
    ]);
  }

  void test_tokensAndZero_doNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyTheme {
  static const double spacingSm = 8;
  static const double spacingLg = 16;
}
class EdgeInsets {
  static const zero = EdgeInsets.all(0);
  const EdgeInsets.all(double value);
  const EdgeInsets.symmetric({double horizontal = 0, double vertical = 0});
  const EdgeInsets.only({double top = 0, double bottom = 0});
}
Object build(bool compact) {
  const a = EdgeInsets.zero;
  const b = EdgeInsets.all(FoxyTheme.spacingLg);
  const c = EdgeInsets.symmetric(horizontal: FoxyTheme.spacingSm, vertical: 0);
  final d = EdgeInsets.only(top: compact ? FoxyTheme.spacingSm : 0.0);
  return (a, b, c, d);
}
''');
  }
}

@reflectiveTest
class UseFoxyPaddingThemeExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/theme/foxy_theme.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = UseFoxyPadding();
    super.setUp();
  }

  void test_themeImplementationFile_doesNotReport() async {
    await assertNoDiagnostics(r'''
class EdgeInsets {
  const EdgeInsets.symmetric({double horizontal = 0, double vertical = 0});
}
const a = EdgeInsets.symmetric(horizontal: 12, vertical: 7);
''');
  }
}
