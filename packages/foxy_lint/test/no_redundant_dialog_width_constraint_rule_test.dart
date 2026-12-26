// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_redundant_dialog_width_constraint.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(NoRedundantDialogWidthConstraintRuleTest);
  });
}

@reflectiveTest
class NoRedundantDialogWidthConstraintRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_view.dart';

  @override
  void setUp() {
    rule = NoRedundantDialogWidthConstraint();
    super.setUp();
  }

  void test_redundantConstrainedBoxInFormDialog_reports() async {
    await assertDiagnostics(
      r'''
class FoxyFormDialog {
  const FoxyFormDialog({Object? child});
}
class BoxConstraints {
  const BoxConstraints({double? maxWidth});
}
class ConstrainedBox {
  const ConstrainedBox({required BoxConstraints constraints});
}
const w = FoxyFormDialog(
  child: ConstrainedBox(constraints: BoxConstraints(maxWidth: 720)),
);
''',
      [lint(258, 58)],
    );
  }

  void test_withoutRedundantBox_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyFormDialog {
  const FoxyFormDialog({Object? child});
}
const w = FoxyFormDialog(child: 0);
''');
  }
}
