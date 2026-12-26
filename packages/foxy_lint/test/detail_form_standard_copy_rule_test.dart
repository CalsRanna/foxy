// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/detail_form_standard_copy.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(DetailFormStandardCopyRuleTest);
  });
}

@reflectiveTest
class DetailFormStandardCopyRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_view.dart';

  @override
  void setUp() {
    rule = DetailFormStandardCopy();
    super.setUp();
  }

  void test_legacyToastAndSectionTitle_reports() async {
    await assertDiagnostics(
      '''
class FoxyDetailFormScope {
  const FoxyDetailFormScope({Object? child});
}
class FoxyFormSection {
  const FoxyFormSection({required String title});
}
class DialogUtil {
  static final instance = DialogUtil();
  void success(String message) {}
}
void build() {
  const FoxyDetailFormScope(child: FoxyFormSection(title: '\u57fa\u7840\u4fe1\u606f'));
  DialogUtil.instance.success('\u8bb0\u5f55\u5df2\u4fdd\u5b58');
}
''',
      [lint(313, 13), lint(360, 7)],
    );
  }

  void test_standardToastAndSectionTitle_doesNotReport() async {
    await assertNoDiagnostics('''
class FoxyDetailFormScope {
  const FoxyDetailFormScope({Object? child});
}
class FoxyFormSection {
  const FoxyFormSection({required String title});
}
class DialogUtil {
  static final instance = DialogUtil();
  void success(String message) {}
}
void build() {
  const FoxyDetailFormScope(child: FoxyFormSection(title: '\u57fa\u672c\u4fe1\u606f'));
  DialogUtil.instance.success('\u4fdd\u5b58\u6210\u529f');
}
''');
  }
}
