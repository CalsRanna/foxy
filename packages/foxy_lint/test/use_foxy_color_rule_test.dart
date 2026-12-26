// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_color.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyColorRuleTest);
    defineReflectiveTests(UseFoxyColorThemeImplementationScopeTest);
  });
}

@reflectiveTest
class UseFoxyColorRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = UseFoxyColor();
    super.setUp();
  }

  void test_directThemeColorLookups_report() async {
    await assertDiagnostics(
      r'''
class ShadTheme {
  static ShadTheme of(Object context) => ShadTheme();
  Object get colorScheme => Object();
}
class Theme {
  static Theme of(Object context) => Theme();
  Object get colorScheme => Object();
  Object get scaffoldBackgroundColor => Object();
}
Object a(Object c) => ShadTheme.of(c).colorScheme;
Object b(Object c) => Theme.of(c).colorScheme;
Object d(Object c) => Theme.of(c).scaffoldBackgroundColor;
''',
      [lint(284, 27), lint(335, 23), lint(382, 35)],
    );
  }

  void test_foxyThemeColorAccess_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyColors {
  Object get primary => Object();
}
class FoxyTheme {
  static const transparent = 0;
  static FoxyColors colorsOf(Object context) => FoxyColors();
}
Object f(Object c) => FoxyTheme.colorsOf(c).primary;
const t = FoxyTheme.transparent;
''');
  }

  void test_rawColorLiteralsAndPalettes_report() async {
    await assertDiagnostics(
      r'''
class Color {
  const Color(int value);
  const Color.fromARGB(int a, int r, int g, int b);
}
class Colors {
  static const red = Color(0xFFFF0000);
  static const transparent = Color(0x00000000);
}
const a = Color(0xFF123456);
const b = Color.fromARGB(255, 1, 2, 3);
const c = Colors.red;
const d = Colors.transparent;
''',
      [
        lint(130, 17),
        lint(178, 17),
        lint(209, 17),
        lint(238, 28),
        lint(278, 10),
        lint(300, 18),
      ],
    );
  }
}

@reflectiveTest
class UseFoxyColorThemeImplementationScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/theme/foxy_theme.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = UseFoxyColor();
    super.setUp();
  }

  void test_rawColorsInsideThemeImplementation_doesNotReport() async {
    await assertNoDiagnostics(r'''
class Color {
  const Color(int value);
}
const brand = Color(0xFFE4601E);
''');
  }
}
