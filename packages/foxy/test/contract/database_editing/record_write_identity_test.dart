import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_spell_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_spell_repository.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/page_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/page_text_locale_entity.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/page_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/page_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/page_text_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/entity/disable_entity.dart';
import 'package:foxy/feature/game_data/rule/repository/disable_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/disable_detail_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';

import 'recording_driver.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Driver driver;
  late Laconic db;
  late EventBus bus;
  late List<EntityWrittenEvent> events;

  setUp(() {
    driver = _Driver();
    db = Laconic(driver);
    bus = EventBus(sync: true);
    events = [];
    bus.on<EntityWrittenEvent>().listen(events.add);
    GetIt.instance.registerSingleton(bus);
  });

  tearDown(() async {
    bus.destroy();
    await GetIt.instance.reset();
  });

  test('A duplicate disable never changes the selected target or starts editing the existing rule', () async {
    driver.failNextInsert = true;
    GetIt.instance.registerSingleton<DisableRepository>(_Rules(db));
    final vm = DisableDetailViewModel();
    addTearDown(vm.dispose);
    await vm.initSignals();
    vm.entryController.init(20);
    await expectLater(vm.persist(), throwsA(isA<DuplicateKeyException>()));
    expect(vm.persistedKey.value, isNull);
    expect(vm.entryController.collect(), 20);
    expect(events, isEmpty);
    vm.entryController.init(21);
    await vm.persist();
    expect(driver.inserts.map((row) => row[1]), [20, 21]);
    expect(driver.updates, isEmpty);
    expect(vm.persistedKey.value, const DisableKey(sourceType: 0, entry: 21));
  });

  test(
    'A duplicate translation cannot be inserted under another parent',
    () async {
      driver.failNextInsert = true;
      const row = PageTextLocaleEntity(id: 5, locale: 'zhCN', text: 'new');
      await expectLater(
        _Locales(db).storePageTextLocale(row),
        throwsA(isA<DuplicateKeyException>()),
      );
      expect(driver.inserts, [row.toJson().values.toList()]);
    },
  );

  test('A slot collision cannot allocate index eight', () async {
    driver.failNextInsert = true;
    const row = CreatureTemplateSpellEntity(
      creatureID: 10,
      index: 7,
      spell: 55,
    );
    await expectLater(
      _Spells(db).storeCreatureTemplateSpell(row),
      throwsA(isA<DuplicateKeyException>()),
    );
    expect(driver.inserts, [row.toJson().values.toList()]);
  });

  for (final index in [-1, 8]) {
    test('Spell slot $index is rejected before either write', () async {
      final repo = _Spells(db);
      final row = CreatureTemplateSpellEntity(creatureID: 10, index: index);
      const key = CreatureTemplateSpellKey(creatureID: 10, index: 0);
      await expectLater(
        repo.storeCreatureTemplateSpell(row),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        repo.updateCreatureTemplateSpell(key, row),
        throwsA(isA<ValidationException>()),
      );
      expect(driver.inserts, isEmpty);
      expect(driver.updates, isEmpty);
    });
  }

  test('An unsuccessful page load cannot turn an edit into an insert and a successful reload recovers', () async {
    GetIt.instance.registerSingleton<PageTextRepository>(_Pages(db));
    final vm = PageTextDetailViewModel();
    addTearDown(vm.dispose);
    await vm.initSignals();
    await expectLater(
      vm.initSignals(key: 42),
      throwsA(isA<RecordNotFoundException>()),
    );
    vm.idController.init(21);
    await expectLater(vm.persist(), throwsA(isA<FoxyException>()));
    expect(driver.inserts, isEmpty);
    expect(driver.updates, isEmpty);
    await vm.initSignals(key: 10);
    vm.idController.init(21);
    await vm.persist();
    expect(driver.updates.single.last, 10);
    expect(vm.persistedKey.value, 21);
  });

  test('Copy validates the next-page chain once before inserting', () async {
    driver.pages[2] = const PageTextEntity(id: 2, nextPageId: 3);
    driver.pages[3] = const PageTextEntity(id: 3);
    final pages = _Pages(db);
    expect(await pages.copyPageText(2), 8);
    expect(driver.pageReads, [2, 3]);
    expect(driver.inserts, hasLength(1));

    driver.pages[3] = const PageTextEntity(id: 3, nextPageId: 3);
    await expectLater(
      pages.copyPageText(2),
      throwsA(isA<ValidationException>()),
    );
    driver.pages.remove(3);
    await expectLater(
      pages.copyPageText(2),
      throwsA(isA<RecordNotFoundException>()),
    );
    expect(driver.inserts, hasLength(1));
  });

  test('Clearing a page ID cannot update the original row to zero', () async {
    GetIt.instance.registerSingleton<PageTextRepository>(_Pages(db));
    final vm = PageTextDetailViewModel();
    addTearDown(vm.dispose);
    await vm.initSignals(key: 10);
    for (final draft in ['', '0', '-1']) {
      vm.idController.controller.text = draft;
      await expectLater(
        vm.persist(),
        throwsA(isA<InvalidPrimaryKeyException>()),
      );
    }
    expect(driver.updates, isEmpty);
    expect(vm.persistedKey.value, 10);
    vm.idController.init(22);
    await vm.persist();
    expect(driver.updates.single.last, 10);
    expect(vm.persistedKey.value, 22);
  });

  test(
    'Dialogue editors log the full identity of each independent translation',
    () async {
      GetIt.instance
        ..registerSingleton<NpcTextLocaleRepository>(_NpcLocales(db))
        ..registerSingleton<GossipMenuOptionLocaleRepository>(
          _OptionLocales(db),
        )
        ..registerSingleton(
          ApplyDatabaseLocaleChangesUseCase(
            transaction: DatabaseTransaction(db),
            eventBus: bus,
          ),
        );
      DatabaseLocaleChanges changes(String field) => DatabaseLocaleChanges(
        rows: [
          DatabaseLocaleRow(
            originalLocale: null,
            values: {'locale': 'zhCN', field: '你好'},
          ),
        ],
        deletedLocales: const [],
      );
      await DialogueLocalePickerDelegates.npcTextText00.onSave(
        10,
        changes('text00'),
      );
      expect(events.single.log.module, 'npc_text_locale');
      expect(events.single.log.details!.rows.single.afterKey, {
        'ID': 10,
        'Locale': 'zhCN',
      });

      await DialogueLocalePickerDelegates.gossipMenuOptionOptionText.onSave(
        const GossipMenuOptionKey(menuId: 10, optionId: 2),
        changes('optionText'),
      );
      expect(events, hasLength(2));
      expect(events.last.log.module, 'gossip_menu_option_locale');
      expect(events.last.log.details!.rows.single.afterKey, {
        'MenuID': 10,
        'OptionID': 2,
        'Locale': 'zhCN',
      });
    },
  );

  test(
    'A locale batch publishes its collected rows only after the outer commit',
    () async {
      final tx = DatabaseTransaction(db);
      final repo = _Locales(db);
      final save = ApplyDatabaseLocaleChangesUseCase(
        transaction: tx,
        eventBus: bus,
      );
      Future<void> write() => save.execute(
        creations: const [
          PageTextLocaleEntity(id: 5, locale: 'zhCN', text: 'new'),
        ],
        updates: const <PageTextLocaleKey, PageTextLocaleEntity>{},
        deletions: const [PageTextLocaleKey(id: 5, locale: 'frFR')],
        destroy: repo.destroyPageTextLocale,
        update: repo.updatePageTextLocale,
        store: repo.storePageTextLocale,
      );

      await expectLater(
        tx.execute<void>(() async {
          await write();
          throw const ValidationException('rollback');
        }),
        throwsA(isA<ValidationException>()),
      );
      expect(events, isEmpty);
      await tx.execute(() async {
        await write();
        expect(events, isEmpty);
      });
      final log = events.single.log;
      expect(log.module, 'page_text_locale');
      expect(log.actionType, ActivityActionType.update);
      final rows = log.details!.rows;
      expect(rows.first.beforeKey, {'ID': 5, 'locale': 'frFR'});
      expect(rows.last.afterKey, {'ID': 5, 'locale': 'zhCN'});
      expect(rows, hasLength(2));
    },
  );
}

