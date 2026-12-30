import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_default_trainer_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_trainer_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/trainer_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/trainer_locale_entity.dart';
import 'package:foxy/feature/game_data/creature/page/trainer/trainer_detail_page.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_default_trainer_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_trainer_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/trainer_locale_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/trainer_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_default_trainer_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_trainer_linked_list_view_model.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';

import 'in_memory_row_editing.dart';
import 'inline_editing_expectations.dart';
import 'repository_contract.dart';
import 'row_key_expectations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('trainer row locators and Brief entity', () {
    test('NpcTrainerKey includes TrainerId and SpellId in value equality', () {
      const entity = NpcTrainerEntity(trainerId: 10, spellId: 20);
      final key = NpcTrainerKey.fromEntity(entity);
      const brief = BriefNpcTrainerEntity(trainerId: 10, spellId: 20);

      expectRowKeyEquality(
        key,
        NpcTrainerKey.fromEntity,
        sameKeyRow: entity.copyWith(moneyCost: 30),
        differentKeyRows: [
          entity.copyWith(trainerId: 11),
          entity.copyWith(spellId: 21),
        ],
      );
      expect(brief.key, key);
    });

    test('CreatureId identifies rows using the physical int value', () {
      const entity = CreatureDefaultTrainerEntity(
        creatureId: 10,
        trainerId: 20,
      );
      final key = entity.creatureId;
      final same = (entity.copyWith(trainerId: 21)).creatureId;

      expect(key, same);
      expect(key.hashCode, same.hashCode);
      expect(key, isNot((entity.copyWith(creatureId: 11)).creatureId));
    });

    test('Trainer and TrainerLocale entities serialize target SQL columns and display labels', () {
      expect(const TrainerEntity().toJson().keys.toSet(), {
        'Id',
        'Type',
        'Requirement',
        'Greeting',
        'VerifiedBuild',
      });
      expect(const TrainerLocaleEntity().toJson().keys.toSet(), {
        'Id',
        'locale',
        'Greeting_lang',
        'VerifiedBuild',
      });
      const brief = BriefTrainerEntity(
        id: 1,
        type: 2,
        requirement: 2259,
        greeting: 'Hello',
        localeGreeting: '你好',
        requirementSpellName: '炼金术',
      );
      expect(FoxyTexts.chinese.resolve(brief.typeLabel), '专业技能训练师');
      expect(brief.displayGreeting, '你好');
      expect(brief.displayRequirementFor(FoxyTexts.chinese), '炼金术');
      final en = FoxyTexts.english;
      expect(brief.displayRequirementFor(en), '炼金术');
      const warrior = BriefTrainerEntity(type: 0, requirement: 1);
      const human = BriefTrainerEntity(type: 1, requirement: 1);
      expect(warrior.displayRequirementFor(en), 'Warrior');
      expect(human.displayRequirementFor(en), 'Human');
      const raw = BriefTrainerEntity(
        requirement: 1,
        requirementSpellName: '战士',
      );
      expect(raw.displayRequirementFor(en), '战士');
      expect(TrainerDetailPage.disabledTabIndexes(null, 2), {1});
      expect(TrainerDetailPage.disabledTabIndexes(0, 2), {1});
      expect(TrainerDetailPage.disabledTabIndexes(1, 2), isEmpty);
    });
  });

  group('repository write contracts', () {
    group('TrainerRepository', () {
      const originalKey = 10;
      const candidate = TrainerEntity(
        id: 11,
        type: 0,
        requirement: 8,
        greeting: 'Welcome mage',
        verifiedBuild: 12340,
      );

      testRepositoryWrites(
        createRepository: _TestTrainerRepository.new,
        originalKey: originalKey,
        candidate: candidate,
        missingCandidate: const TrainerEntity(id: originalKey),
        update: (repository, key, row) => repository.updateTrainer(key, row),
        destroy: (repository, key) => repository.destroyTrainer(key),
        expectedValues: candidate.toJson().values,
        expectedKey: {'Id': originalKey},
      );
    });

    group('TrainerLocaleRepository', () {
      const originalKey = TrainerLocaleKey(id: 10, locale: 'zhCN');
      const candidate = TrainerLocaleEntity(
        id: 10,
        locale: 'zhTW',
        greetingLang: '歡迎',
        verifiedBuild: 12340,
      );

      testRepositoryWrites(
        createRepository: _TestTrainerLocaleRepository.new,
        originalKey: originalKey,
        candidate: candidate,
        missingCandidate: const TrainerLocaleEntity(),
        update: (repository, key, row) =>
            repository.updateTrainerLocale(key, row),
        destroy: (repository, key) => repository.destroyTrainerLocale(key),
        expectedValues: candidate.toJson().values,
        expectedKey: {'Id': originalKey.id, 'locale': originalKey.locale},
      );
    });
    group('NpcTrainerRepository', () {
      const originalKey = NpcTrainerKey(trainerId: 10, spellId: 20);
      const candidate = NpcTrainerEntity(
        trainerId: 11,
        spellId: 21,
        moneyCost: 22,
        reqSkillLine: 23,
        reqSkillRank: 24,
        reqAbility1: 25,
        reqAbility2: 26,
        reqAbility3: 27,
        reqLevel: 28,
        verifiedBuild: 12340,
      );

      testRepositoryWrites(
        createRepository: _TestNpcTrainerRepository.new,
        originalKey: originalKey,
        candidate: candidate,
        missingCandidate: const NpcTrainerEntity(),
        update: (repository, key, row) => repository.updateNpcTrainer(key, row),
        destroy: (repository, key) => repository.destroyNpcTrainer(key),
        expectedValues: candidate.toJson().values,
        expectedKey: {
          'TrainerId': originalKey.trainerId,
          'SpellId': originalKey.spellId,
        },
      );
    });

    group('CreatureDefaultTrainerRepository', () {
      const originalKey = 10;
      const candidate = CreatureDefaultTrainerEntity(
        creatureId: 11,
        trainerId: 20,
      );

      testRepositoryWrites(
        createRepository: _TestCreatureDefaultTrainerRepository.new,
        originalKey: originalKey,
        candidate: candidate,
        missingCandidate: const CreatureDefaultTrainerEntity(
          creatureId: originalKey,
        ),
        update: (repository, key, row) =>
            repository.updateCreatureDefaultTrainer(key, row),
        destroy: (repository, key) =>
            repository.destroyCreatureDefaultTrainer(key),
        expectedValues: candidate.toJson().values,
        expectedKey: {'CreatureId': originalKey},
      );
    });

    testBriefPagination(
      queryPageTwo: (laconic) =>
          _TestNpcTrainerRepository(laconic).getBriefNpcTrainers(10, page: 2),
      tableAlias: 'ts',
      verifyQuery: (query) {
        expect(query.sql, isNot(contains('ReqSkillRank')));
        expect(query.sql, isNot(contains('VerifiedBuild')));
      },
    );
  });

  group('NpcTrainer inline editing identity', () {
    late _FakeNpcTrainerRepository repository;

    late NpcTrainerLinkedListViewModel viewModel;

    setUp(() async {
      repository = _FakeNpcTrainerRepository([
        const NpcTrainerEntity(trainerId: 100, spellId: 20),
      ]);
      GetIt.instance.registerSingleton<NpcTrainerRepository>(repository);

      viewModel = NpcTrainerLinkedListViewModel();
      addTearDown(viewModel.dispose);
      await viewModel.initSignals(linkKey: 100);
      viewModel.selectedKey.value = viewModel.items.value.single.key;
      await viewModel.edit(viewModel.selectedKey.value!);
    });

    tearDown(() async => GetIt.instance.reset());

    test('Changing a composite key updates by the old key and clears the current edit state on success', () async {
      const originalKey = NpcTrainerKey(trainerId: 100, spellId: 20);
      expect(viewModel.editingKey.value, originalKey);

      viewModel.trainerIdController.init(101);
      viewModel.spellIdController.init(21);
      await viewModel.persist();

      expect(repository.updateKeys, [originalKey]);
      expect(repository.rows.single.trainerId, 101);
      expect(repository.rows.single.spellId, 21);
      expect(viewModel.items.value, isEmpty);
      expect(viewModel.selectedKey.value, isNull);
      expect(viewModel.editingKey.value, isNull);
    });

    test('A failed save retains editingKey and the corrected retry uses the old key', () async {
      const originalKey = NpcTrainerKey(trainerId: 100, spellId: 20);
      viewModel.spellIdController.init(21);

      await expectSaveRetry(
        repository: repository,
        originalKey: originalKey,
        editingKey: viewModel.editingKey,
        persist: viewModel.persist,
      );
    });

    test(
      'Changing the parent and creating clear the old row identity',
      () async {
        await expectParentChangeAndCreateClearIdentity(
          editingKey: viewModel.editingKey,
          selectedKey: viewModel.selectedKey,
          changeParent: () async {
            await viewModel.setLinkKey(200);
            expect(viewModel.linkKey.value, 200);
          },
          create: viewModel.create,
        );
        expect(viewModel.trainerIdController.collect(), 200);
        viewModel.spellIdController.init(50);
        await viewModel.persist();
        expect(repository.storeCount, 1);
      },
    );
  });

  group('CreatureDefaultTrainerLinkedDetailViewModel', () {
    late _FakeCreatureDefaultTrainerRepository relationRepository;
    late CreatureDefaultTrainerLinkedDetailViewModel viewModel;

    setUp(() {
      relationRepository = _FakeCreatureDefaultTrainerRepository({
        10: const CreatureDefaultTrainerEntity(creatureId: 10, trainerId: 100),
      });
      GetIt.instance.registerSingleton<CreatureDefaultTrainerRepository>(
        relationRepository,
      );
      viewModel = CreatureDefaultTrainerLinkedDetailViewModel();
      addTearDown(viewModel.dispose);
    });

    tearDown(() async => GetIt.instance.reset());

    test(
      'saves a default trainer and resets the editor when switching creatures',
      () async {
        await viewModel.initSignals(linkKey: 20);
        expect(viewModel.editingKey.value, isNull);
        expect(viewModel.creatureIdController.collect(), 20);
        expect(viewModel.trainerIdController.collect(), 0);

        viewModel.trainerIdController.init(105);
        await viewModel.persist();
        expect(relationRepository.rows[20]?.trainerId, 105);
        expect(viewModel.editingKey.value, 20);

        viewModel.trainerIdController.init(106);
        await viewModel.persist();
        expect(relationRepository.rows[20]?.trainerId, 106);

        await relationRepository.destroyCreatureDefaultTrainer(20);
        expect(relationRepository.rows[20], isNull);
        await viewModel.setLinkKey(10);
        expect(viewModel.editingKey.value, 10);
        expect(viewModel.trainerIdController.collect(), 100);
        await viewModel.setLinkKey(20);
        expect(viewModel.editingKey.value, isNull);
        expect(viewModel.trainerIdController.collect(), 0);
      },
    );
  });
}

