// ignore_for_file: non_constant_identifier_names

import 'package:analyzer/error/error.dart'
    show DiagnosticCode, diagnosticCodeValues;
import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_disallowed_state_management.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoDisallowedStateManagementRuleTest);
  });
}

DiagnosticCode _uriDoesNotExist() => diagnosticCodeValues.firstWhere(
  (code) => code.lowerCaseUniqueName == 'uri_does_not_exist',
);

@reflectiveTest
class NoDisallowedStateManagementRuleTest extends AnalysisRuleTest {
  @override
  void setUp() {
    rule = NoDisallowedStateManagement();
    super.setUp();
  }

  void test_blocImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:flutter_bloc/flutter_bloc.dart';
''',
      [lint(0, 48), error(_uriDoesNotExist(), 7, 40)],
    );
  }

  void test_providerImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:provider/provider.dart';
''',
      [lint(0, 40), error(_uriDoesNotExist(), 7, 32)],
    );
  }

  void test_riverpodImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:flutter_riverpod/flutter_riverpod.dart';
''',
      [lint(0, 56), error(_uriDoesNotExist(), 7, 48)],
    );
  }

  void test_signalsImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:signals_flutter/signals_flutter.dart';
''',
      [error(_uriDoesNotExist(), 7, 46)],
    );
  }
}
