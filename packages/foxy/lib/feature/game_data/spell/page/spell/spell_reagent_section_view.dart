import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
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
      label: context.t.modules.spell.fields.requiredTotemCategoryID0,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.totemCategory,
        placeholder: 'RequiredTotemCategoryID0',
        controller: vm.requiredTotemCategoryID0Controller,
      ),
    );
    final totem0Input = FoxyFormItem(
      label: context.t.modules.spell.fields.totem0,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Totem0',
        controller: vm.totem0Controller,
      ),
    );
    final requiredTotemCategoryID1Input = FoxyFormItem(
      label: context.t.modules.spell.fields.requiredTotemCategoryID1,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.totemCategory,
        placeholder: 'RequiredTotemCategoryID1',
        controller: vm.requiredTotemCategoryID1Controller,
      ),
    );
    final totem1Input = FoxyFormItem(
      label: context.t.modules.spell.fields.totem1,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Totem1',
        controller: vm.totem1Controller,
      ),
    );
    final reagent0Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagent0,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent0',
        controller: vm.reagent0Controller,
      ),
    );
    final reagentCount0Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagentCount0,
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount0',
        controller: vm.reagentCount0Controller,
      ),
    );
    final reagent1Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagent1,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent1',
        controller: vm.reagent1Controller,
      ),
    );
    final reagentCount1Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagentCount1,
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount1',
        controller: vm.reagentCount1Controller,
      ),
    );
    final reagent2Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagent2,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent2',
        controller: vm.reagent2Controller,
      ),
    );
    final reagentCount2Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagentCount2,
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount2',
        controller: vm.reagentCount2Controller,
      ),
    );
    final reagent3Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagent3,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent3',
        controller: vm.reagent3Controller,
      ),
    );
    final reagentCount3Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagentCount3,
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount3',
        controller: vm.reagentCount3Controller,
      ),
    );
    final reagent4Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagent4,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent4',
        controller: vm.reagent4Controller,
      ),
    );
    final reagentCount4Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagentCount4,
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount4',
        controller: vm.reagentCount4Controller,
      ),
    );
    final reagent5Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagent5,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent5',
        controller: vm.reagent5Controller,
      ),
    );
    final reagentCount5Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagentCount5,
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount5',
        controller: vm.reagentCount5Controller,
      ),
    );
    final reagent6Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagent6,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent6',
        controller: vm.reagent6Controller,
      ),
    );
    final reagentCount6Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagentCount6,
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount6',
        controller: vm.reagentCount6Controller,
      ),
    );
    final reagent7Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagent7,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Reagent7',
        controller: vm.reagent7Controller,
      ),
    );
    final reagentCount7Input = FoxyFormItem(
      label: context.t.modules.spell.fields.reagentCount7,
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount7',
        controller: vm.reagentCount7Controller,
      ),
    );

    // === Other advanced props ===
    final casterAuraSpellInput = FoxyFormItem(
      label: context.t.modules.spell.fields.casterAuraSpell,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        placeholder: 'CasterAuraSpell',
        controller: vm.casterAuraSpellController,
      ),
    );
    final cumulativeAuraInput = FoxyFormItem(
      label: context.t.modules.spell.fields.cumulativeAura,
      child: FoxyNumberInput<int>(
        placeholder: 'CumulativeAura',
        controller: vm.cumulativeAuraController,
      ),
    );
    final minFactionIDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.minFactionID,
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.dbcFaction,
        placeholder: 'MinFactionID',
        controller: vm.minFactionIDController,
      ),
    );
    final minReputationInput = FoxyFormItem(
      label: context.t.modules.spell.fields.minReputation,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.minReputation,
        controller: vm.minReputationController,
        options: SpellEnums.spellReputationRankOptions,
        placeholder: 'MinReputation',
      ),
    );
    final spellPriorityInput = FoxyFormItem(
      label: context.t.modules.spell.fields.spellPriority,
      child: FoxyNumberInput<int>(
        placeholder: 'SpellPriority',
        controller: vm.spellPriorityController,
      ),
    );
    final modalNextSpellInput = FoxyFormItem(
      label: context.t.modules.spell.fields.modalNextSpell,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        placeholder: 'ModalNextSpell',
        controller: vm.modalNextSpellController,
      ),
    );
    final requiredAuraVisionInput = FoxyFormItem(
      label: context.t.modules.spell.fields.requiredAuraVision,
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredAuraVision',
        controller: vm.requiredAuraVisionController,
      ),
    );
    final targetAuraSpellInput = FoxyFormItem(
      label: context.t.modules.spell.fields.targetAuraSpell,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        placeholder: 'TargetAuraSpell',
        controller: vm.targetAuraSpellController,
      ),
    );
    final stanceBarOrderInput = FoxyFormItem(
      label: context.t.modules.spell.fields.stanceBarOrder,
      child: FoxyNumberInput<int>(
        placeholder: 'StanceBarOrder',
        controller: vm.stanceBarOrderController,
      ),
    );
    final shapeshiftMask0Input = FoxyFormItem(
      label: context.t.modules.spell.fields.shapeshiftMask0,
      child: FoxyFlagPicker(
        controller: vm.shapeshiftMask0Controller,
        flags: SpellFlags.shapeshiftFormMaskOptions,
        title: context.t.modules.spell.titles.transformMask,
        placeholder: 'ShapeshiftMask0',
      ),
    );
    final shapeshiftMask1Input = FoxyFormItem(
      label: context.t.modules.spell.fields.shapeshiftMask1,
      child: FoxyFlagPicker(
        controller: vm.shapeshiftMask1Controller,
        flags: SpellFlags.spellClassMaskBits,
        title: context.t.modules.spell.titles.deformationMask32BitHigh,
        placeholder: 'ShapeshiftMask1',
      ),
    );
    final shapeshiftExclude0Input = FoxyFormItem(
      label: context.t.modules.spell.fields.shapeshiftExclude0,
      child: FoxyFlagPicker(
        controller: vm.shapeshiftExclude0Controller,
        flags: SpellFlags.shapeshiftFormMaskOptions,
        title: context.t.modules.spell.titles.deformExclusion,
        placeholder: 'ShapeshiftExclude0',
      ),
    );
    final shapeshiftExclude1Input = FoxyFormItem(
      label: context.t.modules.spell.fields.shapeshiftExclude1,
      child: FoxyFlagPicker(
        controller: vm.shapeshiftExclude1Controller,
        flags: SpellFlags.spellClassMaskBits,
        title: context.t.modules.spell.titles.deformationExcludes32Bits,
        placeholder: 'ShapeshiftExclude1',
      ),
    );
    final excludeCasterAuraStateInput = FoxyFormItem(
      label: context.t.modules.spell.fields.excludeCasterAuraState,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.excludeCasterAuraState,
        controller: vm.excludeCasterAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'ExcludeCasterAuraState',
      ),
    );
    final excludeTargetAuraStateInput = FoxyFormItem(
      label: context.t.modules.spell.fields.excludeTargetAuraState,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.excludeTargetAuraState,
        controller: vm.excludeTargetAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'ExcludeTargetAuraState',
      ),
    );
    final excludeCasterAuraSpellInput = FoxyFormItem(
      label: context.t.modules.spell.fields.excludeCasterAuraSpell,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        controller: vm.excludeCasterAuraSpellController,
        placeholder: 'ExcludeCasterAuraSpell',
      ),
    );
    final excludeTargetAuraSpellInput = FoxyFormItem(
      label: context.t.modules.spell.fields.excludeTargetAuraSpell,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        controller: vm.excludeTargetAuraSpellController,
        placeholder: 'ExcludeTargetAuraSpell',
      ),
    );

    final totemRows = [
      FoxyFormRow.detail(
        children: [
          requiredTotemCategoryID0Input,
          totem0Input,
          requiredTotemCategoryID1Input,
          totem1Input,
        ],
      ),
    ];

    final reagentRows = [
      FoxyFormRow.detail(
        children: [
          reagent0Input,
          reagentCount0Input,
          reagent1Input,
          reagentCount1Input,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          reagent2Input,
          reagentCount2Input,
          reagent3Input,
          reagentCount3Input,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          reagent4Input,
          reagentCount4Input,
          reagent5Input,
          reagentCount5Input,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          reagent6Input,
          reagentCount6Input,
          reagent7Input,
          reagentCount7Input,
        ],
      ),
    ];

    final otherRows = [
      FoxyFormRow.detail(
        children: [
          casterAuraSpellInput,
          targetAuraSpellInput,
          cumulativeAuraInput,
          requiredAuraVisionInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          excludeCasterAuraStateInput,
          excludeTargetAuraStateInput,
          excludeCasterAuraSpellInput,
          excludeTargetAuraSpellInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          shapeshiftMask0Input,
          shapeshiftMask1Input,
          shapeshiftExclude0Input,
          shapeshiftExclude1Input,
        ],
      ),
      FoxyFormRow.detail(children: [minFactionIDInput, minReputationInput]),
      FoxyFormRow.detail(
        children: [
          spellPriorityInput,
          modalNextSpellInput,
          stanceBarOrderInput,
        ],
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormSection(
          title: context.t.modules.spell.titles.totemsAndMaterials,
          children: [...totemRows, ...reagentRows],
        ),
        FoxyFormSection(
          title: context.t.modules.spell.titles.otherAdvancedProperties,
          children: otherRows,
        ),
      ],
    );
  }
}
