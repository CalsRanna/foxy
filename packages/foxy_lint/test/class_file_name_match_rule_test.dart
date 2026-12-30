// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/class_file_name_match.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(ClassFileNameMatchRuleTest);
    defineReflectiveTests(ClassFileNameMatchGeneratedFileTest);
  });
}

@reflectiveTest
class ClassFileNameMatchGeneratedFileTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'quest_flags.g.dart';

  @override
  void setUp() {
    rule = ClassFileNameMatch();
    super.setUp();
  }

  void test_generatedFileWrongClassNameDoesNotReport() async {
    await assertNoDiagnostics(r'''
abstract final class Flags {
  static const flagOptions = 1;
}
''');
  }
}

/// Tests the ClassFileNameMatch rule through the official analyzer_testing
/// harness. The probed file is named `quest_flags.dart` (set in setUp), so
/// a namespace class named `QuestFlags` must not report.
@reflectiveTest
class ClassFileNameMatchRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'quest_flags.dart';

  @override
  void setUp() {
    rule = ClassFileNameMatch();
    super.setUp();
  }

  void test_namespaceClassMatchingNameDoesNotReport() async {
    await assertNoDiagnostics(r'''
abstract final class QuestFlags {
  static const flagOptions = 1;
}
''');
  }

  void test_namespaceClassWrongNameReports() async {
    await assertDiagnostics(
      r'''
abstract final class Flags {
  static const flagOptions = 1;
}
''',
      [lint(0, 62)],
    );
  }

  void test_regularClassDoesNotReport() async {
    await assertNoDiagnostics(r'''
class FlagItem {
  final int value;
  const FlagItem(this.value);
}
''');
  }

  void test_singletonClassDoesNotReport() async {
    await assertNoDiagnostics(r'''
class QuestFlags {
  static final instance = QuestFlags._();
  QuestFlags._();
  void doThing() {}
}
''');
  }
}
