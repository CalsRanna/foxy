import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/disenchant_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/item_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/milling_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/prospecting_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/reference_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/disenchant_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/item_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/milling_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/prospecting_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/reference_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/creature_loot_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/game_object_loot_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/loot_template_form.dart';
import 'package:foxy/feature/game_data/loot/view_model/pickpocketing_loot_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/skinning_loot_template_detail_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';

import 'recording_driver.dart';
import 'repository_contract.dart';
import 'row_key_expectations.dart';

void main() {
  _testLootTemplate(
    table: 'creature_loot_template',
    createRepository: _CreatureTestRepository.new,
    entityFromJson: CreatureLootTemplateEntity.fromJson,
    keyFromEntity: CreatureLootTemplateKey.fromEntity,
    briefKeyFromJson: (json) =>
        BriefCreatureLootTemplateEntity.fromJson(json).key,
    toJson: (row) => row.toJson(),
    update: (repository, key, row) =>
        repository.updateCreatureLootTemplate(key, row),
    destroy: (repository, key) => repository.destroyCreatureLootTemplate(key),
    copy: (repository, key) => repository.copyCreatureLootTemplate(key),
    queryBrief: (repository) =>
        repository.getBriefCreatureLootTemplates(10, page: 2),
    keyColumns: ['Entry', 'Item', 'Reference', 'GroupId'],
    sameKeyChanges: {'Chance': 50},
    candidateChanges: {
      'Entry': 11,
      'Item': 21,
      'Reference': 31,
      'GroupId': 41,
      'Chance': 50,
      'LootMode': 1,
    },
  );

  final standardKeys = [
    _testLootTemplate(
      table: 'pickpocketing_loot_template',
      createRepository: _PickpocketingTestRepository.new,
      entityFromJson: PickpocketingLootTemplateEntity.fromJson,
      keyFromEntity: PickpocketingLootTemplateKey.fromEntity,
      briefKeyFromJson: (json) =>
          BriefPickpocketingLootTemplateEntity.fromJson(json).key,
      toJson: (row) => row.toJson(),
      update: (repository, key, row) =>
          repository.updatePickpocketingLootTemplate(key, row),
      destroy: (repository, key) =>
          repository.destroyPickpocketingLootTemplate(key),
      copy: (repository, key) => repository.copyPickpocketingLootTemplate(key),
      queryBrief: (repository) =>
          repository.getBriefPickpocketingLootTemplates(10, page: 2),
    ),
    _testLootTemplate(
      table: 'skinning_loot_template',
      createRepository: _SkinningTestRepository.new,
      entityFromJson: SkinningLootTemplateEntity.fromJson,
      keyFromEntity: SkinningLootTemplateKey.fromEntity,
      briefKeyFromJson: (json) =>
          BriefSkinningLootTemplateEntity.fromJson(json).key,
      toJson: (row) => row.toJson(),
      update: (repository, key, row) =>
          repository.updateSkinningLootTemplate(key, row),
      destroy: (repository, key) => repository.destroySkinningLootTemplate(key),
      copy: (repository, key) => repository.copySkinningLootTemplate(key),
      queryBrief: (repository) =>
          repository.getBriefSkinningLootTemplates(10, page: 2),
    ),
    _testLootTemplate(
      table: 'item_loot_template',
      createRepository: _ItemTestRepository.new,
      entityFromJson: ItemLootTemplateEntity.fromJson,
      keyFromEntity: ItemLootTemplateKey.fromEntity,
      briefKeyFromJson: (json) =>
          BriefItemLootTemplateEntity.fromJson(json).key,
      toJson: (row) => row.toJson(),
      update: (repository, key, row) =>
          repository.updateItemLootTemplate(key, row),
      destroy: (repository, key) => repository.destroyItemLootTemplate(key),
      copy: (repository, key) => repository.copyItemLootTemplate(key),
      queryBrief: (repository) =>
          repository.getBriefItemLootTemplates(10, page: 2),
    ),
    _testLootTemplate(
      table: 'disenchant_loot_template',
      createRepository: _DisenchantTestRepository.new,
      entityFromJson: DisenchantLootTemplateEntity.fromJson,
      keyFromEntity: DisenchantLootTemplateKey.fromEntity,
      briefKeyFromJson: (json) =>
          BriefDisenchantLootTemplateEntity.fromJson(json).key,
      toJson: (row) => row.toJson(),
      update: (repository, key, row) =>
          repository.updateDisenchantLootTemplate(key, row),
      destroy: (repository, key) =>
          repository.destroyDisenchantLootTemplate(key),
      copy: (repository, key) => repository.copyDisenchantLootTemplate(key),
      queryBrief: (repository) => repository.getBriefLootTemplates(10, page: 2),
    ),
    _testLootTemplate(
      table: 'prospecting_loot_template',
      createRepository: _ProspectingTestRepository.new,
      entityFromJson: ProspectingLootTemplateEntity.fromJson,
      keyFromEntity: ProspectingLootTemplateKey.fromEntity,
      briefKeyFromJson: (json) =>
          BriefProspectingLootTemplateEntity.fromJson(json).key,
      toJson: (row) => row.toJson(),
      update: (repository, key, row) =>
          repository.updateProspectingLootTemplate(key, row),
      destroy: (repository, key) =>
          repository.destroyProspectingLootTemplate(key),
      copy: (repository, key) => repository.copyProspectingLootTemplate(key),
      queryBrief: (repository) =>
          repository.getBriefProspectingLootTemplates(10, page: 2),
    ),
    _testLootTemplate(
      table: 'milling_loot_template',
      createRepository: _MillingTestRepository.new,
      entityFromJson: MillingLootTemplateEntity.fromJson,
      keyFromEntity: MillingLootTemplateKey.fromEntity,
      briefKeyFromJson: (json) =>
          BriefMillingLootTemplateEntity.fromJson(json).key,
      toJson: (row) => row.toJson(),
      update: (repository, key, row) =>
          repository.updateMillingLootTemplate(key, row),
      destroy: (repository, key) => repository.destroyMillingLootTemplate(key),
      copy: (repository, key) => repository.copyMillingLootTemplate(key),
      queryBrief: (repository) =>
          repository.getBriefMillingLootTemplates(10, page: 2),
    ),
    _testLootTemplate(
      table: 'reference_loot_template',
      createRepository: _ReferenceTestRepository.new,
      entityFromJson: ReferenceLootTemplateEntity.fromJson,
      keyFromEntity: ReferenceLootTemplateKey.fromEntity,
      briefKeyFromJson: (json) =>
          BriefReferenceLootTemplateEntity.fromJson(json).key,
      toJson: (row) => row.toJson(),
      update: (repository, key, row) =>
          repository.updateReferenceLootTemplate(key, row),
      destroy: (repository, key) =>
          repository.destroyReferenceLootTemplate(key),
      copy: (repository, key) => repository.copyReferenceLootTemplate(key),
      queryBrief: (repository) => repository.getBriefLootTemplates(10, page: 2),
    ),
    _testLootTemplate(
      table: 'gameobject_loot_template',
      createRepository: _GameObjectTestRepository.new,
      entityFromJson: GameObjectLootTemplateEntity.fromJson,
      keyFromEntity: GameObjectLootTemplateKey.fromEntity,
      briefKeyFromJson: (json) =>
          BriefGameObjectLootTemplateEntity.fromJson(json).key,
      toJson: (row) => row.toJson(),
      update: (repository, key, row) =>
          repository.updateGameObjectLootTemplate(key, row),
      destroy: (repository, key) =>
          repository.destroyGameObjectLootTemplate(key),
      copy: (repository, key) => repository.copyGameObjectLootTemplate(key),
      queryBrief: (repository) =>
          repository.getBriefGameObjectLootTemplates(10, page: 2),
    ),
  ];

  test('The eight two-column tables use distinct concrete key types', () {
    expect(standardKeys.toSet(), hasLength(8));
  });

  group('Standalone loot editors', () {
    late Laconic db;
    final events = <ActivityLogEntity>[];

    setUp(() {
      db = Laconic(RecordingDriver());
      events.clear();
      final bus = EventBus(sync: true);
      GetIt.instance.registerSingleton(bus);
      final subscription = bus.on<EntityWrittenEvent>().listen(
        (event) => events.add(event.log),
      );
      addTearDown(() async {
        await subscription.cancel();
        bus.destroy();
        await GetIt.instance.reset();
      });
    });

    Future<void> saveNew(LootTemplateForm form, String table) async {
      expect(form.entryController.collect(), 0);
      expect(form.chanceController.collect(), 100);
      expect(form.lootModeController.collect(), 1);
      expect(form.minCountController.collect(), 1);
      expect(form.maxCountController.collect(), 1);
      form.entryController.init(10);
      form.itemController.init(20);
      form.questRequiredController.init(1);
      form.referenceController.init(30);
      expect(form.hasReference.value, isTrue);
      expect(form.questRequiredController.collect(), 0);
      form.groupIdController.init(40);
      await form.persist();
      expect(events.single.module, table);
      expect(events.single.entityName, '10:20');
      expect(events.single.actionType, ActivityActionType.create);
    }

    for (final reference in [0, 30]) {
      test(
        'A duplicate with Reference=$reference keeps the submitted loot key for correction',
        () async {
          final driver = _DuplicateInsertDriver();
          GetIt.instance.registerSingleton<CreatureLootTemplateRepository>(
            _CreatureTestRepository(Laconic(driver)),
          );
          final vm = CreatureLootTemplateDetailViewModel();
          addTearDown(vm.dispose);
          await vm.initSignals();
          vm.entryController.init(10);
          vm.itemController.init(20);
          vm.referenceController.init(reference);
          vm.groupIdController.init(4);

          await expectLater(
            vm.persist(),
            throwsA(isA<DuplicateKeyException>()),
          );
          expect(driver.items, [20]);
          expect(vm.persistedKey.value, isNull);
          expect(vm.itemController.collect(), 20);
          expect(events, isEmpty);

          vm.itemController.init(25);
          await vm.persist();
          expect(driver.items, [20, 25]);
          expect(vm.persistedKey.value!.item, 25);
          expect(vm.entity.value!.item, 25);
          expect(events.single.entityName, '10:25');
          vm.commentController.init('edited');
          await vm.persist();
          expect(events.last.details!.rows.single.beforeKey, {
            'Entry': 10,
            'Item': 25,
            'Reference': reference,
            'GroupId': 4,
          });
        },
      );
    }

    test('A two-column loot key never renumbers a selected item', () async {
      final driver = _DuplicateInsertDriver();
      GetIt.instance.registerSingleton<GameObjectLootTemplateRepository>(
        _GameObjectTestRepository(Laconic(driver)),
      );
      final vm = GameObjectLootTemplateDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals();
      vm.entryController.init(10);
      vm.itemController.init(20);
      await expectLater(vm.persist(), throwsA(isA<DuplicateKeyException>()));
      expect(driver.items, [20]);
      expect(vm.persistedKey.value, isNull);
      expect(events, isEmpty);
    });

    test('Creature updates use the last saved four-column key', () async {
      GetIt.instance.registerSingleton<CreatureLootTemplateRepository>(
        _CreatureTestRepository(db),
      );
      final vm = CreatureLootTemplateDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals();
      expect(vm.persistedKey.value, isNull);
      await saveNew(vm, 'creature_loot_template');
      const first = CreatureLootTemplateKey(
        entry: 10,
        item: 20,
        reference: 30,
        groupId: 40,
      );
      expect(vm.persistedKey.value, first);
      vm.referenceController.init(0);
      vm.groupIdController.init(41);
      expect(vm.hasReference.value, isFalse);
      expect(vm.persistedKey.value, first);
      await vm.persist();
      expect(events.last.actionType, ActivityActionType.update);
      expect(events.last.details!.rows.single.beforeKey, {
        'Entry': 10,
        'Item': 20,
        'Reference': 30,
        'GroupId': 40,
      });
      expect(
        vm.persistedKey.value,
        const CreatureLootTemplateKey(
          entry: 10,
          item: 20,
          reference: 0,
          groupId: 41,
        ),
      );
      vm.commentController.init('edited');
      await vm.persist();
      expect(events.last.details!.rows.single.beforeKey, {
        'Entry': 10,
        'Item': 20,
        'Reference': 0,
        'GroupId': 41,
      });
    });

    test('Game object uses its own two-column key', () async {
      GetIt.instance.registerSingleton<GameObjectLootTemplateRepository>(
        _GameObjectTestRepository(db),
      );
      final vm = GameObjectLootTemplateDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals();
      await saveNew(vm, 'gameobject_loot_template');
      expect(
        vm.persistedKey.value,
        const GameObjectLootTemplateKey(entry: 10, item: 20),
      );
    });

    test('Pickpocketing uses its own two-column key', () async {
      GetIt.instance.registerSingleton<PickpocketingLootTemplateRepository>(
        _PickpocketingTestRepository(db),
      );
      final vm = PickpocketingLootTemplateDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals();
      await saveNew(vm, 'pickpocketing_loot_template');
      expect(
        vm.persistedKey.value,
        const PickpocketingLootTemplateKey(entry: 10, item: 20),
      );
    });

    test('Skinning keeps its two-column key after a failed update', () async {
      GetIt.instance.registerSingleton<SkinningLootTemplateRepository>(
        _SkinningTestRepository(Laconic(RecordingDriver(affectedRows: 0))),
      );
      final vm = SkinningLootTemplateDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals();
      await saveNew(vm, 'skinning_loot_template');
      const key = SkinningLootTemplateKey(entry: 10, item: 20);
      expect(vm.persistedKey.value, key);
      vm.itemController.init(21);
      await expectLater(vm.persist(), throwsA(isA<RecordNotFoundException>()));
      expect(vm.persistedKey.value, key);
      expect(vm.submitting.value, isFalse);
      expect(FoxyTexts.chinese.resolve(vm.errorMessage.value!), isNotEmpty);
      expect(events, hasLength(1));
    });
  });
}

