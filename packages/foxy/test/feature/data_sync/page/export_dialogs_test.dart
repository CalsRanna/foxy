import 'dart:async';
import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/page/combined_export_dialog.dart';
import 'package:foxy/feature/data_sync/page/dbc_export_dialog.dart';
import 'package:foxy/feature/data_sync/page/mpq_export_dialog.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/mpq_export_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:path/path.dart' as p;
import 'package:shadcn_ui/shadcn_ui.dart';

import '../support/fake_dbc_export_repository.dart';

void main() {
  final achievementDef = DbcDefinitions.byTable['dbc_achievement']!;
  final areaTableDef = DbcDefinitions.byTable['dbc_area_table']!;
  final spellDef = DbcDefinitions.byTable['dbc_spell']!;
  final spellDurationDef = DbcDefinitions.byTable['dbc_spell_duration']!;

  List<DbcExportTable> sampleTables({bool includeCountError = false}) => [
    DbcExportTable(definition: achievementDef, recordCount: 10),
    DbcExportTable(definition: areaTableDef, recordCount: 20),
    DbcExportTable(definition: spellDef, recordCount: 30),
    DbcExportTable(
      definition: spellDurationDef,
      recordCount: includeCountError ? null : 5,
      countError: includeCountError ? StateError('boom') : null,
    ),
  ];

  Future<void> pumpInApp(WidgetTester tester, Widget dialog) async {
    tester.view.physicalSize = const Size(1440, 960);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ShadApp(
        navigatorKey: FoxyRouter.router.navigatorKey,
        theme: FoxyTheme.light(),
        home: Scaffold(body: Center(child: dialog)),
      ),
    );
    await tester.pumpAndSettle();
  }

  ShadButton buttonNamed(WidgetTester tester, String label) {
    return tester.widget<ShadButton>(find.widgetWithText(ShadButton, label));
  }

  for (final combined in [false, true]) {
    Future<void> runExport(
      WidgetTester tester,
      List<DbcExportTable> tables,
      DbcSyncResult result,
    ) async {
      final cfg = _MemoryConfigUtil({'mpq_dir': '/tmp', 'dbc_dir': '/tmp'});
      if (combined) {
        final vm = CombinedExportWorkflowViewModel(
          useCase: _FakeCombinedExportUseCase(
            tables: tables,
            onExecute: (_) async => result,
          ),
          configUtil: cfg,
        );
        addTearDown(vm.dispose);
        await pumpInApp(tester, CombinedExportDialog(vm: vm));
        await vm.start();
      } else {
        final vm = MpqExportWorkflowViewModel(
          useCase: _FakeMpqExportUseCase(
            tables: tables,
            onExecute: (_) async => result,
          ),
          configUtil: cfg,
        );
        addTearDown(vm.dispose);
        await pumpInApp(tester, MpqExportDialog(vm: vm));
        await vm.start();
      }
      await tester.pumpAndSettle();
    }

    testWidgets(
      'Failed exports explain what was preserved (combined $combined)',
      (tester) async {
        await runExport(
          tester,
          sampleTables(),
          const DbcSyncResult(
            operation: DbcSyncOperation.export,
            completed: 1,
            skipped: 1,
            errors: [
              DbcSyncError(
                fileName: 'Spell.dbc',
                stage: DbcSyncStage.writing,
                message: 'read failed',
              ),
            ],
          ),
        );

        expect(find.text('错误'), findsOneWidget);
        expect(find.textContaining('未生成 MPQ 补丁'), findsOneWidget);
        expect(find.textContaining('已有补丁保持不变'), findsOneWidget);
        expect(find.textContaining('Spell.dbc: read failed'), findsOneWidget);
        expect(find.textContaining('跳过 1 个空表'), findsOneWidget);
        expect(
          find.textContaining('已拷贝 1 个 DBC 文件'),
          combined ? findsOneWidget : findsNothing,
        );
        expect(find.text('导出完成'), findsNothing);
        await tester.tap(find.widgetWithText(ShadButton, '确定'));
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'Empty input does not claim an MPQ was generated (combined $combined)',
      (tester) async {
        const empty = DbcSyncResult(
          operation: DbcSyncOperation.export,
          completed: 0,
          skipped: 1,
          errors: [],
        );
        final tables = [
          DbcExportTable(definition: spellDurationDef, recordCount: 0),
        ];
        await runExport(tester, tables, empty);
        expect(
          find.textContaining('未生成 MPQ 补丁', findRichText: true),
          findsWidgets,
        );
        expect(
          find.textContaining('已生成 MPQ 补丁', findRichText: true),
          findsNothing,
        );
        expect(
          find.textContaining('并生成 MPQ 补丁', findRichText: true),
          findsNothing,
        );
      },
    );
  }
  testWidgets('A failed prepare cannot reuse a prior selection or directory', (
    tester,
  ) async {
    final config = _MemoryConfigUtil({'dbc_dir': '/tmp/dbc'});
    final vm = DbcExportWorkflowViewModel(
      useCase: ExportDbcUseCase(
        repository: FakeDbcExportRepository(),
        dbcSyncUtil: DbcSyncUtil(),
      ),
      configUtil: config,
    );
    addTearDown(vm.dispose);
    await vm.prepare();
    expect(vm.selectedExportableItems, isNotEmpty);
    config.failLoad = true;
    await pumpInApp(tester, DbcExportDialog(vm: vm));
    expect(vm.status.value, WorkflowStatus.failed);
    await tester.tap(find.text('确定').last);
    await tester.pumpAndSettle();
    expect(buttonNamed(tester, '导出').enabled, isFalse);
    expect(find.text('请在「设置 → 游戏环境」中配置服务端目录。'), findsNothing);
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await tester.pump();
    await gesture.moveTo(
      tester.getCenter(find.widgetWithText(ShadButton, '导出')),
    );
    await tester.pumpAndSettle();
    expect(find.text('请先在「设置 → 游戏环境」中配置服务端目录'), findsOneWidget);
    expect(vm.outputDirectory.value, isNull);
    expect(vm.items.value, isEmpty);
    await expectLater(vm.start(), throwsA(isA<ValidationException>()));
  });
  test(
    'A fresh prepare is required after a patch export configuration failure',
    () async {
      final config = _MemoryConfigUtil({
        'dbc_dir': '/tmp/dbc',
        'mpq_dir': '/tmp/mpq',
        MpqExportWorkflowViewModel.fileNameConfigKey: 'previous.mpq',
      });
      final mpq = MpqExportWorkflowViewModel(
        useCase: _FakeMpqExportUseCase(tables: sampleTables()),
        configUtil: config,
      );
      final combined = CombinedExportWorkflowViewModel(
        useCase: _FakeCombinedExportUseCase(tables: sampleTables()),
        configUtil: config,
      );
      addTearDown(mpq.dispose);
      addTearDown(combined.dispose);

      await mpq.prepare();
      await combined.prepare();
      expect(mpq.selectedExportableItems, isNotEmpty);
      expect(combined.selectedExportableItems, isNotEmpty);
      config.failLoad = true;
      await expectLater(mpq.prepare(), throwsStateError);
      await expectLater(combined.prepare(), throwsStateError);
      expect(mpq.outputDirectory.value, isNull);
      expect(combined.dbcOutputDirectory.value, isNull);
      expect(combined.mpqOutputDirectory.value, isNull);
      expect(mpq.items.value, isEmpty);
      expect(combined.items.value, isEmpty);
      expect(
        mpq.fileName.value,
        MpqExportWorkflowViewModel.defaultPatchFileName,
      );
      expect(
        combined.fileName.value,
        MpqExportWorkflowViewModel.defaultPatchFileName,
      );
      await expectLater(mpq.start(), throwsA(isA<ValidationException>()));
      await expectLater(combined.start(), throwsA(isA<ValidationException>()));

      config.failLoad = false;
      config.data['mpq_dir'] = '/tmp/new';
      await mpq.prepare();
      await combined.prepare();
      expect(mpq.outputDirectory.value, '/tmp/new');
      expect(combined.mpqOutputDirectory.value, '/tmp/new');
      expect(mpq.selectedExportableItems, isNotEmpty);
      expect(combined.selectedExportableItems, isNotEmpty);
    },
  );

  group('DbcExportDialog', () {
    testWidgets(
      'Shows selected count, scopes select-all to active filter, and preserves cross-filter selections',
      (tester) async {
        final vm = _ScriptedDbcExportViewModel(
          initialItems: [
            DbcExportItem(
              definition: achievementDef,
              recordCount: 10,
              selected: true,
            ),
            DbcExportItem(
              definition: areaTableDef,
              recordCount: 20,
              selected: true,
            ),
            DbcExportItem(
              definition: spellDef,
              recordCount: 30,
              selected: true,
            ),
            DbcExportItem(
              definition: spellDurationDef,
              recordCount: 5,
              selected: true,
            ),
          ],
          outputDir: '/tmp/dbc',
        );
        addTearDown(vm.dispose);

        await pumpInApp(tester, DbcExportDialog(vm: vm));

        expect(find.text('已选 4 / 4 张表'), findsOneWidget);
        expect(find.widgetWithText(ShadButton, '取消全选'), findsOneWidget);
        expect(buttonNamed(tester, '导出').enabled, isTrue);

        // Deselect all when unfiltered.
        await tester.tap(find.widgetWithText(ShadButton, '取消全选'));
        await tester.pumpAndSettle();
        expect(find.text('已选 0 / 4 张表'), findsOneWidget);
        expect(find.widgetWithText(ShadButton, '全选'), findsOneWidget);
        expect(buttonNamed(tester, '导出').enabled, isFalse);

        final gesture = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
        );
        addTearDown(gesture.removePointer);
        await gesture.addPointer(location: Offset.zero);
        await tester.pump();
        await gesture.moveTo(
          tester.getCenter(find.widgetWithText(ShadButton, '导出')),
        );
        await tester.pumpAndSettle();
        expect(find.text('请至少选择一张要导出的表'), findsOneWidget);
        await gesture.moveTo(Offset.zero);
        await tester.pumpAndSettle();

        // Filter to Spell tables and select matching only.
        await tester.enterText(find.byType(ShadInput).first, 'spell');
        await tester.tap(find.widgetWithText(ShadButton, '查询'));
        await tester.pumpAndSettle();
        expect(find.text('已选 0 / 4 张表 · 匹配 2 张（已选 0）'), findsOneWidget);
        expect(find.widgetWithText(ShadButton, '全选匹配项'), findsOneWidget);

        await tester.tap(find.widgetWithText(ShadButton, '全选匹配项'));
        await tester.pumpAndSettle();
        expect(find.text('已选 2 / 4 张表 · 匹配 2 张（已选 2）'), findsOneWidget);
        expect(find.widgetWithText(ShadButton, '取消匹配项'), findsOneWidget);

        // Filter to Achievement and select it as well (cross-filter selection).
        await tester.enterText(find.byType(ShadInput).first, 'achievement');
        await tester.tap(find.widgetWithText(ShadButton, '查询'));
        await tester.pumpAndSettle();
        expect(find.text('已选 2 / 4 张表 · 匹配 1 张（已选 0）'), findsOneWidget);
        expect(find.widgetWithText(ShadButton, '全选匹配项'), findsOneWidget);

        await tester.tap(find.widgetWithText(ShadButton, '全选匹配项'));
        await tester.pumpAndSettle();
        expect(find.text('已选 3 / 4 张表 · 匹配 1 张（已选 1）'), findsOneWidget);

        // Unmatched filter disables select-all matching button.
        await tester.enterText(find.byType(ShadInput).first, 'nonexistent');
        await tester.tap(find.widgetWithText(ShadButton, '查询'));
        await tester.pumpAndSettle();
        expect(find.text('已选 3 / 4 张表 · 匹配 0 张（已选 0）'), findsOneWidget);
        expect(buttonNamed(tester, '全选匹配项').enabled, isFalse);

        // Clear search restores full list and combined selection count.
        await tester.tap(find.widgetWithText(ShadButton, '重置'));
        await tester.pumpAndSettle();
        expect(find.text('已选 3 / 4 张表'), findsOneWidget);
        expect(find.widgetWithText(ShadButton, '全选'), findsOneWidget);
        expect(
          vm.items.value
              .firstWhere((item) => item.tableName == areaTableDef.tableName)
              .selected,
          isFalse,
        );
      },
    );

    testWidgets(
      'Displays cancelled feedback and supports returning to selection',
      (tester) async {
        final completer = Completer<void>();
        late _ScriptedDbcExportViewModel vm;
        vm = _ScriptedDbcExportViewModel(
          initialItems: [
            DbcExportItem(
              definition: achievementDef,
              recordCount: 10,
              selected: true,
            ),
            DbcExportItem(
              definition: areaTableDef,
              recordCount: 20,
              selected: true,
            ),
          ],
          outputDir: '/tmp/dbc',
          onStart: () async {
            vm.status.value = WorkflowStatus.running;
            vm.progress.value = 0.5;
            vm.progressMessage.value = const FoxyMessage.literal(
              'Achievement.dbc',
            );
            await completer.future;
          },
          onCancel: () async {
            vm.status.value = WorkflowStatus.cancelling;
          },
        );
        addTearDown(vm.dispose);

        await pumpInApp(tester, DbcExportDialog(vm: vm));

        await tester.tap(find.widgetWithText(ShadButton, '导出'));
        await tester.pump();
        expect(find.text('正在导出 DBC'), findsOneWidget);

        await tester.tap(find.widgetWithText(ShadButton, '取消导出'));
        await tester.pump();
        expect(find.text('正在取消'), findsOneWidget);

        vm.result.value = const DbcSyncResult(
          operation: DbcSyncOperation.export,
          completed: 2,
          skipped: 0,
          errors: [
            DbcSyncError(
              fileName: 'Achievement.dbc',
              stage: DbcSyncStage.committing,
              message: 'copy failed',
            ),
          ],
          cancelled: true,
        );
        vm.status.value = WorkflowStatus.cancelled;
        completer.complete();
        await tester.pumpAndSettle();

        expect(find.text('导出已取消'), findsOneWidget);
        expect(find.text('DBC 导出已取消。'), findsOneWidget);
        expect(find.text('已拷贝 2 个 DBC 文件。'), findsOneWidget);
        expect(find.textContaining('已写入'), findsNothing);

        // Return to table selection with previous selection intact.
        await tester.tap(find.widgetWithText(ShadButton, '重新选择'));
        await tester.pumpAndSettle();
        expect(find.text('导出 DBC'), findsOneWidget);
        expect(find.text('已选 2 / 2 张表'), findsOneWidget);
      },
    );

    testWidgets('Reports export failure in a blocking error dialog', (
      tester,
    ) async {
      late _ScriptedDbcExportViewModel vm;
      vm = _ScriptedDbcExportViewModel(
        initialItems: [
          DbcExportItem(definition: spellDef, recordCount: 30, selected: true),
        ],
        outputDir: '/tmp/dbc',
        onStart: () async {
          vm.errorMessage.value = FoxyTexts.msg.errors.detail(
            '导出失败：Spell.dbc: disk full',
          );
          vm.status.value = WorkflowStatus.failed;
        },
      );
      addTearDown(vm.dispose);

      await pumpInApp(tester, DbcExportDialog(vm: vm));

      await tester.tap(find.widgetWithText(ShadButton, '导出'));
      await tester.pumpAndSettle();

      expect(find.text('错误'), findsOneWidget);
      expect(find.textContaining('disk full'), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      expect(find.text('导出 DBC'), findsOneWidget);
      expect(find.text('已选 1 / 1 张表'), findsOneWidget);
    });
  });

  group('MpqExportDialog', () {
    testWidgets(
      'Allows submitting blank MPQ file name with default fallback and supports cross-filter selection',
      (tester) async {
        final executedPaths = <String>[];
        final useCase = _FakeMpqExportUseCase(
          tables: sampleTables(),
          onExecute: (input) async {
            executedPaths.add(input.mpqFilePath);
            return const DbcSyncResult(
              operation: DbcSyncOperation.export,
              completed: 2,
              skipped: 0,
              errors: [],
            );
          },
        );
        final vm = MpqExportWorkflowViewModel(
          useCase: useCase,
          configUtil: _MemoryConfigUtil({'mpq_dir': '/tmp/mpq'}),
        );
        addTearDown(vm.dispose);

        await pumpInApp(tester, MpqExportDialog(vm: vm));

        expect(find.text('已选 4 / 4 张表'), findsOneWidget);

        // Clear file name: button stays enabled and shows fallback hint.
        await tester.enterText(find.byType(ShadInput).first, '   ');
        await tester.pumpAndSettle();
        expect(
          find.text(
            '留空将使用默认文件名 ${MpqExportWorkflowViewModel.defaultPatchFileName}',
          ),
          findsOneWidget,
        );
        expect(buttonNamed(tester, '导出').enabled, isTrue);

        // Deselect all, filter to spell, select matching only, then reset.
        await tester.tap(find.widgetWithText(ShadButton, '取消全选'));
        await tester.pumpAndSettle();
        expect(find.text('已选 0 / 4 张表'), findsOneWidget);
        expect(buttonNamed(tester, '导出').enabled, isFalse);

        await tester.enterText(find.byType(ShadInput).at(1), 'spell');
        await tester.tap(find.widgetWithText(ShadButton, '查询'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ShadButton, '全选匹配项'));
        await tester.pumpAndSettle();
        expect(find.text('已选 2 / 4 张表 · 匹配 2 张（已选 2）'), findsOneWidget);

        await tester.tap(find.widgetWithText(ShadButton, '重置'));
        await tester.pumpAndSettle();
        expect(find.text('已选 2 / 4 张表'), findsOneWidget);

        // Submitting with blank input exports using the default patch file name.
        await tester.tap(find.widgetWithText(ShadButton, '导出'));
        await tester.pumpAndSettle();
        expect(executedPaths, [
          p.join('/tmp/mpq', MpqExportWorkflowViewModel.defaultPatchFileName),
        ]);
        expect(find.text('导出完成'), findsOneWidget);
        expect(
          find.textContaining(MpqExportWorkflowViewModel.defaultPatchFileName),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Shows cancelled feedback and handles validation failure cleanly',
      (tester) async {
        final completer = Completer<DbcSyncResult>();
        var shouldFail = false;
        final useCase = _FakeMpqExportUseCase(
          tables: sampleTables(),
          onExecute: (input) {
            if (shouldFail) {
              return Future<DbcSyncResult>.error(
                ValidationException('the MPQ file name must end with .mpq'),
              );
            }
            return completer.future;
          },
        );
        final vm = MpqExportWorkflowViewModel(
          useCase: useCase,
          configUtil: _MemoryConfigUtil({'mpq_dir': '/tmp/mpq'}),
        );
        addTearDown(vm.dispose);

        await pumpInApp(tester, MpqExportDialog(vm: vm));

        await tester.tap(find.widgetWithText(ShadButton, '导出'));
        await tester.pump();
        await tester.tap(find.widgetWithText(ShadButton, '取消导出'));
        await tester.pump();

        completer.complete(
          const DbcSyncResult(
            operation: DbcSyncOperation.export,
            completed: 0,
            skipped: 0,
            errors: [],
            cancelled: true,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('导出已取消'), findsOneWidget);
        expect(find.text('MPQ 补丁导出已取消。'), findsOneWidget);

        await tester.tap(find.widgetWithText(ShadButton, '重新选择'));
        await tester.pumpAndSettle();

        shouldFail = true;
        await tester.enterText(find.byType(ShadInput).first, 'invalid_name');
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ShadButton, '导出'));
        await tester.pumpAndSettle();

        expect(find.text('错误'), findsOneWidget);
        await tester.tap(find.widgetWithText(ShadButton, '确定'));
        await tester.pumpAndSettle();
        expect(find.text('导出 MPQ 补丁'), findsOneWidget);
      },
    );
  });

  group('CombinedExportDialog', () {
    testWidgets(
      'Aligns blank MPQ file name, filtered select-all, cancelled state, and failure handling',
      (tester) async {
        final executedInputs = <CombinedExportInput>[];
        late Completer<DbcSyncResult> completer;
        var mode = 'cancel';
        final useCase = _FakeCombinedExportUseCase(
          tables: sampleTables(),
          onExecute: (input) {
            executedInputs.add(input);
            if (mode == 'cancel') {
              completer = Completer<DbcSyncResult>();
              return completer.future;
            }
            if (mode == 'fail') {
              return Future<DbcSyncResult>.value(
                const DbcSyncResult(
                  operation: DbcSyncOperation.export,
                  completed: 0,
                  skipped: 0,
                  errors: [
                    DbcSyncError(
                      fileName: 'Achievement.dbc',
                      stage: DbcSyncStage.writing,
                      message: 'permission denied',
                    ),
                  ],
                ),
              );
            }
            return Future<DbcSyncResult>.value(
              const DbcSyncResult(
                operation: DbcSyncOperation.export,
                completed: 1,
                skipped: 0,
                errors: [],
              ),
            );
          },
        );
        final vm = CombinedExportWorkflowViewModel(
          useCase: useCase,
          configUtil: _MemoryConfigUtil({
            'dbc_dir': '/tmp/dbc',
            'mpq_dir': '/tmp/mpq',
          }),
        );
        addTearDown(vm.dispose);

        await pumpInApp(tester, CombinedExportDialog(vm: vm));

        expect(find.text('已选 4 / 4 张表'), findsOneWidget);

        // Clear MPQ file name: stays enabled with fallback hint.
        await tester.enterText(find.byType(ShadInput).first, '');
        await tester.pumpAndSettle();
        expect(
          find.text(
            '留空将使用默认文件名 ${MpqExportWorkflowViewModel.defaultPatchFileName}',
          ),
          findsOneWidget,
        );
        expect(buttonNamed(tester, '导出').enabled, isTrue);

        // Select only Achievement across filter and reset.
        await tester.tap(find.widgetWithText(ShadButton, '取消全选'));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(ShadInput).at(1), 'achievement');
        await tester.tap(find.widgetWithText(ShadButton, '查询'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ShadButton, '全选匹配项'));
        await tester.pumpAndSettle();
        expect(find.text('已选 1 / 4 张表 · 匹配 1 张（已选 1）'), findsOneWidget);

        await tester.tap(find.widgetWithText(ShadButton, '重置'));
        await tester.pumpAndSettle();
        expect(find.text('已选 1 / 4 张表'), findsOneWidget);

        // Trigger export then cancel.
        await tester.tap(find.widgetWithText(ShadButton, '导出'));
        await tester.pump();
        await tester.tap(find.widgetWithText(ShadButton, '取消导出'));
        await tester.pump();

        completer.complete(
          const DbcSyncResult(
            operation: DbcSyncOperation.export,
            completed: 1,
            skipped: 0,
            errors: [],
            cancelled: true,
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('导出已取消'), findsOneWidget);
        expect(find.text('一键导出已取消。'), findsOneWidget);
        expect(find.text('已拷贝 1 个 DBC 文件。'), findsOneWidget);
        expect(find.textContaining('已写入'), findsNothing);
        expect(find.textContaining('未生成 MPQ'), findsNothing);

        // Return to selection, trigger failure, then dismiss error.
        await tester.tap(find.widgetWithText(ShadButton, '重新选择'));
        await tester.pumpAndSettle();
        expect(find.text('已选 1 / 4 张表'), findsOneWidget);
        mode = 'fail';
        await tester.tap(find.widgetWithText(ShadButton, '导出'));
        await tester.pumpAndSettle();
        expect(find.text('错误'), findsOneWidget);
        expect(find.textContaining('permission denied'), findsOneWidget);

        await tester.tap(find.widgetWithText(ShadButton, '确定'));
        await tester.pumpAndSettle();

        // Retry succeeds using default MPQ patch file name.
        mode = 'success';
        await tester.tap(find.widgetWithText(ShadButton, '导出'));
        await tester.pumpAndSettle();
        expect(
          executedInputs.last.mpqFilePath,
          p.join('/tmp/mpq', MpqExportWorkflowViewModel.defaultPatchFileName),
        );
        expect(executedInputs.last.definitions, [achievementDef]);
        expect(find.text('导出完成'), findsOneWidget);
      },
    );
  });
}

final class _FakeCombinedExportUseCase extends CombinedExportUseCase {
  final List<DbcExportTable> tables;
  final Future<DbcSyncResult> Function(CombinedExportInput input)? onExecute;
  var _running = false;

  _FakeCombinedExportUseCase({required this.tables, this.onExecute})
    : super.protected();

  @override
  bool get isRunning => _running;

  @override
  Future<void> cancel() async {}

  @override
  Future<DbcSyncResult> execute(CombinedExportInput input) async {
    _running = true;
    try {
      return await (onExecute?.call(input) ??
          Future.value(
            const DbcSyncResult(
              operation: DbcSyncOperation.export,
              completed: 1,
              skipped: 0,
              errors: [],
            ),
          ));
    } finally {
      _running = false;
    }
  }

  @override
  Future<List<DbcExportTable>> loadTables() async => tables;
}

final class _FakeMpqExportUseCase extends MpqExportUseCase {
  final List<DbcExportTable> tables;
  final Future<DbcSyncResult> Function(MpqExportInput input)? onExecute;
  var _running = false;

  _FakeMpqExportUseCase({required this.tables, this.onExecute})
    : super.protected();

  @override
  bool get isRunning => _running;

  @override
  Future<void> cancel() async {}

  @override
  Future<DbcSyncResult> execute(MpqExportInput input) async {
    _running = true;
    try {
      return await (onExecute?.call(input) ??
          Future.value(
            const DbcSyncResult(
              operation: DbcSyncOperation.export,
              completed: 1,
              skipped: 0,
              errors: [],
            ),
          ));
    } finally {
      _running = false;
    }
  }

  @override
  Future<List<DbcExportTable>> loadTables() async => tables;
}

final class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;

  bool failLoad = false;
  _MemoryConfigUtil(this.data);

  @override
  String get configPath => 'memory:config.yaml';

  @override
  Future<Map<String, dynamic>> load() async {
    if (failLoad) throw StateError('config unavailable');
    return Map<String, dynamic>.of(data);
  }

  @override
  Future<void> update(Map<String, dynamic> values) async {
    data.addAll(values);
  }
}

