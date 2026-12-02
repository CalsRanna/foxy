// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/list_page_use_standard_layout.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(ListPageUseStandardLayoutRuleTest);
  });
}

@reflectiveTest
class ListPageUseStandardLayoutRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'page/sample/sample_list_page.dart';

  @override
  void setUp() {
    rule = ListPageUseStandardLayout();
    super.setUp();
  }

  void test_missingTableSection_reports() async {
    await assertDiagnostics(
      r'''
class FoxyListPageLayout {
  const FoxyListPageLayout();
}
class SampleListPage {
  Object build() => const FoxyListPageLayout();
}
''',
      [lint(6, 18)],
    );
  }

  void test_standardLayoutAndTableSection_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyListPageLayout {
  const FoxyListPageLayout({Object? child});
}
class FoxyTableSection {
  const FoxyTableSection();
}
class SampleListPage {
  Object build() => const FoxyListPageLayout(child: FoxyTableSection());
}
''');
  }
}
