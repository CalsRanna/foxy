import 'package:foxy/feature/game_data/creature/semantics/npc_vendor_field_semantics.dart';
import 'package:foxy/feature/game_data/creature/semantics/trainer_field_semantics.dart';
import 'package:foxy/feature/game_data/dialogue/semantics/gossip_menu_option_field_semantics.dart';
import 'package:foxy/feature/game_data/item/semantics/item_field_semantics.dart';
import 'package:foxy/feature/game_data/loot/semantics/loot_field_semantics.dart';
import 'package:foxy/feature/game_data/quest/semantics/quest_field_semantics.dart';
import 'package:foxy/feature/game_data/reference/semantics/lock_field_semantics.dart';
import 'package:foxy/feature/game_data/rule/semantics/condition_field_semantics.dart';
import 'package:foxy/feature/game_data/rule/semantics/disable_field_semantics.dart';
import 'package:foxy/feature/game_data/rule/semantics/smart_script_field_semantics.dart';
import 'package:foxy/feature/game_data/spell/semantics/spell_field_semantics.dart';
import 'package:foxy/feature/game_data/spell/semantics/spell_group_field_semantics.dart';
import 'package:foxy/feature/game_data/spell/semantics/spell_item_enchantment_field_semantics.dart';
import 'package:foxy/feature/game_data/world/semantics/achievement_field_semantics.dart';
import 'package:foxy/feature/game_data/world/semantics/dungeon_access_field_semantics.dart';
import 'package:foxy/feature/game_data/world/semantics/game_object_field_semantics.dart';
import 'package:foxy/feature/game_data/world/semantics/player_create_info_action_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/message.dart';

// Shared by the reference graph, activity log and agent table catalog.
// Domain-specific conditional branches are imported here for the generated parts.
part 'game_data_field_semantics.creature.g.dart';
part 'game_data_field_semantics.dialogue.g.dart';
part 'game_data_field_semantics.item.g.dart';
part 'game_data_field_semantics.loot.g.dart';
part 'game_data_field_semantics.quest.g.dart';
part 'game_data_field_semantics.reference.g.dart';
part 'game_data_field_semantics.rule.g.dart';
part 'game_data_field_semantics.spell.g.dart';
part 'game_data_field_semantics.world.g.dart';

abstract final class GameDataFieldSemantics {
  static const values = <String, Map<String, ColumnSemantics>>{
    ..._creatureSemantics,
    ..._dialogueSemantics,
    ..._itemSemantics,
    ..._lootSemantics,
    ..._questSemantics,
    ..._referenceSemantics,
    ..._ruleSemantics,
    ..._spellSemantics,
    ..._worldSemantics,
  };
}
