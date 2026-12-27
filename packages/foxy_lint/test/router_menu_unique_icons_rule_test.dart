// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/router_menu_unique_icons.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(RouterMenuUniqueIconsRuleTest);
  });
}

@reflectiveTest
class RouterMenuUniqueIconsRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'app/router/router_menu.dart';

  @override
  void setUp() {
    rule = RouterMenuUniqueIcons();
    super.setUp();
  }

  void test_distinctIcons_doesNotReport() async {
    await assertNoDiagnostics(r'''
abstract final class HugeIcons {
  static const strokeRoundedStar = 1;
  static const strokeRoundedPin = 2;
}
enum RouterMenu {
  first(label: 'First', icon: HugeIcons.strokeRoundedStar),
  second(label: 'Second', icon: HugeIcons.strokeRoundedPin);

  final String label;
  final int icon;
  const RouterMenu({required this.label, required this.icon});
}
''');
  }

  void test_duplicateIcon_reports() async {
    const source = r'''
abstract final class HugeIcons {
  static const strokeRoundedStar = 1;
}
enum RouterMenu {
  first(label: 'First', icon: HugeIcons.strokeRoundedStar),
  second(label: 'Second', icon: HugeIcons.strokeRoundedStar);

  final String label;
  final int icon;
  const RouterMenu({required this.label, required this.icon});
}
''';
    const duplicate = 'icon: HugeIcons.strokeRoundedStar';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf(duplicate), duplicate.length),
    ]);
  }
}
