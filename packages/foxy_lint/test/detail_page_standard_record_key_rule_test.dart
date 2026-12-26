// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/detail_page_standard_record_key.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(DetailPageStandardRecordKeyRuleTest);
  });
}

@reflectiveTest
class DetailPageStandardRecordKeyRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_detail_page.dart';

  @override
  void setUp() {
    rule = DetailPageStandardRecordKey();
    super.setUp();
  }

  void test_colonRecordKey_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyDetailPageLayout {
  const FoxyDetailPageLayout({required String recordKey});
}
Object build(int a, int b) => FoxyDetailPageLayout(recordKey: '#$a:$b');
''');
  }

  void test_middleDotRecordKey_reports() async {
    await assertDiagnostics(
      '''
class FoxyDetailPageLayout {
  const FoxyDetailPageLayout({required String recordKey});
}
Object build(int a, int b) => FoxyDetailPageLayout(recordKey: '#\$a \u00b7 \$b');
''',
      [lint(156, 3)],
    );
  }
}