K _testLootTemplate<R, K, E>({
  required String table,
  required R Function(Laconic) createRepository,
  required E Function(Map<String, Object?>) entityFromJson,
  required K Function(E) keyFromEntity,
  required K Function(Map<String, Object?>) briefKeyFromJson,
  required Map<String, Object?> Function(E) toJson,
  required Future<void> Function(R, K, E) update,
  required Future<void> Function(R, K) destroy,
  required Future<K> Function(R, K) copy,
  required Future<void> Function(R) queryBrief,
  List<String> keyColumns = const ['Entry', 'Item'],
  Map<String, Object?> sameKeyChanges = const {'Reference': 31, 'GroupId': 41},
  Map<String, Object?> candidateChanges = const {'Entry': 11, 'Item': 21},
}) {
  const original = {'Entry': 10, 'Item': 20, 'Reference': 30, 'GroupId': 40};
  final originalEntity = entityFromJson(original);
  final originalKey = keyFromEntity(originalEntity);
  final candidate = entityFromJson({...original, ...candidateChanges});

  group(table, () {
    test('Every primary key field participates in value equality and the brief entity returns the same concrete key', () {
      expectRowKeyEquality(
        originalKey,
        keyFromEntity,
        sameKeyRow: entityFromJson({...original, ...sameKeyChanges}),
        differentKeyRows: [
          for (final column in keyColumns)
            entityFromJson({...original, column: original[column]! + 1}),
        ],
      );
      final briefKey = briefKeyFromJson(original);
      expect(briefKey, isA<K>());
      expect(briefKey, originalKey);
    });

    testRepositoryWrites(
      createRepository: createRepository,
      originalKey: originalKey,
      candidate: candidate,
      missingCandidate: originalEntity,
      update: update,
      destroy: destroy,
      expectedValues: toJson(candidate).values,
      expectedKey: {for (final column in keyColumns) column: original[column]},
      verifyUpdate: (query) => expect(query.sql, contains(table)),
    );

    test('Copying a missing source record reports an error', () async {
      final repository = createRepository(
        Laconic(RecordingDriver(affectedRows: 0)),
      );
      await expectLater(
        copy(repository, originalKey),
        throwsA(isA<RecordNotFoundException>()),
      );
    });

    testBriefPagination(
      queryPageTwo: (laconic) => queryBrief(createRepository(laconic)),
      tableAlias: 'lt',
      verifyQuery: (query) {
        expect(query.sql, contains(table));
        expect(query.sql, isNot(contains('lt.LootMode')));
        expect(query.sql, isNot(contains('lt.Comment')));
      },
    );
  });

  return originalKey;
}

