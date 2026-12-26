// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/repository_no_transaction.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(RepositoryNoTransactionRuleTest);
    defineReflectiveTests(RepositoryNoTransactionScopeTest);
  });
}

@reflectiveTest
class RepositoryNoTransactionRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/repository/sample_repository.dart';

  @override
  void setUp() {
    rule = RepositoryNoTransaction();
    super.setUp();
  }

  void test_commentMentioningTransaction_doesNotReport() async {
    await assertNoDiagnostics(r'''
// DatabaseTransaction is handled by the use case.
class SampleRepository {
  void store() {}
}
''');
  }

  void test_databaseTransactionReference_reports() async {
    await assertDiagnostics(
      r'''
class DatabaseTransaction {
  static Future<void> execute(Future<void> Function() body) => body();
}

class SampleRepository {
  Future<void> store() => DatabaseTransaction.execute(() async {});
}
''',
      [lint(153, 19)],
    );
  }

  void test_transactionMethodCall_reports() async {
    await assertDiagnostics(
      r'''
class Db {
  Future<void> transaction(Future<void> Function() body) => body();
}

class SampleRepository {
  Future<void> store(Db db) => db.transaction(() async {});
}
''',
      [lint(138, 27)],
    );
  }
}

@reflectiveTest
class RepositoryNoTransactionScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/shell/use_case/sample_use_case.dart';

  @override
  void setUp() {
    rule = RepositoryNoTransaction();
    super.setUp();
  }

  void test_transactionInUseCase_doesNotReport() async {
    await assertNoDiagnostics(r'''
class DatabaseTransaction {
  static Future<void> execute(Future<void> Function() body) => body();
}

class SampleUseCase {
  Future<void> run() => DatabaseTransaction.execute(() async {});
}
''');
  }
}
