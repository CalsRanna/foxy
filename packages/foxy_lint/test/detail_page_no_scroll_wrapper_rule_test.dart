// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/detail_page_no_scroll_wrapper.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(DetailPageNoScrollWrapperRuleTest);
  });
}

@reflectiveTest
class DetailPageNoScrollWrapperRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'page/sample/sample_detail_page.dart';

  @override
  void setUp() {
    rule = DetailPageNoScrollWrapper();
    super.setUp();
  }

  void test_directTab_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyTab {
  const FoxyTab();
}
const t = FoxyTab();
''');
  }

  void test_singleChildScrollView_reports() async {
    await assertDiagnostics(
      r'''
class SingleChildScrollView {
  const SingleChildScrollView();
}
const s = SingleChildScrollView();
''',
      [lint(75, 21)],
    );
  }
}
