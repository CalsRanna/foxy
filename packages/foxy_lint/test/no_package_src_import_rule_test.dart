// ignore_for_file: non_constant_identifier_names

import 'package:analyzer/error/error.dart'
    show DiagnosticCode, diagnosticCodeValues;
import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_package_src_import.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoPackageSrcImportExternalTest);
    defineReflectiveTests(NoPackageSrcImportSamePackageTest);
    defineReflectiveTests(NoPackageSrcImportI18nTest);
  });
}

DiagnosticCode _uriDoesNotExist() => diagnosticCodeValues.firstWhere(
  (code) => code.lowerCaseUniqueName == 'uri_does_not_exist',
);

@reflectiveTest
class NoPackageSrcImportExternalTest extends AnalysisRuleTest {
  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = NoPackageSrcImport();
    super.setUp();
  }

  void test_i18nSrcImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_i18n/src/l10n/foxy_texts.dart';
''',
      [lint(0, 52), error(_uriDoesNotExist(), 7, 44)],
    );
  }

  void test_publicEntrypoint_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_game/asset.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
''',
      [
        error(_uriDoesNotExist(), 7, 30),
        error(_uriDoesNotExist(), 46, 35),
        error(_uriDoesNotExist(), 90, 30),
      ],
    );
  }

  void test_srcExport_reports() async {
    await assertDiagnostics(
      r'''
export 'package:foxy_game/src/asset/dbc.dart';
''',
      [lint(0, 46), error(_uriDoesNotExist(), 7, 38)],
    );
  }

  void test_srcImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_ui/src/layout/foxy_tab.dart';
''',
      [lint(0, 50), error(_uriDoesNotExist(), 7, 42)],
    );
  }
}

@reflectiveTest
class NoPackageSrcImportI18nTest extends AnalysisRuleTest {
  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_i18n';

  @override
  void setUp() {
    rule = NoPackageSrcImport();
    super.setUp();
  }

  void test_ownSrcImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_i18n/src/l10n/foxy_texts.dart';
''',
      [error(_uriDoesNotExist(), 7, 44)],
    );
  }
}

@reflectiveTest
class NoPackageSrcImportSamePackageTest extends AnalysisRuleTest {
  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = NoPackageSrcImport();
    super.setUp();
  }

  void test_otherPackageSrcImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_game/src/asset/dbc.dart';
''',
      [lint(0, 46), error(_uriDoesNotExist(), 7, 38)],
    );
  }

  void test_ownSrcImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_ui/src/layout/foxy_tab.dart';
''',
      [error(_uriDoesNotExist(), 7, 42)],
    );
  }
}
