// ignore_for_file: non_constant_identifier_names

import 'package:analyzer/error/error.dart'
    show DiagnosticCode, diagnosticCodeValues;
import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/layer_dependency_boundary.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(LayerDependencyEntityTest);
    defineReflectiveTests(LayerDependencyModelTest);
    defineReflectiveTests(LayerDependencyUseCaseTest);
    defineReflectiveTests(LayerDependencyThemeTest);
    defineReflectiveTests(LayerDependencyPickerDelegateTest);
    defineReflectiveTests(LayerDependencyPlatformTest);
    defineReflectiveTests(LayerDependencySharedTest);
    defineReflectiveTests(LayerDependencyL10nImportTest);
    defineReflectiveTests(LayerDependencyL10nRoleTest);
    defineReflectiveTests(LayerDependencyGameDataTest);
  });
}

DiagnosticCode _uriDoesNotExist() => diagnosticCodeValues.firstWhere(
  (code) => code.lowerCaseUniqueName == 'uri_does_not_exist',
);

@reflectiveTest
class LayerDependencyEntityTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/sample/entity/sample_entity.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_allowedModelImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/game_data/sample/model/foo.dart';
''',
      [error(_uriDoesNotExist(), 7, 54)],
    );
  }

  void test_dartUiImport_reports() async {
    await assertDiagnostics(
      r'''
import 'dart:ui';
''',
      [lint(0, 17), error(_uriDoesNotExist(), 7, 9)],
    );
  }

  void test_flatModelImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/model/foo.dart';
''',
      [lint(0, 37), error(_uriDoesNotExist(), 7, 29)],
    );
  }

  void test_flutterImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:flutter/material.dart';
''',
      [lint(0, 39), error(_uriDoesNotExist(), 7, 31)],
    );
  }

  void test_foxyUiImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_ui/foxy_ui.dart';
''',
      [lint(0, 38), error(_uriDoesNotExist(), 7, 30)],
    );
  }

  void test_hugeIconsImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
''',
      [lint(0, 66), error(_uriDoesNotExist(), 7, 58)],
    );
  }

  void test_repositoryImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/game_data/sample/repository/foo_repository.dart';
''',
      [lint(0, 78), error(_uriDoesNotExist(), 7, 70)],
    );
  }

  void test_shadcnImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:shadcn_ui/shadcn_ui.dart';
''',
      [lint(0, 42), error(_uriDoesNotExist(), 7, 34)],
    );
  }

  void test_signalsFlutterImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:signals_flutter/signals_flutter.dart';
''',
      [lint(0, 54), error(_uriDoesNotExist(), 7, 46)],
    );
  }
}

@reflectiveTest
class LayerDependencyGameDataTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/creature/page/creature_template/creature_view.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_agentImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/agent/view_model/agent_view_model.dart';
''',
      [lint(0, 69), error(_uriDoesNotExist(), 7, 61)],
    );
  }

  void test_allowedPickerImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
''',
      [error(_uriDoesNotExist(), 7, 86)],
    );
  }

  void test_catalogImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/app/catalog/foxy_list_module.dart';
''',
      [error(_uriDoesNotExist(), 7, 48)],
    );
  }

  void test_crossDomainPickerImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
''',
      [error(_uriDoesNotExist(), 7, 78)],
    );
  }

  void test_integrityImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
''',
      [lint(0, 83), error(_uriDoesNotExist(), 7, 75)],
    );
  }

  void test_newFeatureExport_reports() async {
    await assertDiagnostics(
      r'''
export 'package:foxy/feature/game_data_tools/model/report.dart';
''',
      [lint(0, 64), error(_uriDoesNotExist(), 7, 56)],
    );
  }
}

@reflectiveTest
class LayerDependencyL10nImportTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/shell/page/component/feedback_dialog.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_allowedL10nImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/shared/l10n/generated/app_localizations.g.dart';
''',
      [error(_uriDoesNotExist(), 7, 61)],
    );
  }

  void test_storageImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/shell/storage/agent_session_store.dart';
''',
      [lint(0, 69), error(_uriDoesNotExist(), 7, 61)],
    );
  }
}

@reflectiveTest
class LayerDependencyL10nRoleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'shared/l10n/l10n_strings.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_allowedL10nImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/shared/l10n/generated/app_localizations.g.dart';
''',
      [error(_uriDoesNotExist(), 7, 61)],
    );
  }

  void test_sharedUiImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
''',
      [lint(0, 56), error(_uriDoesNotExist(), 7, 48)],
    );
  }
}

@reflectiveTest
class LayerDependencyModelTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/shell/model/sample_model.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_dartUiImport_reports() async {
    await assertDiagnostics(
      r'''
import 'dart:ui';
''',
      [lint(0, 17), error(_uriDoesNotExist(), 7, 9)],
    );
  }

  void test_flutterImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:flutter/widgets.dart';
''',
      [lint(0, 38), error(_uriDoesNotExist(), 7, 30)],
    );
  }
}

@reflectiveTest
class LayerDependencyPickerDelegateTest extends AnalysisRuleTest {
  @override
  String get testFileName =>
      'feature/game_data/creature/picker/creature_entity_picker_delegates.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_pageImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_view.dart';
''',
      [lint(0, 100), error(_uriDoesNotExist(), 7, 92)],
    );
  }

  void test_repositoryImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/game_data/creature/repository/creature_template_repository.dart';
''',
      [error(_uriDoesNotExist(), 7, 86)],
    );
  }
}

@reflectiveTest
class LayerDependencyPlatformTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'shared/platform/db.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_repositoryImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/game_data/sample/repository/foo_repository.dart';
''',
      [lint(0, 78), error(_uriDoesNotExist(), 7, 70)],
    );
  }

  void test_useCaseExport_reports() async {
    await assertDiagnostics(
      r'''
export 'package:foxy/feature/shell/use_case/foo.dart';
''',
      [lint(0, 54), error(_uriDoesNotExist(), 7, 46)],
    );
  }
}

@reflectiveTest
class LayerDependencySharedTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'shared/ui/dialog/foxy_dialog.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_allowedSharedStateImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/shared/state/foxy_state_view_model.dart';
''',
      [error(_uriDoesNotExist(), 7, 54)],
    );
  }

  void test_featureImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
''',
      [lint(0, 70), error(_uriDoesNotExist(), 7, 62)],
    );
  }

  void test_repositoryImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/feature/game_data/creature/repository/creature_template_repository.dart';
''',
      [lint(0, 94), error(_uriDoesNotExist(), 7, 86)],
    );
  }
}

@reflectiveTest
class LayerDependencyThemeTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'app/theme/foxy_theme.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_foxyUiImport_doesNotReport() async {
    await assertDiagnostics(
      r'''
import 'package:foxy_ui/foxy_ui.dart';
''',
      [error(_uriDoesNotExist(), 7, 30)],
    );
  }

  void test_sharedUiImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
''',
      [lint(0, 56), error(_uriDoesNotExist(), 7, 48)],
    );
  }
}

@reflectiveTest
class LayerDependencyUseCaseTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'feature/shell/use_case/sample_use_case.dart';

  @override
  void setUp() {
    rule = LayerDependencyBoundary();
    super.setUp();
  }

  void test_signalsFlutterImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:signals_flutter/signals_flutter.dart';
''',
      [lint(0, 54), error(_uriDoesNotExist(), 7, 46)],
    );
  }

  void test_signalsImport_reports() async {
    await assertDiagnostics(
      r'''
import 'package:signals/signals.dart';
''',
      [lint(0, 38), error(_uriDoesNotExist(), 7, 30)],
    );
  }
}
