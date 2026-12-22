// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_unapproved_tooltip.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoUnapprovedTooltipRuleTest);
    defineReflectiveTests(NoUnapprovedTooltipUiTest);
  });
}

@reflectiveTest
class NoUnapprovedTooltipRuleTest extends AnalysisRuleTest {
  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = NoUnapprovedTooltip();
    super.setUp();
  }

  void test_tooltipWidgets_report() async {
    const code = r'''
class ShadTooltip {}
class Tooltip {}
class RawTooltip {}
typedef Hint = Tooltip;
final a = Tooltip();
final b = ShadTooltip();
final c = RawTooltip();
final d = Hint();
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('Tooltip()'), 'Tooltip'.length),
      lint(code.indexOf('ShadTooltip()'), 'ShadTooltip'.length),
      lint(code.indexOf('RawTooltip()'), 'RawTooltip'.length),
      lint(code.indexOf('Hint()'), 'Hint'.length),
    ]);
  }

  void test_literalAndForwardedTooltips_report() async {
    const code = r'''
class FoxyIconButton {
  const FoxyIconButton.ghost({String? tooltip});
}
const button = FoxyIconButton.ghost(tooltip: 'Copy');
void action({String? tooltip}) {}
void build(String label) => action(tooltip: label);
''';
    await assertDiagnostics(code, [
      lint(code.indexOf("tooltip: 'Copy'"), "tooltip: 'Copy'".length),
      lint(code.indexOf('tooltip: label'), 'tooltip: label'.length),
    ]);
  }

  void test_semanticLabelsAndDisabledTooltips_doNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyIconButton {
  const FoxyIconButton.ghost({String? semanticLabel, String? tooltip});
}
const a = FoxyIconButton.ghost(semanticLabel: 'Copy');
const b = FoxyIconButton.ghost(tooltip: null);
''');
  }
}

@reflectiveTest
class NoUnapprovedTooltipUiTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/button/foxy_icon_button.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = NoUnapprovedTooltip();
    super.setUp();
  }

  void test_sharedRendererFile_hasNoBlanketExemption() async {
    const code = r'''
class ShadTooltip {}
final extra = ShadTooltip();
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('ShadTooltip()'), 'ShadTooltip'.length),
    ]);
  }
}
