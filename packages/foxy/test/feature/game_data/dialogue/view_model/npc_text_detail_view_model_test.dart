import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/dialogue/entity/npc_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/npc_text_locale_entity.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/destroy_npc_text_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/npc_text_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/npc_text_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NpcTextDetailViewModel', () {
    late _MemoryNpcTextRepository repository;
    late _MemoryNpcTextLocaleRepository localeRepository;
    late NpcTextDetailViewModel viewModel;
    late List<EntityWrittenEvent> events;

    setUp(() {
      repository = _MemoryNpcTextRepository();
      localeRepository = _MemoryNpcTextLocaleRepository();
      final eventBus = EventBus(sync: true);
      events = [];
      eventBus.on<EntityWrittenEvent>().listen(events.add);
      addTearDown(eventBus.destroy);
      final transaction = _Transaction(repository, localeRepository);
      final activityLogService = ActivityLogService(
        _NoopActivityLogRepository(),
      );
      GetIt.instance
        ..registerSingleton<EventBus>(eventBus)
        ..registerSingleton(
          ApplyDatabaseLocaleChangesUseCase(transaction: transaction),
        )
        ..registerSingleton<NpcTextRepository>(repository)
        ..registerSingleton<NpcTextLocaleRepository>(localeRepository)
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
      expect(events.single.log.module, 'npc_text');
      expect(events.single.log.actionType, ActivityActionType.create);
      expect(events.single.log.entityName, 'NpcText 100');
    });

    test('A failed key change retries with the original ID without moving translations', () async {
      repository.rows[10] = const NpcTextEntity(id: 10);
      repository.rows[11] = const NpcTextEntity(id: 11);
      const key = NpcTextLocaleKey(id: 10, locale: 'zhCN');
      localeRepository.rows[key] = const NpcTextLocaleEntity(
        id: 10,
        locale: 'zhCN',
      );
      await viewModel.initSignals(key: 10);
      viewModel.idController.init(11);

      await expectLater(
        viewModel.persist(),
        throwsA(isA<DuplicateKeyException>()),
      );
      expect(viewModel.persistedKey.value, 10);
      expect(repository.rows.keys, {10, 11});
      expect(events, isEmpty);

      repository.rows.remove(11);
      await viewModel.persist();
      expect(repository.updatedKeys, [10, 10]);
      expect(repository.rows.keys, {11});
      expect(viewModel.persistedKey.value, 11);
      expect(localeRepository.rows.keys, {key});
      expect(events.single.log.actionType, ActivityActionType.update);
      expect(events.single.log.entityName, 'NpcText 11');
    });

    test(
      'Saving a missing original keeps the old ID and emits no activity',
      () async {
        repository.rows[10] = const NpcTextEntity(id: 10);
        await viewModel.initSignals(key: 10);
        repository.rows.clear();
        viewModel.idController.init(11);
        await expectLater(
          viewModel.persist(),
          throwsA(isA<RecordNotFoundException>()),
        );
        expect(viewModel.persistedKey.value, 10);
        expect(repository.rows, isEmpty);
        expect(events, isEmpty);
      },
    );

    test(
      'A synchronous activity logging failure leaves the saved row intact',
      () async {
        final logs = _FailingActivityLogRepository();
        final listener = ActivityLogListener(
          GetIt.instance.get<EventBus>(),
          () => ActivityLogService(logs),
        )..start();
        addTearDown(listener.dispose);
        await viewModel.initSignals();
        await viewModel.persist();
        expect(logs.attempted, isTrue);
        expect(repository.rows.keys, {100});
        expect(viewModel.persistedKey.value, 100);
      },
    );

    test('A failed locale batch rolls back its deletion and retries with the original locale', () async {
      await viewModel.initSignals();
      await viewModel.persist();
      final id = viewModel.persistedKey.value!;
      final editor = DialogueLocalePickerDelegates.npcTextText00;
      await editor.onSave(
        id,
        const DatabaseLocaleChanges(
          rows: [
            DatabaseLocaleRow(
              originalLocale: null,
              values: {'locale': 'zhCN', 'text00': '你好'},
            ),
            DatabaseLocaleRow(
              originalLocale: null,
              values: {'locale': 'frFR', 'text00': 'Bonjour'},
            ),
            DatabaseLocaleRow(
              originalLocale: null,
              values: {'locale': 'deDE', 'text00': 'Hallo'},
            ),
          ],
          deletedLocales: [],
        ),
      );
      const changes = DatabaseLocaleChanges(
        rows: [
          DatabaseLocaleRow(
            originalLocale: 'zhCN',
            values: {'locale': 'deDE', 'text00': 'Guten Tag'},
          ),
        ],
        deletedLocales: ['frFR'],
      );
      final before = Map.of(localeRepository.rows);
      await expectLater(
        editor.onSave(id, changes),
        throwsA(isA<DuplicateKeyException>()),
      );
      expect(repository.rows.keys, {id});
      expect(localeRepository.rows, before);
      final target = NpcTextLocaleKey(id: id, locale: 'deDE');
      await localeRepository.destroyNpcTextLocale(target);
      await editor.onSave(id, changes);
      expect(localeRepository.rows.keys, {target});
      expect(localeRepository.rows[target]!.text00, 'Guten Tag');
    });

    test('A failed NPC delete restores the translations', () async {
      repository.rows[10] = const NpcTextEntity(id: 10);
      repository.failDestroys = true;
      const key = NpcTextLocaleKey(id: 10, locale: 'zhCN');
      localeRepository.rows[key] = const NpcTextLocaleEntity(
        id: 10,
        locale: 'zhCN',
      );
      final listViewModel = NpcTextListViewModel();
      addTearDown(listViewModel.dispose);
      await listViewModel.initSignals();
      await expectLater(listViewModel.destroy(10), throwsStateError);
      expect(repository.rows.keys, {10});
      expect(localeRepository.rows.keys, {key});
    });

    test('Deleting an NPC removes all its translations and keeps other NPCs intact', () async {
      repository.rows[10] = const NpcTextEntity(id: 10);
      const other = NpcTextLocaleKey(id: 11, locale: 'zhCN');
      localeRepository.rows[other] = const NpcTextLocaleEntity(
        id: 11,
        locale: 'zhCN',
      );
      for (final locale in ['zhCN', 'deDE']) {
        localeRepository.rows[NpcTextLocaleKey(id: 10, locale: locale)] =
            NpcTextLocaleEntity(id: 10, locale: locale);
      }
      final listViewModel = NpcTextListViewModel();
      addTearDown(listViewModel.dispose);
      await listViewModel.initSignals();
      await listViewModel.destroy(10);
      expect(repository.rows, isEmpty);
      expect(localeRepository.rows.keys, {other});
    });
  });
}

