import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_default_trainer_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_equip_template_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_on_kill_reputation_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_quest_item_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_addon_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_model_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_movement_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_resistance_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_spell_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_trainer_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_detail_page.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_model_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_resistance_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_spell_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_trainer_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/item/repository/dbc_item_repository.dart';
import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy_core/foxy_core.dart';

void main() {
  test('Entities for all 11 related tabs serialize the target SQL columns', () {
    expect(const CreatureTemplateAddonEntity().toJson().keys.toSet(), {
      'entry',
      'path_id',
      'mount',
      'emote',
      'bytes1',
      'bytes2',
      'visibilityDistanceType',
      'auras',
    });
    expect(const CreatureTemplateModelEntity().toJson().keys.toSet(), {
      'CreatureID',
      'Idx',
      'CreatureDisplayID',
      'DisplayScale',
      'Probability',
      'VerifiedBuild',
    });
    expect(const CreatureTemplateMovementEntity().toJson().keys.toSet(), {
      'CreatureId',
      'Ground',
      'Swim',
      'Flight',
      'Rooted',
      'Chase',
      'Random',
      'InteractionPauseTimer',
    });
    expect(const CreatureOnKillReputationEntity().toJson().keys.toSet(), {
      'creature_id',
      'RewOnKillRepFaction1',
      'RewOnKillRepFaction2',
      'MaxStanding1',
      'MaxStanding2',
      'IsTeamAward1',
      'IsTeamAward2',
      'RewOnKillRepValue1',
      'RewOnKillRepValue2',
      'TeamDependent',
    });
    expect(const CreatureTemplateResistanceEntity().toJson().keys.toSet(), {
      'CreatureID',
      'School',
      'Resistance',
      'VerifiedBuild',
    });
    expect(const CreatureTemplateSpellEntity().toJson().keys.toSet(), {
      'CreatureID',
      'Index',
      'Spell',
      'VerifiedBuild',
    });
    expect(const CreatureEquipTemplateEntity().toJson().keys.toSet(), {
      'CreatureID',
      'ID',
      'ItemID1',
      'ItemID2',
      'ItemID3',
      'VerifiedBuild',
    });
    expect(const CreatureQuestItemEntity().toJson().keys.toSet(), {
      'CreatureEntry',
      'Idx',
      'ItemId',
      'VerifiedBuild',
    });
    expect(const NpcVendorEntity().toJson().keys.toSet(), {
      'entry',
      'slot',
      'item',
      'maxcount',
      'incrtime',
      'ExtendedCost',
      'VerifiedBuild',
    });
    expect(const NpcTrainerEntity().toJson().keys.toSet(), {
      'TrainerId',
      'SpellId',
      'MoneyCost',
      'ReqSkillLine',
      'ReqSkillRank',
      'ReqAbility1',
      'ReqAbility2',
      'ReqAbility3',
      'ReqLevel',
      'VerifiedBuild',
    });
    expect(const CreatureDefaultTrainerEntity().toJson().keys.toSet(), {
      'CreatureId',
      'TrainerId',
    });
    expect(const CreatureLootTemplateEntity().toJson().keys.toSet(), {
      'Entry',
      'Item',
      'Reference',
      'Chance',
      'QuestRequired',
      'LootMode',
      'GroupId',
      'MinCount',
      'MaxCount',
      'Comment',
    });
  });

  test(
    'Related tables use the same composite primary keys as AzerothCore SQL',
    () {
      expect(
        NpcVendorRepository().activityKey(
          const NpcVendorKey(entry: 1, item: 2, extendedCost: 3),
        ),
        {'entry': 1, 'item': 2, 'ExtendedCost': 3},
      );
      expect(
        NpcTrainerRepository().activityKey(
          const NpcTrainerKey(trainerId: 1, spellId: 2),
        ),
        {'TrainerId': 1, 'SpellId': 2},
      );
      expect(
        CreatureLootTemplateRepository().activityKey(
          const CreatureLootTemplateKey(
            entry: 1,
            item: 2,
            reference: 3,
            groupId: 4,
          ),
        ),
        {'Entry': 1, 'Item': 2, 'Reference': 3, 'GroupId': 4},
      );
      expect(
        PickpocketingLootTemplateRepository().activityKey(
          const PickpocketingLootTemplateKey(entry: 1, item: 2),
        ),
        {'Entry': 1, 'Item': 2},
      );
      expect(
        SkinningLootTemplateRepository().activityKey(
          const SkinningLootTemplateKey(entry: 1, item: 2),
        ),
        {'Entry': 1, 'Item': 2},
      );
    },
  );

  test('New loot rows do not auto-assign an item foreign key', () async {
    final repository = CreatureLootTemplateRepository();
    final loot = await repository.createCreatureLootTemplate(123);
    expect(loot.entry, 123);
    expect(loot.item, 0);
  });

  test('The equipment template Item.dbc picker allows only server-supported wield slots', () {
    expect(DbcItemRepository.handEquippableInventoryTypes.toSet(), {
      13,
      14,
      15,
      17,
      21,
      22,
      23,
      25,
      26,
    });
  });

  test('Resistance schools and spell slots allocate only unused server-supported values', () {
    expect(
      CreatureTemplateResistanceRepository.nextAvailableSchool({1, 3, 4}),
      2,
    );
    expect(
      () => CreatureTemplateResistanceRepository.nextAvailableSchool({
        1,
        2,
        3,
        4,
        5,
        6,
      }),
      throwsA(isA<ValidationException>()),
    );
    expect(CreatureTemplateSpellRepository.nextAvailableIndex({0, 1, 3}), 2);
    expect(
      () => CreatureTemplateSpellRepository.nextAvailableIndex({
        for (var index = 0; index <= 7; index++) index,
      }),
      throwsA(isA<ValidationException>()),
    );
  });

  test('Model index allocation picks the lowest unused non-negative Idx', () {
    expect(CreatureTemplateModelRepository.nextAvailableIdx(const []), 0);
    expect(CreatureTemplateModelRepository.nextAvailableIdx({0, 2}), 1);
    expect(CreatureTemplateModelRepository.nextAvailableIdx({0, 1, 2, 3}), 4);
  });

  test(
    'Waypoint and loot tabs require saved parents and their own positive IDs',
    () {
      expect(
        CreatureTemplateDetailPage.disabledTabIndexes(null, 19, pathId: 0),
        {for (var index = 1; index < 19; index++) index},
      );
      expect(CreatureTemplateDetailPage.disabledTabIndexes(0, 19, pathId: 0), {
        for (var index = 1; index < 19; index++) index,
      });
      expect(CreatureTemplateDetailPage.disabledTabIndexes(1, 19, pathId: 0), {
        2,
        12,
        13,
        14,
      });
      expect(
        CreatureTemplateDetailPage.disabledTabIndexes(
          1,
          19,
          pathId: 420,
          template: const CreatureTemplateEntity(entry: 1, lootId: 100),
        ),
        {13, 14},
      );
      expect(
        CreatureTemplateDetailPage.disabledTabIndexes(
          1,
          19,
          pathId: 420,
          template: const CreatureTemplateEntity(
            entry: 1,
            lootId: 100,
            pickpocketLoot: 200,
            skinLoot: 300,
          ),
        ),
        isEmpty,
      );
    },
  );
}
