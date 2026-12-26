// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/shortcut_use_registry.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(ShortcutUseRegistryRuleTest);
    defineReflectiveTests(ShortcutUseRegistryScopeTest);
  });
}

@reflectiveTest
class ShortcutUseRegistryRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_page.dart';

  @override
  void setUp() {
    rule = ShortcutUseRegistry();
    super.setUp();
  }

  void test_directSingleActivator_reports() async {
    const source = r'''
class SingleActivator {
  const SingleActivator(Object key);
}
Object build() => SingleActivator('k');
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('SingleActivator'), 'SingleActivator'.length),
    ]);
  }

  void test_registryHelper_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyShortcut {
  static Object activator() => const Object();
}
Object build() => FoxyShortcut.activator();
''');
  }
}

@reflectiveTest
class ShortcutUseRegistryScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'app/catalog/foxy_shortcut.dart';

  @override
  void setUp() {
    rule = ShortcutUseRegistry();
    super.setUp();
  }

  void test_singleActivatorInRouterRegistry_doesNotReport() async {
    await assertNoDiagnostics(r'''
class SingleActivator {
  const SingleActivator(Object key);
}
Object build() => SingleActivator('k');
''');
  }
}
