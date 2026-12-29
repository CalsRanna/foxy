import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature/creature_list_page.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_default_trainer_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_equip_template_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_loot_template_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_on_kill_reputation_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_quest_item_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_addon_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_model_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_movement_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_resistance_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_spell_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_text_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/npc_vendor_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/pickpocketing_loot_template_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/skinning_loot_template_view.dart';
import 'package:foxy/feature/game_data/creature/page/waypoint_data/waypoint_data_list_page.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/entity_quest_relation_view.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/entity_smart_script_view.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class CreatureTemplateDetailPage extends StatefulWidget {
  final int? creatureTemplateKey;

  const CreatureTemplateDetailPage({super.key, this.creatureTemplateKey});

  @override
  State<CreatureTemplateDetailPage> createState() =>
      _CreatureTemplateDetailPageState();

  static Set<int> disabledTabIndexes(
    int? entry,
    int tabCount, {
    required int pathId,
    CreatureTemplateEntity? template,
  }) {
    if (entry == null || entry <= 0) {
      return {for (var index = 1; index < tabCount; index++) index};
    }
    return {
      if (pathId <= 0) 2,
      if ((template?.lootId ?? 0) <= 0) 12,
      if ((template?.pickpocketLoot ?? 0) <= 0) 13,
      if ((template?.skinLoot ?? 0) <= 0) 14,
    };
  }

  static Map<int, String> disabledTabTooltips(
    int? entry, {
    FoxyTexts? texts,
    required int pathId,
    CreatureTemplateEntity? template,
  }) {
    if (entry == null || entry <= 0) return const {};
    return {
      if (pathId <= 0)
        2: (texts ?? FoxyTexts.chinese)
            .modules
            .creatureTemplate
            .disabledTabTooltips,
      if ((template?.lootId ?? 0) <= 0)
        12: (texts ?? FoxyTexts.chinese)
            .modules
            .creatureTemplate
            .disabledTabTooltipLoot,
      if ((template?.pickpocketLoot ?? 0) <= 0)
        13: (texts ?? FoxyTexts.chinese)
            .modules
            .creatureTemplate
            .disabledTabTooltipPickpocketLoot,
      if ((template?.skinLoot ?? 0) <= 0)
        14: (texts ?? FoxyTexts.chinese)
            .modules
            .creatureTemplate
            .disabledTabTooltipSkinningLoot,
    };
  }
}

class _CreatureTemplateDetailPageState extends State<CreatureTemplateDetailPage>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureTemplateDetailViewModel>();
  final addon = GetIt.instance
      .get<CreatureTemplateAddonLinkedDetailViewModel>();
  late final VoidCallback _unsubscribeKey;

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => addon.refreshError;

  @override
  FoxyMessage? get dialogFailure => addon.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      Text(context.t.common.basicInfo),
      Text(context.t.tabs.addon),
      Text(context.t.tabs.waypoints),
      Text(context.t.tabs.models),
      Text(context.t.tabs.movement),
      Text(context.t.tabs.killReputation),
      Text(context.t.tabs.resistances),
      Text(context.t.tabs.creatureSpells),
      Text(context.t.tabs.equipment),
      Text(context.t.tabs.questItems),
      Text(context.t.tabs.vendor),
      Text(context.t.tabs.trainer),
      Text(context.t.tabs.killLoot),
      Text(context.t.tabs.pickpocketingLoot),
      Text(context.t.tabs.skinningLoot),
      Text(context.t.tabs.creatureText),
      Text(context.t.tabs.smartaiScripts),
      Text(context.t.tabs.linkedQuests),
      Text(context.t.tabs.spawns),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final pathId = addon.editingKey.value == key
            ? addon.entity.value?.pathId ?? 0
            : 0;
        final template = viewModel.entity.value;
        final creatureId = key ?? 0;
        return FoxyDetailPageLayout(
          title: RouterMenu.creatureTemplate.detailTitle(context.t),
          persistedKey: key,
          recordKey: key == null ? null : '#$key',
          recordName: template?.name,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              CreatureTemplateView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              CreatureTemplateAddonView(
                key: ValueKey('addon-$key'),
                viewModel: addon,
              ),
              WaypointDataListView(
                key: ValueKey('waypoints-$key-$pathId'),
                pathId: pathId,
              ),
              CreatureTemplateModelView(creatureId: creatureId),
              CreatureTemplateMovementView(creatureId: creatureId),
              CreatureOnKillReputationView(creatureId: creatureId),
              CreatureTemplateResistanceView(creatureId: creatureId),
              CreatureTemplateSpellView(creatureId: creatureId),
              CreatureEquipTemplateView(creatureId: creatureId),
              CreatureQuestItemView(creatureId: creatureId),
              NpcVendorView(creatureId: creatureId),
              CreatureDefaultTrainerView(creatureId: creatureId),
              CreatureLootTemplateView(linkKey: template?.lootId ?? 0),
              PickpocketingLootTemplateView(
                linkKey: template?.pickpocketLoot ?? 0,
              ),
              SkinningLootTemplateView(linkKey: template?.skinLoot ?? 0),
              CreatureTemplateTextView(creatureId: creatureId),
              EntitySmartScriptView(entryOrGuid: creatureId, sourceType: 0),
              EntityQuestRelationView(
                entityId: creatureId,
                isGameObject: false,
              ),
              CreatureListView(
                key: ValueKey('spawns-$creatureId'),
                templateId: creatureId,
              ),
            ],
            disabledIndexes: CreatureTemplateDetailPage.disabledTabIndexes(
              key,
              tabs.length,
              pathId: pathId,
              template: template,
            ),
            disabledTooltip: context.t.common.saveFirst,
            disabledTooltips: CreatureTemplateDetailPage.disabledTabTooltips(
              key,
              texts: context.t,
              pathId: pathId,
              template: template,
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _unsubscribeKey();
    addon.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _unsubscribeKey = viewModel.persistedKey.subscribe((key) {
      if (key != null && key > 0) addon.setLinkKey(key);
    });
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(key: widget.creatureTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