class _CreatureTestRepository extends CreatureLootTemplateRepository {
  @override
  final Laconic laconic;
  _CreatureTestRepository(this.laconic);
}

class _DisenchantTestRepository extends DisenchantLootTemplateRepository {
  @override
  final Laconic laconic;
  _DisenchantTestRepository(this.laconic);
}

class _DuplicateInsertDriver extends RecordingDriver {
  final items = <Object?>[];

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) async {
    items.add(params[1]);
    if (items.length == 1) {
      throw LaconicException('duplicate key', driver: 'mysql', code: '1062');
    }
  }
}

class _GameObjectTestRepository extends GameObjectLootTemplateRepository {
  @override
  final Laconic laconic;
  _GameObjectTestRepository(this.laconic);
}

class _ItemTestRepository extends ItemLootTemplateRepository {
  @override
  final Laconic laconic;
  _ItemTestRepository(this.laconic);
}

class _MillingTestRepository extends MillingLootTemplateRepository {
  @override
  final Laconic laconic;
  _MillingTestRepository(this.laconic);
}

class _PickpocketingTestRepository extends PickpocketingLootTemplateRepository {
  @override
  final Laconic laconic;
  _PickpocketingTestRepository(this.laconic);
}

class _ProspectingTestRepository extends ProspectingLootTemplateRepository {
  @override
  final Laconic laconic;
  _ProspectingTestRepository(this.laconic);
}

class _ReferenceTestRepository extends ReferenceLootTemplateRepository {
  @override
  final Laconic laconic;
  _ReferenceTestRepository(this.laconic);
}

class _SkinningTestRepository extends SkinningLootTemplateRepository {
  @override
  final Laconic laconic;
  _SkinningTestRepository(this.laconic);
}
