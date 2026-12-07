import 'package:foxy/feature/game_data/creature/creature_di.dart';
import 'package:foxy/feature/game_data/dialogue/dialogue_di.dart';
import 'package:foxy/feature/game_data/item/item_di.dart';
import 'package:foxy/feature/game_data/loot/loot_di.dart';
import 'package:foxy/feature/game_data/quest/quest_di.dart';
import 'package:foxy/feature/game_data/reference/reference_di.dart';
import 'package:foxy/feature/game_data/rule/rule_di.dart';
import 'package:foxy/feature/game_data/spell/spell_di.dart';
import 'package:foxy/feature/game_data/world/world_di.dart';
import 'package:get_it/get_it.dart';

abstract final class GameDataDi {
  static void register(GetIt getIt) {
    CreatureDi.register(getIt);
    DialogueDi.register(getIt);
    ItemDi.register(getIt);
    LootDi.register(getIt);
    QuestDi.register(getIt);
    ReferenceDi.register(getIt);
    RuleDi.register(getIt);
    SpellDi.register(getIt);
    WorldDi.register(getIt);
  }
}
