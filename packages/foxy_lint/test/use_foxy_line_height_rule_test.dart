// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_line_height.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyLineHeightRuleTest);
    defineReflectiveTests(UseFoxyLineHeightThemeExemptionTest);
  });
}

@reflectiveTest
class UseFoxyLineHeightRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = UseFoxyLineHeight();
    super.setUp();
  }

  void test_layoutHeightAndTokens_doNotReport() async {
    await assertNoDiagnostics(r'''
class SizedBox {
  const SizedBox({double? height});
}
class Container {
  const Container({double? height});
}
class TextStyle {
  const TextStyle({double? height});
  TextStyle copyWith({double? height}) => this;
}
abstract final class FoxyTheme {
  static const double lineHeightCompact = 1.4;
  static const double lineHeightBody = 1.5;
}
Object build(TextStyle body) {
  const a = SizedBox(height: 12);
  const b = Container(height: 48);
  const c = TextStyle(height: FoxyTheme.lineHeightBody);
  final d = body.copyWith(height: FoxyTheme.lineHeightCompact);
  return (a, b, c, d);
}
''');
  }

  void test_textStyleAndCopyWithLiterals_report() async {
    const code = r'''
class TextStyle {
  const TextStyle({double? height});
  TextStyle copyWith({double? height}) => this;
}
class SizedBox {
  const SizedBox({double? height});
}
abstract final class FoxyTheme {
  static const double lineHeightCompact = 1.4;
  static const double lineHeightBody = 1.5;
}
Object build(bool muted, TextStyle body) {
  const a = TextStyle(height: 1.7);
  final b = body.copyWith(
    height: muted ? FoxyTheme.lineHeightBody : 1.6,
  );
  const c = TextStyle(height: FoxyTheme.lineHeightCompact);
  const d = SizedBox(height: 12);
  return (a, b, c, d);
}
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('height: 1.7') + 'height: '.length, '1.7'.length),
      lint(code.indexOf(': 1.6') + ': '.length, '1.6'.length),
    ]);
  }
}

@reflectiveTest
class UseFoxyLineHeightThemeExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/theme/foxy_theme.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = UseFoxyLineHeight();
    super.setUp();
  }

  void test_themeImplementationFile_doesNotReport() async {
    await assertNoDiagnostics(r'''
class TextStyle {
  const TextStyle({double? height});
}
const a = TextStyle(height: 1.6);
''');
  }
}