class _Driver extends RecordingDriver {
  final inserts = <List<Object?>>[];
  final pages = {10: const PageTextEntity(id: 10)};
  final pageReads = <int>[];
  final updates = <List<Object?>>[];
  bool failNextInsert = false;

  @override
  Future<int> affectingStatement(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    if (sql.startsWith('update')) updates.add(params);
    return 1;
  }

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    if (sql.toLowerCase().contains('max(')) {
      return [
        LaconicResult.fromMap({'max_id': 7}),
      ];
    }
    if (sql.contains('page_text') &&
        !sql.contains('page_text_locale') &&
        params.isNotEmpty) {
      final id = params.first as int;
      pageReads.add(id);
      final page = pages[id];
      if (page != null) return [LaconicResult.fromMap(page.toJson())];
    }
    return [];
  }

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) async {
    inserts.add(params);
    if (failNextInsert) {
      failNextInsert = false;
      throw LaconicException('duplicate key', driver: 'mysql', code: '1062');
    }
  }
}

class _Locales extends PageTextLocaleRepository {
  @override
  final Laconic laconic;
  _Locales(this.laconic);
}

class _NpcLocales extends NpcTextLocaleRepository {
  @override
  final Laconic laconic;
  _NpcLocales(this.laconic);
}

class _OptionLocales extends GossipMenuOptionLocaleRepository {
  @override
  final Laconic laconic;
  _OptionLocales(this.laconic);
}

class _Pages extends PageTextRepository {
  @override
  final Laconic laconic;
  _Pages(this.laconic);
}

class _Rules extends DisableRepository {
  @override
  final Laconic laconic;
  _Rules(this.laconic);
}

class _Spells extends CreatureTemplateSpellRepository {
  @override
  final Laconic laconic;
  _Spells(this.laconic);
}
