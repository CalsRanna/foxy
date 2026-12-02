// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/foxy_widget_naming.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(FoxyWidgetNamingValidFileTest);
    defineReflectiveTests(FoxyWidgetNamingInvalidFileTest);
    defineReflectiveTests(FoxyWidgetNamingOtherPackageTest);
  });
}

@reflectiveTest
class FoxyWidgetNamingInvalidFileTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/layout/custom_card.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_widget';

  @override
  void setUp() {
    rule = FoxyWidgetNaming();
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
class FoxyWidgetNamingOtherPackageTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'widget/custom_card.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy';

  @override
  void setUp() {
    rule = FoxyWidgetNaming();
    super.setUp();
  }

  void test_nonFoxyNamesOutsideFoxyWidget_doesNotReport() async {
    await assertNoDiagnostics(r'''
class CustomCard {}
class _Helper {}
''');
  }
}

@reflectiveTest
class FoxyWidgetNamingValidFileTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'src/layout/foxy_card.dart';

  @override
  String get testPackageRootPath => '$workspaceRootPath/packages/foxy_widget';

  @override
  void setUp() {
    rule = FoxyWidgetNaming();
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
