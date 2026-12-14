// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/use_foxy_button_size.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(UseFoxyButtonSizeFoxyIconButtonExemptionTest);
    defineReflectiveTests(UseFoxyButtonSizeRuleTest);
  });
}

@reflectiveTest
class UseFoxyButtonSizeFoxyIconButtonExemptionTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/button/foxy_icon_button.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = UseFoxyButtonSize();
    super.setUp();
  }

  void test_foxyIconButtonImplementation_doesNotReport() async {
    await assertNoDiagnostics(r'''
class ShadButton {
  const ShadButton.raw({double? width, double? height});
}
const a = ShadButton.raw(width: 28, height: 28);
''');
  }
}

@reflectiveTest
class UseFoxyButtonSizeRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'page/sample_view.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = UseFoxyButtonSize();
    super.setUp();
  }

  void test_manualHeightAndFixedWidth_report() async {
    const code = r'''
class FoxyTheme {
  static const double buttonSizeLg = 36;
  static const double buttonSizeSm = 28;
}
class ShadButton {
  const ShadButton({double? width, double? height});
  const ShadButton.ghost({double? width, double? height});
}
const a = ShadButton(height: FoxyTheme.buttonSizeLg);
const b = ShadButton.ghost(width: FoxyTheme.buttonSizeSm, height: 0);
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
    ]);
  }

  void test_sizeEnumAndInfinityWidth_doesNotReport() async {
    await assertNoDiagnostics(r'''
enum ShadButtonSize { regular, sm }
class ShadButton {
  const ShadButton({ShadButtonSize? size, double? width});
  const ShadButton.ghost({ShadButtonSize? size, double? width});
}
const a = ShadButton(width: double.infinity);
const b = ShadButton.ghost(size: ShadButtonSize.sm);
''');
  }
}
