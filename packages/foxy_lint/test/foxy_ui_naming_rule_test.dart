// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/foxy_ui_naming.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(FoxyUiNamingValidFileTest);
    defineReflectiveTests(FoxyUiNamingInvalidFileTest);
    defineReflectiveTests(FoxyUiNamingOtherPackageTest);
  });
}

@reflectiveTest
class FoxyUiNamingInvalidFileTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/layout/custom_card.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = FoxyUiNaming();
    super.setUp();
  }

  void test_nonFoxyFileName_reports() async {
    await assertDiagnostics(
      r'''
class FoxyCard {}
''',
      [lint(0, 5)],
    );
  }
}

@reflectiveTest
class FoxyUiNamingOtherPackageTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'shared/ui/custom_card.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = FoxyUiNaming();
    super.setUp();
  }

  void test_nonFoxyNamesOutsideFoxyUi_doesNotReport() async {
    await assertNoDiagnostics(r'''
class CustomCard {}
class _Helper {}
''');
  }
}

@reflectiveTest
class FoxyUiNamingValidFileTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/layout/foxy_card.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_ui';

  @override
  void setUp() {
    rule = FoxyUiNaming();
    super.setUp();
  }

  void test_invalidPrivateClass_reports() async {
    await assertDiagnostics(
      r'''
class FoxyCard {}
class _CardState {}
''',
      [lint(24, 10)],
    );
  }

  void test_invalidPublicClass_reports() async {
    await assertDiagnostics(
      r'''
class CardWidget {}
''',
      [lint(6, 10)],
    );
  }

  void test_validPublicAndPrivateClasses_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyCard {}
class _FoxyCardState {}
''');
  }
}
