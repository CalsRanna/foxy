import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_template_combat_section_view.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/message.dart';
import 'package:foxy_ui/foxy_ui.dart';

class ItemTemplateView extends StatelessWidget {
  final ItemTemplateDetailViewModel viewModel;

  const ItemTemplateView({super.key, required this.viewModel});

  // Get subclass options based on selected class
  Map<int, FoxyMessage> get _currentSubclassOptions =>
      ItemConstants.itemSubclassOptions(
        viewModel.classNameController.collect(),
      );

  @override
  Widget build(BuildContext context) {
    final fields = context.t.modules.itemTemplate.fields;

    /// ==================== Card 1: Basic info ====================
    final entryInput = FoxyFormItem(
      label: fields.entry,
      child: FoxyNumberInput<int>(
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
    );
    final nameInput = FoxyFormItem(
      label: fields.name,
      child: FoxyLocalePicker(
        entry: viewModel.persistedKey.value,
        controller: viewModel.nameController,
        delegate: ItemLocalePickerDelegates.itemName,
        placeholder: 'name',
        title: fields.name,
      ),
    );
    final descriptionInput = FoxyFormItem(
      label: fields.description,
      child: FoxyLocalePicker(
        entry: viewModel.persistedKey.value,
        controller: viewModel.descriptionController,
        delegate: ItemLocalePickerDelegates.itemDescription,
        placeholder: 'description',
        title: fields.description,
      ),
    );
    final qualityInput = FoxyFormItem(
      label: fields.quality,
      child: FoxyEnumPicker<int>(
        title: fields.quality,
        controller: viewModel.qualityController,
        options: ItemEnums.itemQualityOptions,
        placeholder: 'Quality',
      ),
    );
    final classInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.className,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.className,
        controller: viewModel.classNameController,
        options: ItemEnums.itemClassOptions,
        placeholder: 'class',
      ),
    );
    final subclassInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.subclass,
      fieldKey: 'subclass',
      child: ListenableBuilder(
        listenable: viewModel.classNameController.controller,
        builder: (context, child) => FoxyEnumPicker<int>(
          title: context.t.modules.itemTemplate.fields.subclass,
          controller: viewModel.subclassController,
          options: _currentSubclassOptions,
          placeholder: 'subclass',
        ),
      ),
    );
    final soundOverrideSubclassInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.soundOverrideSubclass,
      child: FoxyNumberInput<int>(
        placeholder: 'SoundOverrideSubclass',
        controller: viewModel.soundOverrideSubclassController,
      ),
    );
    final materialInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.material,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.material,
        controller: viewModel.materialController,
        options: ItemEnums.itemMaterialOptions,
        placeholder: 'Material',
      ),
    );
    final displayIdInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.displayId,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemDisplayInfo,
        controller: viewModel.displayIdController,
        placeholder: 'displayid',
      ),
    );
    final inventoryTypeInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.inventoryType,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.inventoryType,
        controller: viewModel.inventoryTypeController,
        options: ItemEnums.itemInventoryTypeOptions,
        placeholder: 'InventoryType',
      ),
    );
    final sheathInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.sheath,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.sheath,
        controller: viewModel.sheathController,
        options: ItemEnums.itemSheathOptions,
        placeholder: 'sheath',
      ),
    );
    final bondingInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.bonding,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.bonding,
        controller: viewModel.bondingController,
        options: ItemEnums.itemBondingOptions,
        placeholder: 'bonding',
      ),
    );

    final basicRows = [
      FoxyFormRow.detail(
        children: [entryInput, nameInput, descriptionInput, qualityInput],
      ),
      FoxyFormRow.detail(
        children: [
          classInput,
          subclassInput,
          soundOverrideSubclassInput,
          materialInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          displayIdInput,
          inventoryTypeInput,
          sheathInput,
          bondingInput,
        ],
      ),
    ];

    /// =============== Card 2: Set/price/container/misc ===============
    final itemsetInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.itemset,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemSet,
        placeholder: 'itemset',
        controller: viewModel.itemsetController,
      ),
    );
    final randomPropertyInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.randomProperty,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.randomPropertyGroup,
        controller: viewModel.randomPropertyController,
        placeholder: 'RandomProperty',
      ),
    );
    final randomSuffixInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.randomSuffix,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.randomSuffixGroup,
        controller: viewModel.randomSuffixController,
        placeholder: 'RandomSuffix',
      ),
    );
    final maxDurabilityInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.maxDurability,
      child: FoxyNumberInput<int>(
        placeholder: 'MaxDurability',
        controller: viewModel.maxDurabilityController,
      ),
    );
    final buyPriceInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.buyPrice,
      child: FoxyNumberInput<int>(
        placeholder: 'BuyPrice',
        controller: viewModel.buyPriceController,
      ),
    );
    final sellPriceInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.sellPrice,
      child: FoxyNumberInput<int>(
        placeholder: 'SellPrice',
        controller: viewModel.sellPriceController,
      ),
    );
    final buyCountInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.buyCount,
      child: FoxyNumberInput<int>(
        placeholder: 'BuyCount',
        controller: viewModel.buyCountController,
      ),
    );
    final maxcountInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.maxOwned,
      child: FoxyNumberInput<int>(
        placeholder: 'maxcount',
        controller: viewModel.maxcountController,
      ),
    );
    final stackableInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.stackable,
      child: FoxyNumberInput<int>(
        placeholder: 'stackable',
        controller: viewModel.stackableController,
      ),
    );
    final totemCategoryInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.totemCategory,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.totemCategory,
        placeholder: 'TotemCategory',
        controller: viewModel.totemCategoryController,
      ),
    );
    final foodTypeInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.foodType,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.foodType,
        controller: viewModel.foodTypeController,
        options: ItemEnums.itemFoodTypeOptions,
        placeholder: 'FoodType',
      ),
    );
    final bagFamilyInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.bagFamily,
      child: FoxyFlagPicker(
        controller: viewModel.bagFamilyController,
        flags: ItemFlags.itemBagFamilyOptions,
        title: context.t.modules.itemTemplate.fields.bagFamily,
        placeholder: 'BagFamily',
      ),
    );
    final containerSlotsInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.containerSlots,
      child: FoxyNumberInput<int>(
        placeholder: 'ContainerSlots',
        controller: viewModel.containerSlotsController,
      ),
    );
    final itemLimitCategoryInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.itemLimitCategory,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemLimitCategory,
        placeholder: 'ItemLimitCategory',
        controller: viewModel.itemLimitCategoryController,
      ),
    );
    final startquestInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.startquest,
      child: FoxyEntityPicker(
        delegate: QuestEntityPickerDelegates.questTemplate,
        controller: viewModel.startquestController,
        placeholder: 'startquest',
      ),
    );
    final durationInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.duration,
      child: FoxyNumberInput<int>(
        placeholder: 'duration',
        controller: viewModel.durationController,
      ),
    );
    final disenchantIdInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.disenchantID,
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.disenchantLoot,
        placeholder: 'DisenchantID',
        controller: viewModel.disenchantIdController,
      ),
    );
    final minMoneyLootInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.minMoneyLoot,
      child: FoxyNumberInput<int>(
        placeholder: 'minMoneyLoot',
        controller: viewModel.minMoneyLootController,
      ),
    );
    final maxMoneyLootInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.maxMoneyLoot,
      child: FoxyNumberInput<int>(
        placeholder: 'maxMoneyLoot',
        controller: viewModel.maxMoneyLootController,
      ),
    );

    final setRows = [
      FoxyFormRow.detail(
        children: [itemsetInput, randomPropertyInput, randomSuffixInput],
      ),
    ];

    final pricingRows = [
      FoxyFormRow.detail(
        children: [buyPriceInput, sellPriceInput, buyCountInput],
      ),
      FoxyFormRow.detail(children: [stackableInput, maxcountInput]),
    ];

    final containerMiscRows = [
      FoxyFormRow.detail(children: [containerSlotsInput, bagFamilyInput]),
      FoxyFormRow.detail(
        children: [
          maxDurabilityInput,
          totemCategoryInput,
          foodTypeInput,
          itemLimitCategoryInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [startquestInput, durationInput, disenchantIdInput],
      ),
      FoxyFormRow.detail(children: [minMoneyLootInput, maxMoneyLootInput]),
    ];

    /// ==================== Card 3: Flags ====================
    final flagsInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.flags,
      child: FoxyFlagPicker(
        controller: viewModel.flagsController,
        flags: ItemFlags.itemFlagOptions,
        title: context.t.modules.itemTemplate.fields.flags,
        placeholder: 'Flags',
      ),
    );
    final flagsExtraInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.flagsExtra,
      child: FoxyFlagPicker(
        controller: viewModel.flagsExtraController,
        flags: ItemFlags.itemFlagsExtraOptions,
        title: context.t.modules.itemTemplate.fields.flagsExtra,
        placeholder: 'FlagsExtra',
      ),
    );
    final flagsCustomInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.flagsCustom,
      child: FoxyFlagPicker(
        controller: viewModel.flagsCustomController,
        flags: ItemFlags.itemFlagsCustomOptions,
        title: context.t.modules.itemTemplate.fields.flagsCustom,
        placeholder: 'flagsCustom',
      ),
    );

    final flagsRows = [
      FoxyFormRow.detail(
        children: [flagsInput, flagsExtraInput, flagsCustomInput],
      ),
    ];

    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormSection(
              title: context.t.common.basicInfo,
              children: basicRows,
            ),
            FoxyFormSection(
              title: context
                  .t
                  .modules
                  .itemTemplate
                  .titles
                  .setsAndRandomEnchantments,
              children: setRows,
            ),
            FoxyFormSection(
              title: context.t.modules.itemTemplate.titles.pricesAndQuantities,
              children: pricingRows,
            ),
            FoxyFormSection(
              title: context
                  .t
                  .modules
                  .itemTemplate
                  .titles
                  .containersAndMiscellaneous,
              children: containerMiscRows,
            ),
            FoxyFormSection(
              title: context.t.modules.itemTemplate.titles.flags,
              children: flagsRows,
            ),
            ItemTemplateCombatSectionView(viewModel: viewModel),
            // Save/cancel buttons
          ],
        ),
      ),
    );
  }
}
