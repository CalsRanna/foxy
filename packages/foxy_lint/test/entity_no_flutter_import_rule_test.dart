// ignore_for_file: non_constant_identifier_names

import 'package:analyzer/error/error.dart'
    show DiagnosticCode, diagnosticCodeValues;
import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/entity_no_flutter_import.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(EntityNoFlutterImportRuleTest);
    defineReflectiveTests(EntityNoFlutterImportScopeTest);
  });
}

/// The blocked package URIs do not resolve in the harness's test package,
/// so positive cases also expect the `uri_does_not_exist` compile error
/// (resolved from the public [diagnosticCodeValues] list).
DiagnosticCode _uriDoesNotExist() => diagnosticCodeValues.firstWhere(
  (code) => code.lowerCaseUniqueName == 'uri_does_not_exist',
);

/// Tests the real EntityNoFlutterImport rule through the official
/// analyzer_testing harness. Scope comes from the probed file name
/// (`sample_entity.dart`). Blocked package URIs do not resolve in the
/// harness's test package, so each positive case also carries the
/// corresponding `uriDoesNotExist` compile error.
@reflectiveTest
class EntityNoFlutterImportRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_entity.dart';

  @override
  void setUp() {
    rule = EntityNoFlutterImport();
    super.setUp();
  }

  void test_dartUiImport_reports() async {
    await assertDiagnostics(
      r'''
import 'dart:ui';
''',
      [lint(0, 17), error(_uriDoesNotExist(), 7, 9)],
    );
  }

  void test_flutterMaterialImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:flutter/material.dart';
''',
      [lint(0, 39), error(_uriDoesNotExist(), 7, 31)],
    );
  }

  void test_gameAssetCoreImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_game_file/foxy_game_file.dart';
''',
      [error(_uriDoesNotExist(), 7, 44)],
    );
  }

  void test_nonUiImport_doesNotReport() async {
    await assertNoDiagnostics(r'''
import 'dart:async';

Future<void> f() async {}
''');
  }

  void test_shadcnUiImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:shadcn_ui/shadcn_ui.dart';
''',
      [lint(0, 42), error(_uriDoesNotExist(), 7, 34)],
    );
  }

  void test_signalsFlutterImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:signals_flutter/signals_flutter.dart';
''',
      [lint(0, 54), error(_uriDoesNotExist(), 7, 46)],
    );
  }

  void test_widgetImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/widget/layout/foxy_tab.dart';
''',
      [lint(0, 50), error(_uriDoesNotExist(), 7, 42)],
    );
  }

  void test_widgetPackageImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_widget/foxy_widget.dart';
''',
      [lint(0, 46), error(_uriDoesNotExist(), 7, 38)],
    );
  }
}

/// The same blocked import in a non-entity file is out of scope: only the
/// unresolved-URI compile error remains.
@reflectiveTest
class EntityNoFlutterImportScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_util.dart';

  @override
  void setUp() {
    rule = EntityNoFlutterImport();
    super.setUp();
  }

  void test_flutterImport_outsideEntityFile_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:flutter/material.dart';
''',
      [error(_uriDoesNotExist(), 7, 31)],
    );
  }
}
