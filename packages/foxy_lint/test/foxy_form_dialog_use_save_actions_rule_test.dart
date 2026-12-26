// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/foxy_form_dialog_use_save_actions.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(FoxyFormDialogUseSaveActionsRuleTest);
  });
}

@reflectiveTest
class FoxyFormDialogUseSaveActionsRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/sample/sample_view.dart';

  @override
  void setUp() {
    rule = FoxyFormDialogUseSaveActions();
    super.setUp();
  }

  void test_handwrittenCancelAndPersist_reports() async {
    await assertDiagnostics(
      r'''
class FoxyFormDialog {
  const FoxyFormDialog();
}
class Navigator {
  static Navigator of(Object context) => Navigator();
  void pop() {}
}
class Vm {
  void persist() {}
}
void build(Object dialogContext, Vm viewModel) {
  const FoxyFormDialog();
  Navigator.of(dialogContext).pop();
  viewModel.persist();
}
''',
      [lint(251, 33), lint(288, 19)],
    );
  }

  void test_saveActionsTearOff_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyFormDialog {
  const FoxyFormDialog();
  static void saveActions({required Object context, required void Function() onSubmit}) {}
}
class Vm {
  void persist() {}
}
void build(Object dialogContext, Vm viewModel) {
  const FoxyFormDialog();
  FoxyFormDialog.saveActions(context: dialogContext, onSubmit: viewModel.persist);
}
''');
  }
}
