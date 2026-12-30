import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/data_sync/use_case/import_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart';
import 'package:foxy/feature/game_data/rule/repository/condition_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_list_view_model.dart';
import 'package:foxy/feature/shell/view_model/more_read_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

void main() {
  group('ListViewModel behavior contract', () {
    late _ConditionRepository repository;
    late EventBus eventBus;

    setUp(() {
      eventBus = EventBus(sync: true);
      repository = _ConditionRepository();
      GetIt.instance.registerSingleton<EventBus>(eventBus);
      final activityRepository = _ActivityLogRepository();
      GetIt.instance.registerSingleton<ConditionRepository>(repository);
      GetIt.instance.registerSingleton<ActivityLogRepository>(
        activityRepository,
      );
      GetIt.instance.registerSingleton(ActivityLogService(activityRepository));
    });

    tearDown(() async {
      eventBus.destroy();
      await GetIt.instance.reset();
    });

    test('Count and list use a filter snapshot and a pending write rejects another submission', () async {
      final viewModel = ConditionListViewModel();
      addTearDown(viewModel.dispose);
      viewModel.sourceTypeOrReferenceIdController.init(17);
      viewModel.sourceEntryController.init(42);
      await viewModel.search();

      expect(repository.listFilter?.sourceTypeOrReferenceId, 17);
      expect(repository.countFilter?.sourceEntry, 42);
      expect(viewModel.loading.value, isFalse);

      final first = viewModel.destroy(_conditionKey);
      await repository.destroyStarted.future;
      expect(viewModel.submitting.value, isTrue);
      await expectLater(
        viewModel.destroy(_conditionKey),
        throwsA(isA<BusyException>()),
      );
      repository.releaseDestroy.complete();
      await first;
      expect(viewModel.submitting.value, isFalse);
    });
  });

  test('ReadViewModel applies active filters to the latest features', () {
    final state = FeatureStateViewModel(repository: _FeatureRepository([]));
    final viewModel = MoreReadViewModel(state.allFeatures);
    addTearDown(viewModel.dispose);
    final alpha = FeatureEntity(
      menu: RouterMenu.creatureTemplate,
      name: 'Alpha',
    );
    final beta = FeatureEntity(
      menu: RouterMenu.itemTemplate,
      name: 'Beta',
      description: 'Alpha preview',
    );
    final dbc = FeatureEntity(menu: RouterMenu.spell, name: 'Alpha DBC');
    state.replaceFeatures([alpha, beta, dbc]);

    viewModel.searchController.init('  aLP  ');
    viewModel.search();
    viewModel.setCategory('database');
    expect(viewModel.filtered(FoxyTexts.chinese), [alpha, beta]);

    final pinned = beta.copyWith(isPinned: true);
    state.replaceFeatures([
      dbc,
      pinned,
      FeatureEntity(menu: RouterMenu.questTemplate, name: 'Gamma'),
    ]);
    expect(viewModel.filtered(FoxyTexts.chinese), [pinned]);

    viewModel.reset();
    expect(viewModel.searchController.collect(), isEmpty);
    expect(viewModel.selectedCategory.value, isNull);
    expect(viewModel.filtered(FoxyTexts.chinese), state.allFeatures.value);
  });

  test('StateViewModel updates atomically on success and retains its state on failure', () async {
    final repository = _FeatureRepository([
      FeatureEntity(menu: RouterMenu.creatureTemplate, name: 'Alpha'),
    ]);
    final viewModel = FeatureStateViewModel(repository: repository);
    await viewModel.initSignals();

    await viewModel.toggleFavorite(RouterMenu.creatureTemplate);
    expect(viewModel.allFeatures.value.single.isFavorite, isTrue);

    repository.failFavorite = true;
    await expectLater(
      viewModel.toggleFavorite(RouterMenu.creatureTemplate),
      throwsStateError,
    );
    expect(viewModel.allFeatures.value.single.isFavorite, isTrue);
    expect(
      FoxyTexts.chinese.resolve(viewModel.errorMessage.value!),
      '内部状态异常，请重试',
    );
  });

  test(
    'WorkflowViewModel validation failures, retry, and reset share one state',
    () async {
      final configUtil = ConfigUtil();
      final viewModel = DbcImportWorkflowViewModel(
        useCase: ImportDbcUseCase(
          configUtil: configUtil,
          dbcSyncUtil: DbcSyncUtil(),
        ),
        configUtil: configUtil,
      );

      await expectLater(viewModel.start(), throwsA(isA<ValidationException>()));
      expect(viewModel.status.value, WorkflowStatus.failed);
      expect(
        FoxyTexts.chinese.resolve(viewModel.errorMessage.value!),
        contains('输入不合法'),
      );

      await expectLater(viewModel.retry(), throwsA(isA<ValidationException>()));
      expect(viewModel.status.value, WorkflowStatus.failed);
      viewModel.reset();
      expect(viewModel.status.value, WorkflowStatus.idle);
      expect(viewModel.errorMessage.value, isNull);
      viewModel.dispose();
    },
  );
}

const _conditionKey = ConditionKey(
  sourceTypeOrReferenceId: 17,
  sourceGroup: 0,
  sourceEntry: 42,
  sourceId: 0,
  elseGroup: 0,
  conditionTypeOrReference: 2,
  conditionTarget: 0,
  conditionValue1: 1,
  conditionValue2: 0,
  conditionValue3: 0,
);

final class _ActivityLogRepository extends ActivityLogRepository {
  @override
  void storeActivityLogBestEffort(ActivityLogEntity log) {}
}

final class _ConditionRepository extends ConditionRepository {
  ConditionFilter? countFilter;
  ConditionFilter? listFilter;
  final destroyStarted = Completer<void>();
  final releaseDestroy = Completer<void>();

  @override
  Future<int> countConditions({ConditionFilter? filter}) async {
    countFilter = filter;
    return 0;
  }

  @override
  Future<void> destroyCondition(ConditionKey key) async {
    if (!destroyStarted.isCompleted) destroyStarted.complete();
    await releaseDestroy.future;
  }

  @override
  Future<List<BriefConditionEntity>> getBriefConditions({
    int page = 1,
    ConditionFilter? filter,
  }) async {
    listFilter = filter;
    return const [];
  }

  // The generated destroy() fetches the record for the activity-log name
  // before deleting; the activity log is a no-op in this test.
  @override
  Future<ConditionEntity?> getCondition(ConditionKey key) async => null;
}

final class _FeatureRepository extends FeatureRepository {
  final List<FeatureEntity> features;

  bool failFavorite = false;
  _FeatureRepository(this.features);

  @override
  Future<List<FeatureEntity>> getFeatures() async => List.of(features);

  @override
  Future<void> updateFavorite(RouterMenu menu, bool favorite) async {
    if (failFavorite) throw StateError('favorite failed');
  }
}
