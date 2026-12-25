// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/avoid_top_level_declarations.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(AvoidTopLevelDeclarationsRuleTest);
  });
}

/// Tests the AvoidTopLevelDeclarations rule through the official
/// analyzer_testing harness.
@reflectiveTest
class AvoidTopLevelDeclarationsRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = AvoidTopLevelDeclarations();
    super.setUp();
  }

  void test_classMemberDoesNotReport() async {
    await assertNoDiagnostics(r'''
abstract final class QuestFlags {
  static const flagOptions = 1;
  static String format(int x) => '$x';
}
''');
  }

  void test_mainDoesNotReport() async {
    await assertNoDiagnostics(r'''
void main() {
  print('hello');
}
''');
  }

  void test_mixedPrivateAndPublicConstantsReport() async {
    await assertDiagnostics(
      r'''
const _a = 1, publicValue = _a;
''',
      [lint(0, 31)],
    );
  }

  void test_privateHelperAndConstantDoNotReport() async {
    await assertNoDiagnostics(r'''
const _prefix = '#';
String _format(int id) => '$_prefix$id';
class Row {
  String label(int id) => _format(id);
}
''');
  }

  void test_privateMutableStateReports() async {
    await assertDiagnostics(
      r'''
int _counter = 0;
final _ids = <int>[];
class Row {
  void add() => _ids.add(_counter++);
}
''',
      [lint(0, 17), lint(18, 21)],
    );
  }

  void test_topLevelConstReports() async {
    await assertDiagnostics(
      r'''
const kFoo = 1;
''',
      [lint(0, 15)],
    );
  }

  void test_topLevelFunctionReports() async {
    await assertDiagnostics(
      r'''
String formatFoo(int x) => '$x';
''',
      [lint(0, 32)],
    );
  }

  void test_workerEntryDoesNotReport() async {
    await assertNoDiagnostics(r'''
Future<void> runDbcImportWorker(dynamic args) async {}
''');
  }
}
