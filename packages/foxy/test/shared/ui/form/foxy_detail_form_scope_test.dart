import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/use_case/check_dbc_reminder_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/import_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/mpq_export_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy/feature/shell/page/scaffold/scaffold_page.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals.dart';

import '../../../feature/data_sync/support/fake_dbc_export_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late RootStackRouter router;
  late DbcImportWorkflowViewModel importVm;
  late DbcExportWorkflowViewModel exportVm;
  late MpqExportWorkflowViewModel mpqVm;
  late CombinedExportWorkflowViewModel combinedVm;

  setUp(() async {
    await GetIt.instance.reset();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('window_manager'),
          (_) async => false,
        );
    final config = _MemoryConfigUtil();
    final sync = DbcSyncUtil();
    final repository = FakeDbcExportRepository(defaultCount: 0);
    importVm = DbcImportWorkflowViewModel(
      useCase: ImportDbcUseCase(configUtil: config, dbcSyncUtil: sync),
      configUtil: config,
    );
    exportVm = DbcExportWorkflowViewModel(
      useCase: ExportDbcUseCase(repository: repository, dbcSyncUtil: sync),
      configUtil: config,
    );
    mpqVm = MpqExportWorkflowViewModel(
      useCase: MpqExportUseCase(repository: repository, dbcSyncUtil: sync),
      configUtil: config,
    );
    combinedVm = CombinedExportWorkflowViewModel(
      useCase: _CombinedExportUseCase(),
      configUtil: config,
    );
    GetIt.instance.registerSingleton(importVm);
    GetIt.instance.registerSingleton(exportVm);
    GetIt.instance.registerSingleton(mpqVm);
    GetIt.instance.registerSingleton(combinedVm);
    GetIt.instance.registerSingleton(
      FeatureStateViewModel(repository: FeatureRepository()),
    );
    GetIt.instance.registerSingleton<SetupStatusViewModel>(
      _CompleteSetupViewModel(configUtil: config),
    );
    GetIt.instance.registerSingleton(RouterFacade());
    GetIt.instance.registerSingleton(
      CheckDbcReminderUseCase(configUtil: config, checkTables: () async => []),
    );
  });

  tearDown(() async {
    importVm.dispose();
    exportVm.dispose();
    mpqVm.dispose();
    combinedVm.dispose();
    await GetIt.instance.reset();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('window_manager'), null);
  });

  Future<void> pumpScaffold(
    WidgetTester tester,
    Widget child, {
    ValueNotifier<FoxyTexts>? language,
  }) async {
    router = RootStackRouter.build(
      navigatorKey: FoxyRouter.router.navigatorKey,
      routes: [
        NamedRouteDef(
          name: 'ScaffoldRoute',
          path: '/',
          builder: (_, _) => const ScaffoldPage(),
          children: [
            NamedRouteDef(
              name: 'DetailRoute',
              path: '',
              builder: (_, _) => child,
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final app = ShadApp.router(routerConfig: router.config());
    await tester.pumpWidget(
      language == null
          ? app
          : ValueListenableBuilder(
              valueListenable: language,
              child: app,
              builder: (_, texts, child) =>
                  FoxyTextScope(texts: texts, child: child!),
            ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> pressSave(WidgetTester tester) async {
    final modifier = Platform.isMacOS
        ? LogicalKeyboardKey.metaLeft
        : LogicalKeyboardKey.controlLeft;
    await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
    await tester.sendKeyUpEvent(modifier);
  }

  test(
    'FieldControllerMixin tracks edits, reverts, and partial clean sync',
    () {
      final vm = _FakeDetailViewModel();
      addTearDown(vm.dispose);

      vm.nameController.init('狼');
      vm.countController.init(10);
      vm.enumController.init(1);
      expect(vm.hasUnsavedChanges, isFalse);

      vm.markClean();
      expect(vm.hasUnsavedChanges, isFalse);

      vm.nameController.controller.text = '霜狼';
      expect(vm.hasUnsavedChanges, isTrue);

      vm.nameController.controller.text = '狼';
      expect(vm.hasUnsavedChanges, isFalse);

      vm.enumController.init(2);
      expect(vm.hasUnsavedChanges, isTrue);
      vm.enumController.init(1);
      expect(vm.hasUnsavedChanges, isFalse);

      vm.countController.controller.text = '20';
      vm.nameController.init('本地化名称');
      vm.syncCleanSnapshot(vm.nameController);
      expect(vm.hasUnsavedChanges, isTrue);

      vm.countController.controller.text = '10';
      expect(vm.hasUnsavedChanges, isFalse);
    },
  );

  testWidgets('Cmd/Ctrl+S saves the currently visible detail tab only', (
    tester,
  ) async {
    final tab0Vm = _FakeDetailViewModel()..nameController.init('初始值');
    final tab1Vm = _FakeDetailViewModel()..nameController.init('补充初始值');
    addTearDown(tab0Vm.dispose);
    addTearDown(tab1Vm.dispose);

    var tab0Saves = 0;
    var tab1Saves = 0;

    await pumpScaffold(
      tester,
      ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FoxyTab(
            tabs: const [Text('主表'), Text('补充')],
            contents: [
              FoxyDetailFormScope(
                viewModel: tab0Vm,
                loading: tab0Vm.loading,
                submitting: tab0Vm.submitting,
                errorMessage: tab0Vm.errorMessage,
                onSave: () async {
                  tab0Vm.submitting.value = true;
                  tab0Saves++;
                  tab0Vm.submitting.value = false;
                },
                child: FoxyStringInput(
                  controller: tab0Vm.nameController,
                  placeholder: 'name',
                ),
              ),
              FoxyDetailFormScope(
                viewModel: tab1Vm,
                loading: tab1Vm.loading,
                submitting: tab1Vm.submitting,
                errorMessage: tab1Vm.errorMessage,
                onSave: () async {
                  tab1Vm.submitting.value = true;
                  tab1Saves++;
                  tab1Vm.submitting.value = false;
                },
                child: FoxyStringInput(
                  controller: tab1Vm.nameController,
                  placeholder: 'addon',
                ),
              ),
            ],
          ),
        ],
      ),
    );

    await tester.enterText(find.byType(EditableText).first, '已修改');
    await tester.pump();
    expect(tab0Vm.hasUnsavedChanges, isTrue);

    await pressSave(tester);
    await tester.pumpAndSettle();
    expect(tab0Saves, 1);
    expect(tab1Saves, 0);
    expect(tab0Vm.hasUnsavedChanges, isFalse);
    expect(find.text('保存成功'), findsOneWidget);

    await tester.tap(find.text('补充'));
    await tester.pumpAndSettle();

    await pressSave(tester);
    await tester.pumpAndSettle();
    expect(tab0Saves, 1);
    expect(tab1Saves, 1);

    for (final busy in [tab1Vm.loading, tab1Vm.submitting]) {
      busy.value = true;
      await tester.pump();
      await pressSave(tester);
      expect(tab0Saves, 1);
      expect(tab1Saves, 1);
      busy.value = false;
    }
  });

  testWidgets('Leaving a dirty detail form prompts before navigating', (
    tester,
  ) async {
    final vm = _FakeDetailViewModel()..nameController.init('初始名称');
    addTearDown(vm.dispose);

    await pumpScaffold(
      tester,
      FoxyDetailFormScope(
        viewModel: vm,
        loading: vm.loading,
        submitting: vm.submitting,
        errorMessage: vm.errorMessage,
        onSave: () async {
          vm.submitting.value = true;
          vm.errorMessage.value = null;
          vm.submitting.value = false;
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FoxyStringInput(
            controller: vm.nameController,
            placeholder: 'name',
          ),
        ),
      ),
    );

    final facade = GetIt.instance.get<RouterFacade>();
    expect(facade.activeMenu, RouterMenu.dashboard);

    // Clean form navigates without confirmation.
    await tester.tap(find.byIcon(RouterMenu.more.icon));
    await tester.pumpAndSettle();
    expect(facade.activeMenu, RouterMenu.more);

    // Edit form to make it dirty, then try leaving via sidebar.
    await tester.enterText(find.byType(EditableText), '改过但未保存');
    await tester.pump();
    expect(vm.hasUnsavedChanges, isTrue);

    await tester.tap(find.byIcon(RouterMenu.setting.icon));
    await tester.pumpAndSettle();
    expect(find.text('未保存的更改'), findsOneWidget);

    // Staying cancels navigation.
    await tester.tap(find.text('留下'));
    await tester.pumpAndSettle();
    expect(facade.activeMenu, RouterMenu.more);

    // Discarding proceeds with navigation.
    await tester.tap(find.byIcon(RouterMenu.setting.icon));
    await tester.pumpAndSettle();
    await tester.tap(find.text('放弃更改'));
    await tester.pumpAndSettle();
    expect(facade.activeMenu, RouterMenu.setting);
  });

  for (final shortcut in [true, false]) {
    testWidgets(
      'Edits during a ${shortcut ? 'shortcut' : 'button'} save remain dirty until reverted to the submitted value',
      (tester) async {
        final vm = _FakeDetailViewModel()..nameController.init('initial');
        addTearDown(vm.dispose);
        final pending = Completer<void>();
        String? submitted;
        await pumpScaffold(
          tester,
          FoxyDetailFormScope(
            viewModel: vm,
            loading: vm.loading,
            submitting: vm.submitting,
            errorMessage: vm.errorMessage,
            onSave: () async {
              vm.submitting.value = true;
              submitted = vm.nameController.collect();
              await pending.future;
              vm.submitting.value = false;
            },
            child: FoxyStringInput(
              controller: vm.nameController,
              placeholder: 'name',
            ),
          ),
        );

        final input = find.byType(EditableText);
        await tester.enterText(input, 'A');
        await tester.pump();
        if (shortcut) {
          await pressSave(tester);
        } else {
          await tester.tap(find.text('保存'));
        }
        await tester.pump();
        expect(submitted, 'A');
        await tester.enterText(input, 'B');
        pending.complete();
        await tester.pumpAndSettle();
        expect(vm.nameController.collect(), 'B');
        expect(vm.hasUnsavedChanges, isTrue);
        expect(vm.dirtyListenable.value, isTrue);
        await tester.enterText(input, 'A');
        await tester.pump();
        expect(vm.hasUnsavedChanges, isFalse);
        expect(vm.dirtyListenable.value, isFalse);
      },
    );
  }

  testWidgets(
    'Switching edition preserves the draft and translates each queued error once',
    (tester) async {
      final vm = _FakeDetailViewModel()..nameController.init('old');
      final language = ValueNotifier(FoxyTexts.chinese);
      addTearDown(vm.dispose);
      addTearDown(language.dispose);
      var saves = 0;
      await pumpScaffold(
        tester,
        FoxyDetailFormScope(
          viewModel: vm,
          loading: vm.loading,
          submitting: vm.submitting,
          errorMessage: vm.errorMessage,
          onSave: () async {
            saves++;
            throw const DuplicateKeyException('duplicate key');
          },
          child: FoxyStringInput(
            controller: vm.nameController,
            placeholder: 'name',
          ),
        ),
        language: language,
      );
      await tester.enterText(find.byType(EditableText), 'draft');
      await tester.pump();
      await pressSave(tester);
      await tester.pumpAndSettle();
      expect(find.text('保存失败：相同主键的记录已存在'), findsOneWidget);
      DialogUtil.instance.errorMessage(FoxyTexts.msg.errors.busy);
      language.value = FoxyTexts.english;
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Could not save. A record with this primary key already exists.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.text('An operation is already in progress.'), findsOneWidget);
      language.value = LanguageEdition.community('en-US', {
        'errors.yaml': 'busy: Please wait',
      }).texts;
      await tester.pumpAndSettle();
      expect(find.text('Please wait'), findsOneWidget);
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      language.value = FoxyTexts.english;
      await tester.pumpAndSettle();
      expect(find.text('Error'), findsNothing);
      expect(find.text('Save'), findsOneWidget);
      expect(find.text('draft'), findsOneWidget);
      expect(vm.hasUnsavedChanges, isTrue);
      expect(saves, 1);
    },
  );

  testWidgets('Failed save shows the mapped error and keeps the form dirty', (
    tester,
  ) async {
    final vm = _FakeDetailViewModel()..nameController.init('原值');
    addTearDown(vm.dispose);

    await pumpScaffold(
      tester,
      FoxyDetailFormScope(
        viewModel: vm,
        loading: vm.loading,
        submitting: vm.submitting,
        errorMessage: vm.errorMessage,
        onSave: () async {
          const error = DuplicateKeyException('duplicate key');
          vm.submitting.value = true;
          vm.errorMessage.value = FoxyExceptions.describe(error);
          vm.submitting.value = false;
          throw error;
        },
        child: FoxyStringInput(
          controller: vm.nameController,
          placeholder: 'name',
        ),
      ),
    );

    await tester.enterText(find.byType(EditableText), '新值');
    await tester.pump();
    expect(vm.hasUnsavedChanges, isTrue);

    await pressSave(tester);
    await tester.pumpAndSettle();
    expect(vm.hasUnsavedChanges, isTrue);
    expect(find.text('保存失败：相同主键的记录已存在'), findsOneWidget);
    expect(find.text('保存成功'), findsNothing);
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.text('错误'), findsNothing);
  });

  for (final fails in [false, true]) {
    testWidgets(
      'A late save ${fails ? 'failure' : 'success'} shows no feedback after disposal',
      (tester) async {
        final vm = _FakeDetailViewModel();
        final visible = ValueNotifier(true);
        final pending = Completer<void>();
        addTearDown(vm.dispose);
        addTearDown(visible.dispose);

        await pumpScaffold(
          tester,
          ValueListenableBuilder(
            valueListenable: visible,
            builder: (_, show, child) =>
                show ? child! : const SizedBox.shrink(),
            child: FoxyDetailFormScope(
              viewModel: vm,
              loading: vm.loading,
              submitting: vm.submitting,
              errorMessage: vm.errorMessage,
              onSave: () => pending.future,
              child: const SizedBox.shrink(),
            ),
          ),
        );

        await tester.tap(find.text('保存'));
        await tester.pump();
        expect(find.text('保存成功'), findsNothing);
        visible.value = false;
        await tester.pump();
        expect(find.byType(FoxyDetailFormScope), findsNothing);
        if (fails) {
          pending.completeError(const ValidationException('invalid form'));
        } else {
          pending.complete();
        }
        await tester.pumpAndSettle();
        expect(find.text('保存成功'), findsNothing);
        expect(find.text('错误'), findsNothing);
      },
    );
  }

  testWidgets(
    'FoxyDetailPageLayout pins record context and form tabs pin Save/dirty bar',
    (tester) async {
      final vm = _FakeDetailViewModel()..nameController.init('狼');
      addTearDown(vm.dispose);

      var saves = 0;
      await pumpScaffold(
        tester,
        FoxyDetailPageLayout(
          title: '生物详情',
          persistedKey: 123,
          recordKey: '#123',
          recordName: '狼',
          child: FoxyTab(
            tabs: const [Text('生物模板'), Text('击杀掉落')],
            contents: [
              FoxyDetailFormScope(
                viewModel: vm,
                loading: vm.loading,
                submitting: vm.submitting,
                errorMessage: vm.errorMessage,
                onSave: () async {
                  vm.submitting.value = true;
                  saves++;
                  vm.submitting.value = false;
                },
                child: SingleChildScrollView(
                  child: FoxyStringInput(
                    controller: vm.nameController,
                    placeholder: 'name',
                  ),
                ),
              ),
              const SingleChildScrollView(
                child: SizedBox(height: 100, child: Text('掉落子表')),
              ),
            ],
          ),
        ),
      );

      expect(find.text('生物详情'), findsOneWidget);
      expect(find.text('#123'), findsOneWidget);
      expect(find.text('未保存'), findsNothing);
      expect(find.text('保存'), findsOneWidget);

      await tester.enterText(find.byType(EditableText).first, '霜狼');
      await tester.pump();
      expect(find.text('未保存'), findsOneWidget);

      // Switching to a sub-table tab leaves only sub-table UI visible.
      await tester.tap(find.text('击杀掉落'));
      await tester.pumpAndSettle();
      expect(find.text('掉落子表'), findsOneWidget);
      expect(find.text('保存'), findsNothing);

      // Switching back restores the form tab's pinned Save bar & dirty badge.
      await tester.tap(find.text('生物模板'));
      await tester.pumpAndSettle();
      expect(find.text('未保存'), findsOneWidget);

      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();
      expect(saves, 1);
      expect(find.text('未保存'), findsNothing);
      expect(find.text('保存成功'), findsOneWidget);
    },
  );

  testWidgets(
    'FoxyDetailFormScope displays FoxyLoadingIndicator while loading',
    (tester) async {
      final vm = _FakeDetailViewModel();
      addTearDown(vm.dispose);

      await pumpScaffold(
        tester,
        FoxyDetailFormScope(
          viewModel: vm,
          loading: vm.loading,
          submitting: vm.submitting,
          errorMessage: vm.errorMessage,
          onSave: () async {},
          child: FoxyStringInput(
            controller: vm.nameController,
            placeholder: 'name',
          ),
        ),
      );

      expect(find.byType(FoxyStringInput), findsOneWidget);

      vm.loading.value = true;
      await tester.pump();

      expect(find.byType(FoxyLoadingIndicator), findsOneWidget);
      expect(find.byType(FoxyStringInput), findsNothing);

      vm.loading.value = false;
      await tester.pumpAndSettle();

      expect(find.byType(FoxyLoadingIndicator), findsNothing);
      expect(find.byType(FoxyStringInput), findsOneWidget);
    },
  );

  testWidgets(
    'Failed loading blocks both save paths until a successful reload',
    (tester) async {
      final vm = _FakeDetailViewModel();
      addTearDown(vm.dispose);
      vm.loaded.value = false;
      vm.errorMessage.value = FoxyTexts.msg.errors.detail('记录不存在');
      var saves = 0;
      await pumpScaffold(
        tester,
        FoxyDetailFormScope(
          viewModel: vm,
          loading: vm.loading,
          submitting: vm.submitting,
          errorMessage: vm.errorMessage,
          onSave: () async {
            saves++;
          },
          child: const SizedBox.shrink(),
        ),
      );
      final button = find.ancestor(
        of: find.text('保存'),
        matching: find.byType(ShadButton),
      );
      expect(tester.widget<ShadButton>(button).enabled, isFalse);
      await pressSave(tester);
      await tester.pump();
      expect(saves, 0);
      vm.loaded.value = true;
      vm.errorMessage.value = null;
      await tester.pump();
      expect(tester.widget<ShadButton>(button).enabled, isTrue);
      await pressSave(tester);
      await tester.pump();
      expect(saves, 1);
    },
  );

  testWidgets('FoxyDetailFormScope disables Save and Cancel while submitting', (
    tester,
  ) async {
    final vm = _FakeDetailViewModel();
    addTearDown(vm.dispose);

    await pumpScaffold(
      tester,
      FoxyDetailFormScope(
        viewModel: vm,
        loading: vm.loading,
        submitting: vm.submitting,
        errorMessage: vm.errorMessage,
        onSave: () async {},
        child: FoxyStringInput(
          controller: vm.nameController,
          placeholder: 'name',
        ),
      ),
    );

    final cancelFinder = find.ancestor(
      of: find.text('取消'),
      matching: find.byType(ShadButton),
    );
    final saveFinder = find.ancestor(
      of: find.text('保存'),
      matching: find.byType(ShadButton),
    );

    expect(tester.widget<ShadButton>(cancelFinder).enabled, isTrue);
    expect(tester.widget<ShadButton>(saveFinder).enabled, isTrue);

    vm.submitting.value = true;
    await tester.pump();

    final savingFinder = find.ancestor(
      of: find.text('保存中'),
      matching: find.byType(ShadButton),
    );
    expect(tester.widget<ShadButton>(savingFinder).enabled, isFalse);
    expect(tester.widget<ShadButton>(cancelFinder).enabled, isFalse);

    vm.submitting.value = false;
    await tester.pump();

    expect(tester.widget<ShadButton>(saveFinder).enabled, isTrue);
    expect(tester.widget<ShadButton>(cancelFinder).enabled, isTrue);
  });

  testWidgets(
    'FoxyDetailFormScope separates scrolling content from floating action bar and keeps the last row interactive at bottom',
    (tester) async {
      final vm = _FakeDetailViewModel();
      final lastFieldController = vm.registerController(
        StringFieldController(),
      );
      lastFieldController.init('末行原值');
      addTearDown(vm.dispose);

      final scrollController = ScrollController();
      addTearDown(scrollController.dispose);

      await pumpScaffold(
        tester,
        FoxyDetailPageLayout(
          title: '物品详情',
          persistedKey: 647,
          recordKey: '#647',
          recordName: 'Destiny',
          child: FoxyTab(
            tabs: const [Text('基本信息')],
            contents: [
              FoxyDetailFormScope(
                viewModel: vm,
                loading: vm.loading,
                submitting: vm.submitting,
                errorMessage: vm.errorMessage,
                onSave: () async {},
                child: SingleChildScrollView(
                  key: const ValueKey('detail-form-scroll'),
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(
                    vertical: FoxyTheme.spacingLg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: FoxyTheme.spacingLg,
                    children: [
                      for (var i = 0; i < 6; i++)
                        FoxyFormSection(
                          title: '分组 $i',
                          children: [
                            SizedBox(height: 180, child: Text('区域内容 $i')),
                          ],
                        ),
                      FoxyFormSection(
                        title: '末尾分组',
                        children: [
                          FoxyFormItem(
                            key: const ValueKey('last-form-row'),
                            label: '末行字段',
                            child: FoxyStringInput(
                              key: const ValueKey('last-form-input'),
                              controller: lastFieldController,
                              placeholder: 'last_field',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );

      final scrollViewportRect = tester.getRect(
        find.byKey(const ValueKey('detail-form-scroll')),
      );
      final actionBarRect = tester.getRect(
        find.byKey(const ValueKey('foxy-detail-form-action-bar')),
      );
      // Floating action bar sits strictly below the scroll viewport with a
      // clear spacingMd gap rather than touching or overlapping form cards.
      expect(
        actionBarRect.top - scrollViewportRect.bottom,
        FoxyTheme.spacingMd,
      );
      // Overflowing scroll viewport shows the bottom fade scrim mid-scroll.
      expect(
        find.byKey(const ValueKey('foxy-detail-form-bottom-fade')),
        findsOneWidget,
      );

      // Scroll all the way to the bottom and verify the fade clears and the
      // last form row is completely visible and editable above the action bar.
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('foxy-detail-form-bottom-fade')),
        findsNothing,
      );
      final lastRowRect = tester.getRect(
        find.byKey(const ValueKey('last-form-row')),
      );
      expect(lastRowRect.bottom, lessThanOrEqualTo(actionBarRect.top));

      final lastInput = find.descendant(
        of: find.byKey(const ValueKey('last-form-input')),
        matching: find.byType(EditableText),
      );
      await tester.tap(lastInput);
      await tester.enterText(lastInput, '末行已更新');
      await tester.pump();
      expect(lastFieldController.controller.text, '末行已更新');
      expect(vm.hasUnsavedChanges, isTrue);
    },
  );

  testWidgets(
    'FoxyDetailFormScope omits the bottom fade scrim when form content does not overflow',
    (tester) async {
      final vm = _FakeDetailViewModel()..nameController.init('短表单');
      addTearDown(vm.dispose);

      await pumpScaffold(
        tester,
        FoxyDetailFormScope(
          viewModel: vm,
          loading: vm.loading,
          submitting: vm.submitting,
          errorMessage: vm.errorMessage,
          onSave: () async {},
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
            child: FoxyStringInput(
              controller: vm.nameController,
              placeholder: 'name',
            ),
          ),
        ),
      );

      expect(
        find.byKey(const ValueKey('foxy-detail-form-bottom-fade')),
        findsNothing,
      );
    },
  );
}

class _CombinedExportUseCase extends CombinedExportUseCase {
  _CombinedExportUseCase() : super.protected();

  @override
  bool get isRunning => false;

  @override
  Future<List<DbcExportTable>> loadTables() async => [];
}

class _CompleteSetupViewModel extends SetupStatusViewModel {
  _CompleteSetupViewModel({required super.configUtil});

  @override
  bool get isSetupComplete => true;

  @override
  Future<void> prepare() async {}
}

class _FakeDetailViewModel with FieldControllerMixin {
  final loaded = signal(true);
  final loading = signal(false);
  final submitting = signal(false);
  final errorMessage = signal<FoxyMessage?>(null);

  late final nameController = registerController(StringFieldController());
  late final countController = registerController(IntFieldController());
  late final enumController = registerController(
    EnumFieldController<int>(fallback: 0),
  );

  @override
  bool get canSave => loaded.value;

  void dispose() => disposeControllers();
}

class _MemoryConfigUtil extends ConfigUtil {
  @override
  Future<Map<String, dynamic>> load() async => {};
}
