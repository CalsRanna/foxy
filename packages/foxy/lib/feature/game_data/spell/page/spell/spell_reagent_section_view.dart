import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Totem, reagent, and advanced miscellaneous sections of [SpellView].
class SpellReagentSectionView extends StatelessWidget {
  final SpellDetailViewModel viewModel;

  const SpellReagentSectionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final vm = viewModel;
    // === Totems/casting materials ===
    final requiredTotemCategoryID0Input = FoxyFormItem(
      label: '图腾 0 类型',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.totemCategory,
        placeholder: 'RequiredTotemCategoryID0',
        controller: vm.requiredTotemCategoryID0Controller,
      ),
    );
    final totem0Input = FoxyFormItem(
      label: '图腾 0',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Totem0',
        controller: vm.totem0Controller,
      ),
    );
    final requiredTotemCategoryID1Input = FoxyFormItem(
      label: '图腾 1 类型',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.totemCategory,
        placeholder: 'RequiredTotemCategoryID1',
        controller: vm.requiredTotemCategoryID1Controller,
      ),
    );
    final totem1Input = FoxyFormItem(
      label: '图腾 1',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Totem1',
        controller: vm.totem1Controller,
      ),
    );
    final reagent0Input = FoxyFormItem(
      label: '施法材料 0',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent0',
        controller: vm.reagent0Controller,
      ),
    );
    final reagentCount0Input = FoxyFormItem(
      label: '材料 0 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount0',
        controller: vm.reagentCount0Controller,
      ),
    );
    final reagent1Input = FoxyFormItem(
      label: '施法材料 1',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent1',
        controller: vm.reagent1Controller,
      ),
    );
    final reagentCount1Input = FoxyFormItem(
      label: '材料 1 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount1',
        controller: vm.reagentCount1Controller,
      ),
    );
    final reagent2Input = FoxyFormItem(
      label: '施法材料 2',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent2',
        controller: vm.reagent2Controller,
      ),
    );
    final reagentCount2Input = FoxyFormItem(
      label: '材料 2 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount2',
        controller: vm.reagentCount2Controller,
      ),
    );
    final reagent3Input = FoxyFormItem(
      label: '施法材料 3',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent3',
        controller: vm.reagent3Controller,
      ),
    );
    final reagentCount3Input = FoxyFormItem(
      label: '材料 3 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount3',
        controller: vm.reagentCount3Controller,
      ),
    );
    final reagent4Input = FoxyFormItem(
      label: '施法材料 4',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent4',
        controller: vm.reagent4Controller,
      ),
    );
    final reagentCount4Input = FoxyFormItem(
      label: '材料 4 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount4',
        controller: vm.reagentCount4Controller,
      ),
    );
    final reagent5Input = FoxyFormItem(
      label: '施法材料 5',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent5',
        controller: vm.reagent5Controller,
      ),
    );
    final reagentCount5Input = FoxyFormItem(
      label: '材料 5 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount5',
        controller: vm.reagentCount5Controller,
      ),
    );
    final reagent6Input = FoxyFormItem(
      label: '施法材料 6',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent6',
        controller: vm.reagent6Controller,
      ),
    );
    final reagentCount6Input = FoxyFormItem(
      label: '材料 6 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount6',
        controller: vm.reagentCount6Controller,
      ),
    );
    final reagent7Input = FoxyFormItem(
      label: '施法材料 7',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent7',
        controller: vm.reagent7Controller,
      ),
    );
    final reagentCount7Input = FoxyFormItem(
      label: '材料 7 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount7',
        controller: vm.reagentCount7Controller,
      ),
    );

    // === Other advanced props ===
    final casterAuraSpellInput = FoxyFormItem(
      label: '自身光环法术',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        placeholder: 'CasterAuraSpell',
        controller: vm.casterAuraSpellController,
      ),
    );
    final cumulativeAuraInput = FoxyFormItem(
      label: '最大叠加层数',
      child: FoxyNumberInput<int>(
        placeholder: 'CumulativeAura',
        controller: vm.cumulativeAuraController,
      ),
    );
    final minFactionIDInput = FoxyFormItem(
      label: '最低声望阵营',
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.dbcFaction,
        placeholder: 'MinFactionID',
        controller: vm.minFactionIDController,
      ),
    );
    final minReputationInput = FoxyFormItem(
      label: '最低声望等级',
      child: FoxyEnumPicker<int>(
        title: '最低声望等级',
        controller: vm.minReputationController,
        options: SpellEnums.spellReputationRankOptions,
        placeholder: 'MinReputation',
      ),
    );
    final spellPriorityInput = FoxyFormItem(
      label: '法术优先级',
      child: FoxyNumberInput<int>(
        placeholder: 'SpellPriority',
        controller: vm.spellPriorityController,
      ),
    );
    final modalNextSpellInput = FoxyFormItem(
      label: '后续关联法术',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        placeholder: 'ModalNextSpell',
        controller: vm.modalNextSpellController,
      ),
    );
    final requiredAuraVisionInput = FoxyFormItem(
      label: '需求光环视野',
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredAuraVision',
        controller: vm.requiredAuraVisionController,
      ),
    );
    final targetAuraSpellInput = FoxyFormItem(
      label: '目标光环法术',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        placeholder: 'TargetAuraSpell',
        controller: vm.targetAuraSpellController,
      ),
    );
    final stanceBarOrderInput = FoxyFormItem(
      label: '姿态栏顺序',
      child: FoxyNumberInput<int>(
        placeholder: 'StanceBarOrder',
        controller: vm.stanceBarOrderController,
      ),
    );
    final shapeshiftMask0Input = FoxyFormItem(
      label: '变形低32位',
      child: FoxyFlagPicker(
        controller: vm.shapeshiftMask0Controller,
        flags: SpellFlags.shapeshiftFormMaskOptions,
        title: '变形掩码',
        placeholder: 'ShapeshiftMask0',
      ),
    );
    final shapeshiftMask1Input = FoxyFormItem(
      label: '变形高32位',
      child: FoxyFlagPicker(
        controller: vm.shapeshiftMask1Controller,
        flags: SpellFlags.spellClassMaskBits,
        title: '变形掩码高32位',
        placeholder: 'ShapeshiftMask1',
      ),
    );
    final shapeshiftExclude0Input = FoxyFormItem(
      label: '排除低32位',
      child: FoxyFlagPicker(
        controller: vm.shapeshiftExclude0Controller,
        flags: SpellFlags.shapeshiftFormMaskOptions,
        title: '变形排除',
        placeholder: 'ShapeshiftExclude0',
      ),
    );
    final shapeshiftExclude1Input = FoxyFormItem(
      label: '排除高32位',
      child: FoxyFlagPicker(
        controller: vm.shapeshiftExclude1Controller,
        flags: SpellFlags.spellClassMaskBits,
        title: '变形排除高32位',
        placeholder: 'ShapeshiftExclude1',
      ),
    );
    final excludeCasterAuraStateInput = FoxyFormItem(
      label: '排除自身状态',
      child: FoxyEnumPicker<int>(
        title: '排除自身状态',
        controller: vm.excludeCasterAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'ExcludeCasterAuraState',
      ),
    );
    final excludeTargetAuraStateInput = FoxyFormItem(
      label: '排除目标状态',
      child: FoxyEnumPicker<int>(
        title: '排除目标状态',
        controller: vm.excludeTargetAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'ExcludeTargetAuraState',
      ),
    );
    final excludeCasterAuraSpellInput = FoxyFormItem(
      label: '排除自身法术',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        controller: vm.excludeCasterAuraSpellController,
        placeholder: 'ExcludeCasterAuraSpell',
      ),
    );
    final excludeTargetAuraSpellInput = FoxyFormItem(
      label: '排除目标法术',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        controller: vm.excludeTargetAuraSpellController,
        placeholder: 'ExcludeTargetAuraSpell',
      ),
    );

    final totemRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: requiredTotemCategoryID0Input),
          Expanded(child: totem0Input),
          Expanded(child: requiredTotemCategoryID1Input),
          Expanded(child: totem1Input),
        ],
      ),
    ];

    final reagentRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: reagent0Input),
          Expanded(child: reagentCount0Input),
          Expanded(child: reagent1Input),
          Expanded(child: reagentCount1Input),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: reagent2Input),
          Expanded(child: reagentCount2Input),
          Expanded(child: reagent3Input),
          Expanded(child: reagentCount3Input),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: reagent4Input),
          Expanded(child: reagentCount4Input),
          Expanded(child: reagent5Input),
          Expanded(child: reagentCount5Input),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: reagent6Input),
          Expanded(child: reagentCount6Input),
          Expanded(child: reagent7Input),
          Expanded(child: reagentCount7Input),
        ],
      ),
    ];

    final otherRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: casterAuraSpellInput),
          Expanded(child: targetAuraSpellInput),
          Expanded(child: cumulativeAuraInput),
          Expanded(child: requiredAuraVisionInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: excludeCasterAuraStateInput),
          Expanded(child: excludeTargetAuraStateInput),
          Expanded(child: excludeCasterAuraSpellInput),
          Expanded(child: excludeTargetAuraSpellInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: shapeshiftMask0Input),
          Expanded(child: shapeshiftMask1Input),
          Expanded(child: shapeshiftExclude0Input),
          Expanded(child: shapeshiftExclude1Input),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: minFactionIDInput),
          Expanded(child: minReputationInput),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: spellPriorityInput),
          Expanded(child: modalNextSpellInput),
          Expanded(child: stanceBarOrderInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormSection(
          title: '图腾与材料',
          children: [...totemRows, ...reagentRows],
        ),
        FoxyFormSection(title: '其他高级属性', children: otherRows),
      ],
    );
  }
}
