import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:path/path.dart' as p;

void main() {
  late _MemoryConfigUtil configUtil;
  late _FakeCombinedExportUseCase useCase;

  setUp(() {
    configUtil = _MemoryConfigUtil({});
    useCase = _FakeCombinedExportUseCase();
  });

  CombinedExportWorkflowViewModel buildVm() =>
      CombinedExportWorkflowViewModel(useCase: useCase, configUtil: configUtil);

  test('Filtered bulk changes replace the list once and preserve hidden and disabled rows', () {
    final vm = buildVm();
    addTearDown(vm.dispose);
    vm.setTables([
      for (final name in [
        'dbc_area_table',
        'dbc_spell',
        'dbc_spell_duration',
        'dbc_spell_icon',
      ])
        DbcExportTable(
          definition: DbcDefinitions.byTable[name]!,
          countError: name == 'dbc_spell_icon'
              ? StateError('count failed')
              : null,
        ),
    ]);
    final before = vm.items.value;
    var updates = 0;
    final unsubscribe = vm.items.subscribe((_) => updates++);
    addTearDown(unsubscribe);
    updates = 0;
    vm.setAllSelectableSelected(false, query: 'spell');
    expect(updates, 1);
    expect(vm.items.value.first, same(before.first));
    expect(vm.items.value.last, same(before.last));
    expect(vm.items.value.map((row) => row.selected), [
      true,
      false,
      false,
      false,
    ]);
    expect(
      vm.selectionFor('dbc_spell', texts: FoxyTexts.chinese).visible,
      hasLength(3),
    );
    expect(
      vm.selectionFor('spellduration.dbc', texts: FoxyTexts.chinese).visible,
      hasLength(1),
    );
    vm.setAllSelectableSelected(true, query: 'spell');
    expect(updates, 2);
    expect(vm.items.value.map((row) => row.selected), [
      true,
      true,
      true,
      false,
    ]);
    expect(
      vm.selectionFor('spell', texts: FoxyTexts.chinese).allVisibleSelected,
      isTrue,
    );
    expect(
      vm.selectionFor('spell_icon', texts: FoxyTexts.chinese).canToggle,
      isFalse,
    );
  });

  test('Late progress cannot resume an export being cancelled', () {
    final vm = buildVm();
    addTearDown(vm.dispose);
    vm.status.value = WorkflowStatus.cancelling;
    vm.applyProgress(
      const DbcSyncCount(
        operation: DbcSyncOperation.export,
        fileName: 'Spell.dbc',
        completedFiles: 1,
        totalFiles: 2,
      ),
    );
    expect(vm.status.value, WorkflowStatus.cancelling);
    expect(vm.progress.value, isNull);
    expect(vm.progressMessage.value, isNull);
    expect(vm.progressTitle(FoxyTexts.english), isEmpty);
  });

  test(
    'Progress title and detail resolve dynamically in Chinese and English',
    () {
      final vm = buildVm();
      addTearDown(vm.dispose);
      vm.applyProgress(
        const DbcSyncStatus(
          operation: DbcSyncOperation.export,
          stage: DbcSyncStage.committing,
          statusText: FoxyConstMessages.assetsPacking,
        ),
      );
      expect(
        vm.progressTitle(FoxyTexts.chinese),
        FoxyTexts.chinese.assets.packing,
      );
      expect(
        vm.progressTitle(FoxyTexts.english),
        FoxyTexts.english.assets.packing,
      );

      vm.applyProgress(
        const DbcSyncCount(
          operation: DbcSyncOperation.export,
          fileName: '',
          label: FoxyConstMessages.metadataDbcImportWorkerScanComplete,
          completedFiles: 1,
          totalFiles: 3,
          processedRows: 25,
        ),
      );
      expect(
        vm.progressTitle(FoxyTexts.chinese),
        FoxyTexts.chinese.resolve(
          FoxyConstMessages.metadataDbcImportWorkerScanComplete,
        ),
      );
      expect(
        vm.progressTitle(FoxyTexts.english),
        FoxyTexts.english.resolve(
          FoxyConstMessages.metadataDbcImportWorkerScanComplete,
        ),
      );
      expect(vm.progressText(FoxyTexts.english), contains('1 / 3'));
      expect(vm.progressText(FoxyTexts.english), contains('25'));
    },
  );

  test('prepare loads dbc_dir, mpq_dir, and the default file name and populates table counts', () async {
    final dbcDir = r'D:\server\dbc';
    final mpqDir = r'D:\client\Data\zhCN';
    await configUtil.update({'dbc_dir': dbcDir, 'mpq_dir': mpqDir});
    useCase.tables = [
      DbcExportTable(definition: DbcDefinitions.byTable['dbc_spell_duration']!),
    ];

    final vm = buildVm();
    await vm.prepare();

    expect(vm.dbcOutputDirectory.value, dbcDir);
    expect(vm.mpqOutputDirectory.value, mpqDir);
    expect(vm.fileName.value, MpqExportWorkflowViewModel.defaultPatchFileName);
    expect(vm.items.value, hasLength(1));
    expect(vm.items.value.single.canSelect, isTrue);
    expect(vm.status.value, WorkflowStatus.idle);
  });

  test(
    'prepare leaves output directories null when they are unconfigured',
    () async {
      useCase.tables = [
        DbcExportTable(
          definition: DbcDefinitions.byTable['dbc_spell_duration']!,
        ),
      ];

      final vm = buildVm();
      await vm.prepare();

      expect(vm.dbcOutputDirectory.value, isNull);
      expect(vm.mpqOutputDirectory.value, isNull);
      expect(vm.isRunning, isFalse);
    },
  );

  test('start fails validation without selected tables', () async {
    final vm = buildVm();
    await vm.prepare();
    vm.setAllSelectableSelected(false);

    await expectLater(vm.start(), throwsA(anything));
    expect(vm.status.value, WorkflowStatus.failed);
    expect(vm.errorMessage.value, isNotNull);
    expect(useCase.executedInputs, isEmpty);
  });

  test(
    'start fails validation when the DBC directory is not configured',
    () async {
      final vm = buildVm();
      await vm.prepare();
      vm.setMpqOutputDirectory(r'D:\client\Data\zhCN');

      await expectLater(vm.start(), throwsA(anything));
      expect(vm.status.value, WorkflowStatus.failed);
      expect(vm.errorMessage.value, isNotNull);
      expect(useCase.executedInputs, isEmpty);
    },
  );

  test(
    'start fails validation when the MPQ directory is not configured',
    () async {
      final vm = buildVm();
      await vm.prepare();
      vm.setDbcOutputDirectory(r'D:\server\dbc');

      await expectLater(vm.start(), throwsA(anything));
      expect(vm.status.value, WorkflowStatus.failed);
      expect(vm.errorMessage.value, isNotNull);
      expect(useCase.executedInputs, isEmpty);
    },
  );

  test(
    'start uses both directories and saves the MPQ file name on success',
    () async {
      final dbcDir = r'D:\server\dbc';
      final mpqDir = r'D:\client\Data\zhCN';
      await configUtil.update({'dbc_dir': dbcDir, 'mpq_dir': mpqDir});
      useCase.tables = [
        DbcExportTable(
          definition: DbcDefinitions.byTable['dbc_spell_duration']!,
        ),
      ];

      final vm = buildVm();
      await vm.prepare();
      vm.setFileName('custom.MPQ');

      await vm.start();

      expect(useCase.executedInputs, hasLength(1));
      expect(useCase.executedInputs.single.dbcOutputDirectory, dbcDir);
      expect(
        useCase.executedInputs.single.mpqFilePath,
        p.join(mpqDir, 'custom.MPQ'),
      );
      expect(vm.status.value, WorkflowStatus.succeeded);
      expect(vm.result.value?.success, isTrue);
      expect(
        configUtil.data[MpqExportWorkflowViewModel.fileNameConfigKey],
        'custom.MPQ',
      );
    },
  );

  test('prepare restores the last used MPQ file name', () async {
    await configUtil.update({
      'dbc_dir': r'D:\server\dbc',
      'mpq_dir': r'D:\client\Data\zhCN',
      MpqExportWorkflowViewModel.fileNameConfigKey: 'custom.MPQ',
    });
    useCase.tables = [
      DbcExportTable(definition: DbcDefinitions.byTable['dbc_spell_duration']!),
    ];

    final vm = buildVm();
    await vm.prepare();

    expect(vm.fileName.value, 'custom.MPQ');
  });

  test('setFileName falls back to the default when empty', () async {
    final vm = buildVm();
    vm.setFileName('   ');
    expect(vm.fileName.value, MpqExportWorkflowViewModel.defaultPatchFileName);
  });
}

/// Fake combined export use case: records executed inputs and returns a
/// success result; loadTables is scripted. The superclass fields are never
/// touched.
final class _FakeCombinedExportUseCase extends CombinedExportUseCase {
  List<DbcExportTable> tables = [];

  final executedInputs = <CombinedExportInput>[];
  _FakeCombinedExportUseCase() : super.protected();

  @override
  bool get isRunning => false;

  @override
  Future<DbcSyncResult> execute(CombinedExportInput input) async {
    executedInputs.add(input);
    return const DbcSyncResult(
      operation: DbcSyncOperation.export,
      completed: 1,
      skipped: 0,
      errors: [],
    );
  }

  @override
  Future<List<DbcExportTable>> loadTables() async => tables;
}

/// In-memory ConfigUtil (no real IO), mirroring the wizard-test fake.
final class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;

  _MemoryConfigUtil(this.data);

  @override
  String get configPath => 'memory:config.yaml';

  @override
  Future<Map<String, dynamic>> load() async => Map<String, dynamic>.of(data);

  @override
  Future<void> update(Map<String, dynamic> values) async {
    data.addAll(values);
  }
}
