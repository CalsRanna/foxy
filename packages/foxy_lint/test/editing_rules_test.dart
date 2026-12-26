// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/no_linked_detail_delete_action.dart';
import 'package:foxy_lint/src/rules/primary_key_must_be_editable.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(PrimaryKeyMustBeEditableTest);
    defineReflectiveTests(NoLinkedDetailDeleteActionTest);
  });
}

const _entity = '''
class FoxyFullField {
  final String name;
  final bool key;
  const FoxyFullField(this.name, {this.key = false});
}
class SpawnEntity {
  @FoxyFullField('guid', key: true)
  int guid = 1;
  @FoxyFullField('id')
  int templateId = 2;
}
''';

const _form =
    '''
$_entity
class Signal<T> {
  T? value;
}
mixin Fields {
  final entity = Signal<SpawnEntity>();
  final persistedKey = Signal<int>();
  final guidController = Object();
  final templateIdController = Object();
}
class SpawnDetailViewModel with Fields {}
class SpawnLinkedDetailViewModel with Fields {}
class FoxyDetailFormScope {
  FoxyDetailFormScope({required Object viewModel, required Object child});
}
class FoxyNumberInput {
  FoxyNumberInput({required Object controller, bool enabled = true,
      bool readOnly = false});
}
class SelectableText {
  SelectableText(String value);
}
''';

@reflectiveTest
class NoLinkedDetailDeleteActionTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/spawn/addon_view.dart';

  @override
  void setUp() {
    rule = NoLinkedDetailDeleteAction();
    super.setUp();
  }

  void test_annotatedModelTearOff() async {
    const source = '''
class FoxyLinkedDetailViewModel {
  const FoxyLinkedDetailViewModel();
}
@FoxyLinkedDetailViewModel()
class Binding {
  void destroy() {}
}
Object action(Binding vm) => vm.destroy;
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('destroy'), 'destroy'.length),
    ]);
  }

  void test_linkedDeleteButtonAndCall() async {
    const source = '''
class ShadButton {
  ShadButton.destructive({required void Function() onPressed});
}
class AddonLinkedDetailViewModel {
  void destroy() {}
}
class AddonView {
  final vm = AddonLinkedDetailViewModel();
  Object build() => ShadButton.destructive(onPressed: remove);
  void remove() => vm.destroy();
}
''';
    await assertDiagnostics(source, [
      lint(
        source.lastIndexOf('ShadButton.destructive'),
        'ShadButton.destructive'.length,
      ),
      lint(source.lastIndexOf('destroy'), 'destroy'.length),
    ]);
  }

  void test_listDeletionAndLinkedSave() async {
    await assertNoDiagnostics('''
class AddonLinkedDetailViewModel {
  void persist() {}
}
class SpawnListViewModel {
  void destroy(int key) {}
}
void edit(AddonLinkedDetailViewModel addon, SpawnListViewModel list) {
  addon.persist();
  list.destroy(80);
}
''');
  }
}

@reflectiveTest
class PrimaryKeyMustBeEditableTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/page/spawn/spawn_view.dart';

  @override
  void setUp() {
    rule = PrimaryKeyMustBeEditable();
    super.setUp();
  }

  void test_editableKeysOnMainAndLinkedForms() async {
    await assertNoDiagnostics('''
$_form
Object build(SpawnDetailViewModel vm, SpawnLinkedDetailViewModel child) => [
  FoxyDetailFormScope(viewModel: vm, child: input(vm)),
  FoxyNumberInput(controller: vm.templateIdController, enabled: false),
  FoxyDetailFormScope(viewModel: child,
      child: FoxyNumberInput(controller: child.guidController)),
];
Object input(SpawnDetailViewModel vm) =>
    FoxyNumberInput(controller: vm.guidController);
''');
  }

  void test_hiddenDisabledAndReadOnlyKeys() async {
    const source =
        '''
$_form
Object build(SpawnDetailViewModel vm) => [
  if (vm.persistedKey.value == null)
    FoxyNumberInput(controller: vm.guidController),
  FoxyNumberInput(controller: vm.guidController, enabled: false),
  FoxyNumberInput(controller: vm.guidController, readOnly: vm.persistedKey.value != null),
];
''';
    await assertDiagnostics(source, [
      for (final match in 'vm.guidController'.allMatches(source))
        lint(match.start + 3, 'guidController'.length),
    ]);
  }

  void test_keyControllerUsedOnlyForInitialization() async {
    const source =
        '''
$_form
Object build(SpawnDetailViewModel vm) {
  vm.guidController.toString();
  return FoxyDetailFormScope(viewModel: vm, child: SelectableText('fixed'));
}
''';
    await assertDiagnostics(source, [
      lint(
        source.lastIndexOf('FoxyDetailFormScope'),
        'FoxyDetailFormScope'.length,
      ),
    ]);
  }

  void test_linkedKeyReplacedWithParentText() async {
    const source =
        '''
$_form
Object build(SpawnLinkedDetailViewModel vm, int parentGuid) =>
    FoxyDetailFormScope(viewModel: vm, child: SelectableText(parentGuid.toString()));
''';
    await assertDiagnostics(source, [
      lint(
        source.lastIndexOf('FoxyDetailFormScope'),
        'FoxyDetailFormScope'.length,
      ),
    ]);
  }

  void test_linkedReadOnlyKey() async {
    const source =
        '''
$_form
Object build(SpawnLinkedDetailViewModel vm) => FoxyDetailFormScope(
  viewModel: vm,
  child: FoxyNumberInput(controller: vm.guidController, readOnly: true));
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('guidController'), 'guidController'.length),
    ]);
  }

  void test_omittedKeyInMainForm() async {
    const source =
        '''
$_form
Object build(SpawnDetailViewModel vm) => FoxyDetailFormScope(
  viewModel: vm, child: SelectableText(vm.persistedKey.value.toString()));
''';
    await assertDiagnostics(source, [
      lint(
        source.lastIndexOf('FoxyDetailFormScope'),
        'FoxyDetailFormScope'.length,
      ),
    ]);
  }

  void test_sharedDialogKeyReplacedWithText() async {
    const source =
        '''
$_form
class FieldsView {
  final vm = SpawnDetailViewModel();
  Object get guid => vm.persistedKey.value == null
      ? FoxyNumberInput(controller: vm.guidController)
      : SelectableText(vm.persistedKey.value.toString());
}
''';
    await assertDiagnostics(source, [
      lint(source.lastIndexOf('guidController'), 'guidController'.length),
    ]);
  }
}