class _FakeCreatureDefaultTrainerRepository
    extends CreatureDefaultTrainerRepository {
  final Map<int, CreatureDefaultTrainerEntity> rows;

  _FakeCreatureDefaultTrainerRepository(this.rows);

  @override
  Future<void> destroyCreatureDefaultTrainer(int key) async {
    rows.remove(key);
  }

  @override
  Future<CreatureDefaultTrainerEntity?> getCreatureDefaultTrainer(
    int key,
  ) async {
    return rows[key];
  }

  @override
  Future<int> storeCreatureDefaultTrainer(
    CreatureDefaultTrainerEntity entity,
  ) async {
    rows[entity.creatureId] = entity;
    return entity.creatureId;
  }

  @override
  Future<void> updateCreatureDefaultTrainer(
    int originalKey,
    CreatureDefaultTrainerEntity entity,
  ) async {
    rows.remove(originalKey);
    rows[entity.creatureId] = entity;
  }
}

class _FakeNpcTrainerRepository extends NpcTrainerRepository
    with InMemoryRowEditing<NpcTrainerEntity, NpcTrainerKey> {
  @override
  final List<NpcTrainerEntity> rows;
  int storeCount = 0;

  _FakeNpcTrainerRepository(this.rows);

  @override
  Future<int> countNpcTrainers(int trainerId) async {
    return rows.where((row) => row.trainerId == trainerId).length;
  }

  @override
  Future<List<BriefNpcTrainerEntity>> getBriefNpcTrainers(
    int trainerId, {
    int page = 1,
  }) async {
    return rows
        .where((row) => row.trainerId == trainerId)
        .map(
          (row) => BriefNpcTrainerEntity(
            trainerId: row.trainerId,
            spellId: row.spellId,
            moneyCost: row.moneyCost,
            reqSkillLine: row.reqSkillLine,
            reqLevel: row.reqLevel,
          ),
        )
        .toList();
  }

  @override
  Future<NpcTrainerEntity?> getNpcTrainer(NpcTrainerKey key) async =>
      findRow(key);

  @override
  NpcTrainerKey keyOf(NpcTrainerEntity row) => NpcTrainerKey.fromEntity(row);

  @override
  Future<void> storeNpcTrainer(NpcTrainerEntity trainer) async {
    storeCount++;
    rows.add(trainer);
  }

  @override
  Future<void> updateNpcTrainer(
    NpcTrainerKey originalKey,
    NpcTrainerEntity trainer,
  ) async => updateRow(originalKey, trainer);
}

class _TestCreatureDefaultTrainerRepository
    extends CreatureDefaultTrainerRepository {
  @override
  final Laconic laconic;

  _TestCreatureDefaultTrainerRepository(this.laconic);
}

class _TestNpcTrainerRepository extends NpcTrainerRepository {
  @override
  final Laconic laconic;

  _TestNpcTrainerRepository(this.laconic);
}

class _TestTrainerLocaleRepository extends TrainerLocaleRepository {
  @override
  final Laconic laconic;

  _TestTrainerLocaleRepository(this.laconic);
}

class _TestTrainerRepository extends TrainerRepository {
  @override
  final Laconic laconic;

  _TestTrainerRepository(this.laconic);
}