final class _FailingActivityLogRepository extends ActivityLogRepository {
  bool attempted = false;

  @override
  void storeActivityLogBestEffort(ActivityLogEntity log) {
    attempted = true;
    throw StateError('log failed');
  }
}

class _MemoryNpcTextLocaleRepository extends NpcTextLocaleRepository {
  final rows = <NpcTextLocaleKey, NpcTextLocaleEntity>{};

  @override
  Future<void> destroyNpcTextLocale(NpcTextLocaleKey key) async {
    rows.remove(key);
  }

  @override
  Future<NpcTextLocaleEntity?> getNpcTextLocale(NpcTextLocaleKey key) async =>
      rows[key];

  @override
  Future<List<NpcTextLocaleEntity>> getNpcTextLocales(int id) async {
    return rows.values.where((row) => row.id == id).toList();
  }

  @override
  Future<void> storeNpcTextLocale(NpcTextLocaleEntity model) async {
    final key = NpcTextLocaleKey.fromEntity(model);
    if (rows.containsKey(key)) throw DuplicateKeyException('duplicate locale');
    rows[key] = model;
  }

  @override
  Future<void> updateNpcTextLocale(
    NpcTextLocaleKey originalKey,
    NpcTextLocaleEntity model,
  ) async {
    if (!rows.containsKey(originalKey)) throw StateError('missing locale');
    final nextKey = NpcTextLocaleKey.fromEntity(model);
    if (nextKey != originalKey && rows.containsKey(nextKey)) {
      throw DuplicateKeyException('duplicate locale');
    }
    rows
      ..remove(originalKey)
      ..[nextKey] = model;
  }
}

class _MemoryNpcTextRepository extends NpcTextRepository {
  final rows = <int, NpcTextEntity>{};
  final storedKeys = <int>[];
  bool failDestroys = false;
  final updatedKeys = <int>[];

  @override
  Future<int> countNpcTexts({NpcTextFilter? filter}) async => rows.length;

  @override
  Future<NpcTextEntity> createNpcText([int? id]) async =>
      NpcTextEntity(id: id ?? 100);

  @override
  Future<void> destroyNpcText(int key) async {
    if (failDestroys) throw StateError('delete failed');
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
    if (!rows.containsKey(originalKey)) {
      throw RecordNotFoundException('missing main');
    }
    if (npcText.id != originalKey && rows.containsKey(npcText.id)) {
      throw DuplicateKeyException('duplicate main');
    }
    rows
      ..remove(originalKey)
      ..[npcText.id] = npcText;
  }
}

final class _NoopActivityLogRepository extends ActivityLogRepository {
  @override
  void storeActivityLogBestEffort(ActivityLogEntity log) {}
}

final class _Transaction extends DatabaseTransaction {
  final _MemoryNpcTextRepository mainRepository;

  final _MemoryNpcTextLocaleRepository localeRepository;
  _Transaction(this.mainRepository, this.localeRepository);

  @override
  Future<T> execute<T>(Future<T> Function() action) async {
    final mainSnapshot = Map<int, NpcTextEntity>.of(mainRepository.rows);
    final localeSnapshot = Map<NpcTextLocaleKey, NpcTextLocaleEntity>.of(
      localeRepository.rows,
    );
    try {
      return await action();
    } catch (_) {
      mainRepository.rows
        ..clear()
        ..addAll(mainSnapshot);
      localeRepository.rows
        ..clear()
        ..addAll(localeSnapshot);
      rethrow;
    }
  }
}
