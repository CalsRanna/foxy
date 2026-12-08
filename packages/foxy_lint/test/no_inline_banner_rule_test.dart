// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_inline_banner.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoInlineBannerRuleTest);
  });
}

@reflectiveTest
class NoInlineBannerRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = NoInlineBanner();
    super.setUp();
  }

  void test_bannerClassDeclaration_reports() async {
    await assertDiagnostics(
      r'''
class FoxySharedWarningBanner {
  const FoxySharedWarningBanner();
}
''',
      [lint(6, 23)],
    );
  }

  void test_materialBannerInstantiation_reports() async {
    await assertDiagnostics(
      r'''
class MaterialBanner {
  const MaterialBanner();
}
const b = MaterialBanner();
''',
      [lint(6, 14), lint(61, 14)],
    );
  }

  void test_regularWidget_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyTableSection {
  const FoxyTableSection();
}
const s = FoxyTableSection();
''');
  }

  void test_shadAlertInstantiation_reports() async {
    await assertDiagnostics(
      r'''
class ShadAlert {
  const ShadAlert();
}
const a = ShadAlert();
''',
      [lint(6, 9), lint(51, 9)],
    );
  }
}
