import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/npc_text_entity.dart';
import 'package:foxy/entity/npc_text_locale_entity.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/database/database_transaction.dart';
import 'package:foxy/repository/activity_log_repository.dart';
import 'package:foxy/repository/npc_text_locale_repository.dart';
import 'package:foxy/repository/npc_text_repository.dart';
import 'package:foxy/use_case/activity_log/activity_log_service.dart';
import 'package:foxy/use_case/gossip_menu/destroy_npc_text_use_case.dart';
import 'package:foxy/use_case/gossip_menu/save_npc_text_use_case.dart';
import 'package:foxy/view_model/npc_text_detail_view_model.dart';
import 'package:foxy/view_model/npc_text_list_view_model.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NpcTextDetailViewModel', () {
    late _MemoryNpcTextRepository repository;
    late _MemoryNpcTextLocaleRepository localeRepository;
    late NpcTextDetailViewModel viewModel;

    setUp(() {
      repository = _MemoryNpcTextRepository();
      localeRepository = _MemoryNpcTextLocaleRepository();
      final eventBus = EventBus();
      addTearDown(eventBus.destroy);
      final transaction = _PassThroughTransaction();
      final activityLogService = ActivityLogService(
        _NoopActivityLogRepository(),
      );
      GetIt.instance
        ..registerSingleton<EventBus>(eventBus)
        ..registerSingleton<NpcTextRepository>(repository)
        ..registerSingleton<NpcTextLocaleRepository>(localeRepository)
        ..registerSingleton(
          SaveNpcTextUseCase(
            transaction: transaction,
            npcTextRepository: repository,
            localeRepository: localeRepository,
            activityLogService: activityLogService,
          ),
        )
        ..registerSingleton(
          DestroyNpcTextUseCase(
            transaction: transaction,
            npcTextRepository: repository,
            localeRepository: localeRepository,
            activityLogService: activityLogService,
          ),
        );
      viewModel = NpcTextDetailViewModel();
      addTearDown(viewModel.dispose);
    });

    tearDown(() => GetIt.instance.reset());

    test('Editing text and emotes in different slots saves them to the original record', () async {
      const original = NpcTextEntity(
        id: 10,
        text00: 'Greeting',
        text01: 'Alternate greeting',
        probability0: 0.75,
        em05: 12,
        text70: 'Farewell',
        text71: 'Alternate farewell',
        broadcastTextId7: 42,
        probability7: 0.25,
        em75: 45,
        verifiedBuild: 12340,
      );
      repository.rows[10] = original;

      await viewModel.initSignals(key: 10);

      expect(viewModel.text00Controller.collect(), original.text00);
      expect(viewModel.text01Controller.collect(), original.text01);
      expect(viewModel.text70Controller.collect(), original.text70);
      expect(viewModel.text71Controller.collect(), original.text71);
      expect(viewModel.em05Controller.collect(), original.em05);
      expect(viewModel.em75Controller.collect(), original.em75);

      viewModel.text01Controller.init('Updated greeting');
      viewModel.em75Controller.init(46);
      await viewModel.persist();

      final saved = original.copyWith(text01: 'Updated greeting', em75: 46);
      expect(repository.updatedKeys, [10]);
      expect(repository.rows.values.single, saved);
      expect(viewModel.entity.value, saved);
      expect(viewModel.persistedKey.value, 10);
    });

    test('Creating a new record generates an ID and stores it', () async {
      await viewModel.initSignals();

      expect(viewModel.idController.collect(), 100);
      expect(viewModel.persistedKey.value, isNull);
      expect(repository.rows, isEmpty);

      viewModel.text00Controller.init('New greeting');
      await viewModel.persist();

      const saved = NpcTextEntity(id: 100, text00: 'New greeting');
      expect(repository.storedKeys, [100]);
      expect(repository.rows.values.single, saved);
      expect(viewModel.persistedKey.value, 100);
    });

    test('Deleting from NpcTextListViewModel cascades through DestroyNpcTextUseCase to npc_text_locale', () async {
      repository.rows[10] = const NpcTextEntity(id: 10, text00: 'Greeting');
      localeRepository.rows[const NpcTextLocaleKey(id: 10, locale: 'zhCN')] =
          const NpcTextLocaleEntity(id: 10, locale: 'zhCN', text00: '你好');

      final listViewModel = NpcTextListViewModel();
      addTearDown(listViewModel.dispose);
      await listViewModel.initSignals();
      await listViewModel.destroy(10);

      expect(repository.rows, isEmpty);
      expect(localeRepository.rows, isEmpty);
    });
  });
}

class _MemoryNpcTextLocaleRepository extends NpcTextLocaleRepository {
  final rows = <NpcTextLocaleKey, NpcTextLocaleEntity>{};

  @override
  Future<void> destroyNpcTextLocale(NpcTextLocaleKey key) async {
    rows.remove(key);
  }

  @override
  Future<List<NpcTextLocaleEntity>> getNpcTextLocales(int id) async {
    return rows.values.where((row) => row.id == id).toList();
  }
}

class _MemoryNpcTextRepository extends NpcTextRepository {
  final rows = <int, NpcTextEntity>{};
  final storedKeys = <int>[];
  final updatedKeys = <int>[];

  @override
  Future<int> countNpcTexts({NpcTextFilter? filter}) async => rows.length;

  @override
  Future<NpcTextEntity> createNpcText([int? id]) async =>
      NpcTextEntity(id: id ?? 100);

  @override
  Future<void> destroyNpcText(int key) async {
    rows.remove(key);
  }

  @override
  Future<List<BriefNpcTextEntity>> getBriefNpcTexts({
    int page = 1,
    NpcTextFilter? filter,
  }) async {
    return rows.values
        .map((e) => BriefNpcTextEntity(id: e.id, text0: e.text00))
        .toList();
  }

  @override
  Future<NpcTextEntity?> getNpcText(int key) async => rows[key];

  @override
  Future<int> storeNpcText(NpcTextEntity npcText) async {
    storedKeys.add(npcText.id);
    rows[npcText.id] = npcText;
    return npcText.id;
  }

  @override
  Future<void> updateNpcText(int originalKey, NpcTextEntity npcText) async {
    updatedKeys.add(originalKey);
    rows[originalKey] = npcText;
  }
}

final class _NoopActivityLogRepository extends ActivityLogRepository {
  @override
  void storeActivityLogBestEffort(ActivityLogEntity log) {}
}

final class _PassThroughTransaction extends DatabaseTransaction {
  @override
  Future<T> execute<T>(Future<T> Function() action) => action();
}
