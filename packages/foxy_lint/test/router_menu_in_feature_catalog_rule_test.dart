// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/router_menu_in_feature_catalog.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(RouterMenuInFeatureCatalogRuleTest);
  });
}

@reflectiveTest
class RouterMenuInFeatureCatalogRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'app/router/router_menu.dart';

  @override
  void setUp() {
    rule = RouterMenuInFeatureCatalog();
    super.setUp();
    newFile('$testPackageLibPath/app/catalog/foxy_feature_catalog.g.dart', r'''
abstract final class FoxyFeatureCatalog {
  static const modules = {
    'creatureTemplate': FoxyFeatureModule(),
  };
}
''');
  }

  void test_allDataMenusRegistered_doesNotReport() async {
    await assertNoDiagnostics(r'''
enum RouterMenu {
  dashboard,
  agent,
  more,
  setting,
  creatureTemplate,
}
''');
  }

  void test_missingDataMenu_reports() async {
    const source = r'''
enum RouterMenu {
  dashboard,
  creatureTemplate,
  unregisteredModule,
}
''';
    await assertDiagnostics(source, [
      lint(source.indexOf('unregisteredModule'), 'unregisteredModule'.length),
    ]);
  }
}
