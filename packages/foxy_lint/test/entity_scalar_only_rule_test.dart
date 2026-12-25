// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/entity_scalar_only.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(EntityScalarOnlyRuleTest);
    defineReflectiveTests(EntityScalarOnlyScopeTest);
  });
}

/// Tests the real EntityScalarOnly rule through the official
/// analyzer_testing harness. Scope comes from the probed file name
/// (`sample_entity.dart`); only fields of `*Entity` classes are checked.
@reflectiveTest
class EntityScalarOnlyRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_entity.dart';

  @override
  void setUp() {
    rule = EntityScalarOnly();
    super.setUp();
  }

  void test_collectionField_inEntity_reports() async {
    await assertDiagnostics(
      r'''
class SampleEntity {
  final List<int> ids = const [];
}
''',
      [lint(23, 31)],
    );
  }

  void test_collectionField_inNonEntityClass_doesNotReport() async {
    await assertNoDiagnostics(r'''
class Helper {
  final List<int> ids = const [];
}
''');
  }

  void test_inferredCollectionFields_report() async {
    await assertDiagnostics(
      r'''
class SampleEntity {
  final ids = List.generate(3, (i) => i);
  final labels = {1: 'one'};
  final tags = {1, 2};
}
''',
      [lint(23, 39), lint(65, 26), lint(94, 20)],
    );
  }

  void test_localCollectionsAndStaticLookup_doNotReport() async {
    await assertNoDiagnostics(r'''
class SampleEntity {
  static const Map<int, int> weights = {0: 2};

  int sum(int count) {
    final ids = List.generate(count, (i) => i);
    var total = 0;
    for (final id in ids) {
      total += weights[id] ?? 0;
    }
    return total;
  }
}
''');
  }

  void test_scalarField_inEntity_doesNotReport() async {
    await assertNoDiagnostics(r'''
class SampleEntity {
  final int id = 0;
  final String name = '';
  final double speed = 0;
  final bool enabled = false;
}
''');
  }
}

/// The same collection field in a non-entity file is out of scope.
@reflectiveTest
class EntityScalarOnlyScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_util.dart';

  @override
  void setUp() {
    rule = EntityScalarOnly();
    super.setUp();
  }

  void test_collectionField_outsideEntityFile_doesNotReport() async {
    await assertNoDiagnostics(r'''
class SampleEntity {
  final List<int> ids = const [];
}
''');
  }
}
