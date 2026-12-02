// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/table_standard_confirm_copy.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(TableStandardConfirmCopyRuleTest);
  });
}

@reflectiveTest
class TableStandardConfirmCopyRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'page/sample/sample_list_page.dart';

  @override
  void setUp() {
    rule = TableStandardConfirmCopy();
    super.setUp();
  }

  void test_nonStandardDeleteCopy_reports() async {
    await assertDiagnostics(
      '''
class FoxyDataTable<T> {
  const FoxyDataTable();
}
class DialogUtil {
  static final instance = DialogUtil();
  void confirm({required String title, required String description}) {}
}
void build() {
  const FoxyDataTable<int>();
  DialogUtil.instance.confirm(
    title: '\u786e\u8ba4\u5220\u9664',
    description: '\u5220\u9664\uff1f',
  );
}
''',
      [lint(284, 18)],
    );
  }

  void test_standardDeleteCopy_doesNotReport() async {
    await assertNoDiagnostics('''
class FoxyDataTable<T> {
  const FoxyDataTable();
}
class DialogUtil {
  static final instance = DialogUtil();
  void confirm({required String title, required String description}) {}
}
void build() {
  const FoxyDataTable<int>();
  DialogUtil.instance.confirm(
    title: '\u786e\u8ba4\u5220\u9664',
    description: '\u786e\u5b9a\u8981\u5220\u9664\u8fd9\u6761\u8bb0\u5f55\u5417\uff1f\u6b64\u64cd\u4f5c\u4e0d\u53ef\u64a4\u9500\u3002',
  );
}
''');
  }
}
