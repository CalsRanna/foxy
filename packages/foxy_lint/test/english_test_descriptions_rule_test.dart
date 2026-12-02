// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/english_test_descriptions.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(EnglishTestDescriptionsRuleTest);
    defineReflectiveTests(EnglishTestDescriptionsNonTestScopeTest);
  });
}

@reflectiveTest
class EnglishTestDescriptionsNonTestScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample.dart';

  @override
  void setUp() {
    rule = EnglishTestDescriptions();
    super.setUp();
  }

  void test_outsideTestFile_doesNotReport() async {
    await assertNoDiagnostics('''
void test(String description, void Function() body) {}
void run() {
  test('\u4e2d\u6587', () {});
}
''');
  }
}

@reflectiveTest
class EnglishTestDescriptionsRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_test.dart';

  @override
  void setUp() {
    rule = EnglishTestDescriptions();
    super.setUp();
  }

  void test_chineseDescriptions_reports() async {
    const source = '''
void group(String description, void Function() body) {}
void test(String description, void Function() body) {}
void testWidgets(String description, void Function(Object) body) {}

void run(bool fails) {
  group('\u4e2d', () {
    test('English test', () {
      const data = '\u6d4b\u8bd5\u6570\u636e';
      print(data);
    });
    testWidgets('English prefix' '\u4e2d\u6587', (tester) {});
    test('English \${fails ? '\u9519\u8bef' : 'result'}', () {});
  });
  for (final label in ['\u4e2d', 'English']) {
    test('\$label variant', () {});
  }
}
''';
    await assertDiagnostics(source, [
      lint(211, 3),
      lint(338, 4),
      lint(386, 4),
      lint(442, 3),
    ]);
  }

  void test_englishDescriptions_doesNotReport() async {
    await assertNoDiagnostics('''
void test(String description, void Function() body) {}

void main() {
  test('English test with Chinese assertion data', () {
    const label = '\u4fdd\u5b58\u6210\u529f';
    print(label);
  });
}
''');
  }
}
