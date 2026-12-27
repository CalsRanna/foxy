// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/shad_button_no_style_override.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(ShadButtonNoStyleOverrideExemptionTest);
    defineReflectiveTests(ShadButtonNoStyleOverrideRuleTest);
  });
}

@reflectiveTest
class ShadButtonNoStyleOverrideExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/button/foxy_icon_button.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = ShadButtonNoStyleOverride();
    super.setUp();
  }

  void test_foxyIconButtonImplementation_doesNotReport() async {
    await assertNoDiagnostics(r'''
class EdgeInsets { static const zero = EdgeInsets(); const EdgeInsets(); }
class ShadButton {
  const ShadButton.raw({EdgeInsets? padding, double? width, double? height});
}
const a = ShadButton.raw(padding: EdgeInsets.zero, width: 28, height: 28);
''');
  }
}

@reflectiveTest
class ShadButtonNoStyleOverrideRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = ShadButtonNoStyleOverride();
    super.setUp();
  }

  void test_hoverBackgroundAndPaddingOverrides_report() async {
    const code = r'''
class EdgeInsets {
  static const zero = EdgeInsets();
  const EdgeInsets();
  const EdgeInsets.symmetric({double horizontal = 0});
}
class ShadButton {
  const ShadButton.ghost({Object? hoverBackgroundColor, EdgeInsets? padding});
}
const a = ShadButton.ghost(hoverBackgroundColor: 0, padding: EdgeInsets.zero);
const b = ShadButton.ghost(padding: EdgeInsets.symmetric(horizontal: 12));
''';
    await assertDiagnostics(code, [
      lint(
        code.indexOf('hoverBackgroundColor: 0'),
        'hoverBackgroundColor: 0'.length,
      ),
      lint(
        code.indexOf('padding: EdgeInsets.zero'),
        'padding: EdgeInsets.zero'.length,
      ),
      lint(
        code.indexOf('padding: EdgeInsets.symmetric(horizontal: 12)'),
        'padding: EdgeInsets.symmetric(horizontal: 12)'.length,
      ),
    ]);
  }

  void test_manualHeightAndFixedWidth_report() async {
    const code = r'''
class FoxyTheme {
  static const double buttonSizeLg = 36;
  static const double buttonSizeSm = 28;
}
class FoxyButton {
  const FoxyButton({double? width});
}
class ShadButton {
  const ShadButton({double? width, double? height});
  const ShadButton.ghost({double? width, double? height});
}
const a = ShadButton(height: FoxyTheme.buttonSizeLg);
const b = ShadButton.ghost(width: FoxyTheme.buttonSizeSm, height: 0);
const c = FoxyButton(width: FoxyTheme.buttonSizeLg);
''';
    await assertDiagnostics(code, [
      lint(
        code.indexOf('height: FoxyTheme.buttonSizeLg'),
        'height: FoxyTheme.buttonSizeLg'.length,
      ),
      lint(
        code.indexOf('width: FoxyTheme.buttonSizeSm'),
        'width: FoxyTheme.buttonSizeSm'.length,
      ),
      lint(code.indexOf('height: 0'), 'height: 0'.length),
      lint(
        code.indexOf('width: FoxyTheme.buttonSizeLg'),
        'width: FoxyTheme.buttonSizeLg'.length,
      ),
    ]);
  }

  void test_sizeAndStyleOnSameButton_reportSeparately() async {
    const code = r'''
class ShadButton {
  const ShadButton({Object? padding, double? height});
}
const a = ShadButton(padding: 0, height: 28);
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('padding: 0'), 'padding: 0'.length),
      lint(code.indexOf('height: 28'), 'height: 28'.length),
    ]);
  }

  void test_sizeEnumAndInfinityWidth_doesNotReport() async {
    await assertNoDiagnostics(r'''
enum FoxyButtonSize { regular, sm }
class FoxyButton {
  const FoxyButton({FoxyButtonSize? size, double? width});
  const FoxyButton.ghost({FoxyButtonSize? size, double? width});
}
const a = FoxyButton(width: double.infinity);
const b = FoxyButton.ghost(size: FoxyButtonSize.sm, width: (double.infinity));
''');
  }
}
