// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/detail_page_use_standard_layout.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(DetailPageUseStandardLayoutRuleTest);
  });
}

@reflectiveTest
class DetailPageUseStandardLayoutRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_detail_page.dart';

  @override
  void setUp() {
    rule = DetailPageUseStandardLayout();
    super.setUp();
  }

  void test_middleDotRecordKey_reports() async {
    const source = '''
class Text { const Text(String data); }
class FoxyDetailPageLayout {
  FoxyDetailPageLayout({required List<Object> tabs, required String recordKey});
}
Object build(int a, int b) => FoxyDetailPageLayout(
  tabs: [Text('\u57fa\u672c\u4fe1\u606f')],
  recordKey: '#\$a \u00b7 \$b',
);
''';
    await assertDiagnostics(source, [lint(source.indexOf(' \u00b7 '), 3)]);
  }

  void test_scrollWrapperAndMissingLayout_reportSeparately() async {
    const code = r'''
class SampleDetailPage {
  Object build() => const SingleChildScrollView();
}
class SingleChildScrollView {
  const SingleChildScrollView();
}
''';
    await assertDiagnostics(code, [
      lint(code.indexOf('SampleDetailPage'), 'SampleDetailPage'.length),
      lint(
        code.indexOf('SingleChildScrollView'),
        'SingleChildScrollView'.length,
      ),
    ]);
  }

  void test_scrollWrapperInStandardLayout_reports() async {
    const code = '''
class Text {
  const Text(String data);
}
class FoxyDetailPageLayout {
  const FoxyDetailPageLayout({required List<Object> tabs, Object? child});
}
class SingleChildScrollView {
  const SingleChildScrollView();
}
const page = FoxyDetailPageLayout(
  tabs: [Text('\u57fa\u672c\u4fe1\u606f')],
  child: SingleChildScrollView(),
);
''';
    await assertDiagnostics(code, [
      lint(
        code.lastIndexOf('SingleChildScrollView'),
        'SingleChildScrollView'.length,
      ),
    ]);
  }

  void test_standardDetailLayoutAndFirstTab_doesNotReport() async {
    await assertNoDiagnostics('''
class Text {
  const Text(String data);
}
class FoxyDetailPageLayout {
  const FoxyDetailPageLayout({required List<Object> tabs, Object? child, String? recordKey});
}
class FoxyTab {
  const FoxyTab();
}
class SampleDetailPage {
  Object build() => const FoxyDetailPageLayout(
    recordKey: '#1:2',
    tabs: [Text('\u57fa\u672c\u4fe1\u606f')],
    child: FoxyTab(),
  );
}
''');
  }

  void test_wrongFirstTabLabel_reports() async {
    await assertDiagnostics(
      '''
class Text {
  const Text(String data);
}
class FoxyDetailPageLayout {
  const FoxyDetailPageLayout({required List<Object> tabs});
}
class SampleDetailPage {
  Object build() => const FoxyDetailPageLayout(tabs: [Text('\u57fa\u7840\u4fe1\u606f')]);
}
''',
      [lint(212, 12)],
    );
  }
}
