import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/entity/creature_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/creature_template/creature_default_trainer_view.dart';
import 'package:foxy/page/creature_template/creature_equip_template_view.dart';
import 'package:foxy/page/creature_template/creature_loot_template_view.dart';
import 'package:foxy/page/creature_template/creature_on_kill_reputation_view.dart';
import 'package:foxy/page/creature_template/creature_quest_item_view.dart';
import 'package:foxy/page/creature_template/creature_template_addon_view.dart';
import 'package:foxy/page/creature_template/creature_template_model_view.dart';
import 'package:foxy/page/creature_template/creature_template_movement_view.dart';
import 'package:foxy/page/creature_template/creature_template_resistance_view.dart';
import 'package:foxy/page/creature_template/creature_template_spell_view.dart';
import 'package:foxy/page/creature_template/creature_template_text_view.dart';
import 'package:foxy/page/creature_template/creature_template_view.dart';
import 'package:foxy/page/creature_template/npc_vendor_view.dart';
import 'package:foxy/page/creature_template/pickpocketing_loot_template_view.dart';
import 'package:foxy/page/creature_template/skinning_loot_template_view.dart';
import 'package:foxy/view_model/creature_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_page_layout.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
    CreatureTemplateEntity? template,
  }) {
    if (entry == null || entry <= 0) {
      return {for (var index = 1; index < tabCount; index++) index};
    }
    return {
      if ((template?.lootId ?? 0) <= 0) 11,
      if ((template?.pickpocketLoot ?? 0) <= 0) 12,
      if ((template?.skinLoot ?? 0) <= 0) 13,
    };
  }
}

class _CreatureTemplateDetailPageState
    extends State<CreatureTemplateDetailPage> {
  final viewModel = GetIt.instance.get<CreatureTemplateDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    const tabs = [
      Text('生物模板'),
      Text('模板补充'),
      Text('外观模型'),
      Text('移动方式'),
      Text('击杀声望'),
      Text('抗性'),
      Text('技能'),
      Text('装备模板'),
      Text('任务物品'),
      Text('商人'),
      Text('训练师'),
      Text('击杀掉落'),
      Text('偷窃掉落'),
      Text('剥皮掉落'),
      Text('生物台词'),
    ];
    return SignalBuilder(
      builder: (_) {
        final key = viewModel.persistedKey.value;
        final template = viewModel.entity.value;
        final creatureId = key ?? 0;
        return FoxyDetailPageLayout(
          title: '生物详情',
          recordKey: key == null ? null : '#$key',
          recordName: template?.name,
          isNew: key == null,
          child: FoxyTab(
            tabs: tabs,
            contents: [
              CreatureTemplateView(
                key: ValueKey('main-$key'),
                viewModel: viewModel,
              ),
              CreatureTemplateAddonView(
                key: ValueKey('addon-$creatureId'),
                creatureId: creatureId,
              ),
              _scrollable(
                CreatureTemplateModelView(
                  key: ValueKey('model-$creatureId'),
                  creatureId: creatureId,
                ),
              ),
              CreatureTemplateMovementView(
                key: ValueKey('movement-$creatureId'),
                creatureId: creatureId,
              ),
              CreatureOnKillReputationView(
                key: ValueKey('reputation-$creatureId'),
                creatureId: creatureId,
              ),
              _scrollable(
                CreatureTemplateResistanceView(
                  key: ValueKey('resistance-$creatureId'),
                  creatureId: creatureId,
                ),
              ),
              _scrollable(
                CreatureTemplateSpellView(
                  key: ValueKey('spell-$creatureId'),
                  creatureId: creatureId,
                ),
              ),
              _scrollable(
                CreatureEquipTemplateView(
                  key: ValueKey('equip-$creatureId'),
                  creatureId: creatureId,
                ),
              ),
              _scrollable(
                CreatureQuestItemView(
                  key: ValueKey('quest-item-$creatureId'),
                  creatureId: creatureId,
                ),
              ),
              _scrollable(
                NpcVendorView(
                  key: ValueKey('vendor-$creatureId'),
                  creatureId: creatureId,
                ),
              ),
              CreatureDefaultTrainerView(
                key: ValueKey('trainer-$creatureId'),
                creatureId: creatureId,
              ),
              _scrollable(
                CreatureLootTemplateView(
                  key: ValueKey('loot-${template?.lootId ?? 0}'),
                  linkKey: template?.lootId ?? 0,
                ),
              ),
              _scrollable(
                PickpocketingLootTemplateView(
                  key: ValueKey('pickpocket-${template?.pickpocketLoot ?? 0}'),
                  linkKey: template?.pickpocketLoot ?? 0,
                ),
              ),
              _scrollable(
                SkinningLootTemplateView(
                  key: ValueKey('skinning-${template?.skinLoot ?? 0}'),
                  linkKey: template?.skinLoot ?? 0,
                ),
              ),
              _scrollable(
                CreatureTemplateTextView(
                  key: ValueKey('text-$creatureId'),
                  creatureId: creatureId,
                ),
              ),
            ],
            disabledIndexes: CreatureTemplateDetailPage.disabledTabIndexes(
              key,
              tabs.length,
              template: template,
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(key: widget.creatureTemplateKey);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }

  Widget _scrollable(Widget child) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: child,
    );
  }
}
