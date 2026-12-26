// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/locale_picker_use_central_delegates.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(LocalePickerUseCentralDelegatesRuleTest);
    defineReflectiveTests(LocalePickerUseCentralDelegatesScopeTest);
  });
}

@reflectiveTest
class LocalePickerUseCentralDelegatesRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/game_data/sample/page/sample_view.dart';

  @override
  void setUp() {
    rule = LocalePickerUseCentralDelegates();
    super.setUp();
  }

  void test_centralDelegateGetter_doesNotReport() async {
    await assertNoDiagnostics(r'''
class FoxyLocalePicker {
  const FoxyLocalePicker({required Object delegate});
}
abstract final class FoxyLocalePickerDelegates {
  static const Object itemName = Object();
}
Object build() =>
    const FoxyLocalePicker(delegate: FoxyLocalePickerDelegates.itemName);
''');
  }

  void test_inlineDatabaseDelegate_reports() async {
    const source = r'''
class DatabaseLocaleEditorDelegate {
  const DatabaseLocaleEditorDelegate();
}
Object build() => DatabaseLocaleEditorDelegate();
''';
    await assertDiagnostics(source, [
      lint(
        source.lastIndexOf('DatabaseLocaleEditorDelegate'),
        'DatabaseLocaleEditorDelegate'.length,
      ),
    ]);
  }
}

@reflectiveTest
class LocalePickerUseCentralDelegatesScopeTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/picker/sample_locale_picker_delegates.dart';

  @override
  void setUp() {
    rule = LocalePickerUseCentralDelegates();
    super.setUp();
  }

  void test_delegateInCentralRegistry_doesNotReport() async {
    await assertNoDiagnostics(r'''
class DatabaseLocaleEditorDelegate {
  const DatabaseLocaleEditorDelegate();
}
Object build() => DatabaseLocaleEditorDelegate();
''');
  }
}