final class _ScriptedDbcExportViewModel extends DbcExportWorkflowViewModel {
  final List<DbcExportItem> initialItems;
  final String? outputDir;
  final Future<void> Function()? onStart;
  final Future<void> Function()? onCancel;

  _ScriptedDbcExportViewModel({
    required this.initialItems,
    this.outputDir,
    this.onStart,
    this.onCancel,
  }) : super(
         useCase: ExportDbcUseCase(
           repository: FakeDbcExportRepository(defaultCount: 0),
           dbcSyncUtil: DbcSyncUtil(),
           mysqlConfigProvider: () =>
               const MysqlConfig(database: 'acore_world', password: ''),
         ),
         configUtil: _MemoryConfigUtil({}),
       );

  @override
  Future<void> cancel() async {
    if (onCancel != null) {
      await onCancel!();
      return;
    }
    status.value = WorkflowStatus.cancelling;
  }

  @override
  Future<void> prepare() async {
    outputDirectory.value = outputDir;
    items.value = List<DbcExportItem>.of(initialItems);
    status.value = WorkflowStatus.idle;
    loadingTables.value = false;
  }

  @override
  Future<void> start() async {
    if (onStart != null) {
      await onStart!();
      return;
    }
    status.value = WorkflowStatus.succeeded;
  }
}
