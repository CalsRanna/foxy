import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_template_combat_section_view.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

// Module-level constant option tables shared by the enum pickers.
class ItemTemplateView extends StatelessWidget {
  static final Map<int, String> _inventoryTypeOptions = ItemConstants
      .itemInventoryTypes
      .asMap();

  static final Map<int, String> _itemClassOptions = ItemConstants.itemClasses
      .asMap();

  final ItemTemplateDetailViewModel viewModel;

  const ItemTemplateView({super.key, required this.viewModel});

  // Get subclass options based on selected class
  Map<int, String> get _currentSubclassOptions =>
      ItemConstants.itemSubclassOptions(
        viewModel.classNameController.collect(),
      );

  @override
  Widget build(BuildContext context) {
    /// ==================== Card 1: Basic info ====================
    final entryInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
    );
    final nameInput = FoxyFormItem(
      label: '名称',
      child: FoxyLocalePicker(
        entry: viewModel.persistedKey.value,
        controller: viewModel.nameController,
        delegate: ItemLocalePickerDelegates.itemName,
        placeholder: 'name',
        title: '名称',
      ),
    );
    final descriptionInput = FoxyFormItem(
      label: '描述',
      child: FoxyLocalePicker(
        entry: viewModel.persistedKey.value,
        controller: viewModel.descriptionController,
        delegate: ItemLocalePickerDelegates.itemDescription,
        placeholder: 'description',
        title: '描述',
      ),
    );
    final qualityInput = FoxyFormItem(
      label: '品质',
      child: FoxyEnumPicker<int>(
        title: '品质',
        controller: viewModel.qualityController,
        options: ItemEnums.itemQualityOptions,
        placeholder: 'Quality',
      ),
    );
    final classInput = FoxyFormItem(
      label: '类别',
      child: FoxyEnumPicker<int>(
        title: '类别',
        controller: viewModel.classNameController,
        options: _itemClassOptions,
        placeholder: 'class',
      ),
    );
    final subclassInput = FoxyFormItem(
      label: '子类别',
      child: ListenableBuilder(
        listenable: viewModel.classNameController.controller,
        builder: (context, child) => FoxyEnumPicker<int>(
          title: '子类别',
          controller: viewModel.subclassController,
          options: _currentSubclassOptions,
          placeholder: 'subclass',
        ),
      ),
    );
    final soundOverrideSubclassInput = FoxyFormItem(
      label: '声音覆盖',
      child: FoxyNumberInput<int>(
        placeholder: 'SoundOverrideSubclass',
        controller: viewModel.soundOverrideSubclassController,
      ),
    );
    final materialInput = FoxyFormItem(
      label: '材质',
      child: FoxyEnumPicker<int>(
        title: '材质',
        controller: viewModel.materialController,
        options: ItemEnums.itemMaterialOptions,
        placeholder: 'Material',
      ),
    );
    final displayIdInput = FoxyFormItem(
      label: '外观模型',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemDisplayInfo,
        controller: viewModel.displayIdController,
        placeholder: 'displayid',
      ),
    );
    final inventoryTypeInput = FoxyFormItem(
      label: '装备部位',
      child: FoxyEnumPicker<int>(
        title: '装备部位',
        controller: viewModel.inventoryTypeController,
        options: _inventoryTypeOptions,
        placeholder: 'InventoryType',
      ),
    );
    final sheathInput = FoxyFormItem(
      label: '武器收纳方式',
      child: FoxyEnumPicker<int>(
        title: '武器收纳方式',
        controller: viewModel.sheathController,
        options: ItemEnums.itemSheathOptions,
        placeholder: 'sheath',
      ),
    );
    final bondingInput = FoxyFormItem(
      label: '绑定类型',
      child: FoxyEnumPicker<int>(
        title: '绑定类型',
        controller: viewModel.bondingController,
        options: ItemEnums.itemBondingOptions,
        placeholder: 'bonding',
      ),
    );

    final basicRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: entryInput),
          Expanded(child: nameInput),
          Expanded(child: descriptionInput),
          Expanded(child: qualityInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: classInput),
          Expanded(child: subclassInput),
          Expanded(child: soundOverrideSubclassInput),
          Expanded(child: materialInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: displayIdInput),
          Expanded(child: inventoryTypeInput),
          Expanded(child: sheathInput),
          Expanded(child: bondingInput),
        ],
      ),
    ];

    /// =============== Card 2: Set/price/container/misc ===============
    final itemsetInput = FoxyFormItem(
      label: '套装',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemSet,
        placeholder: 'itemset',
        controller: viewModel.itemsetController,
      ),
    );
    final randomPropertyInput = FoxyFormItem(
      label: '随机属性',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.randomPropertyGroup,
        controller: viewModel.randomPropertyController,
        placeholder: 'RandomProperty',
      ),
    );
    final randomSuffixInput = FoxyFormItem(
      label: '随机后缀',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.randomSuffixGroup,
        controller: viewModel.randomSuffixController,
        placeholder: 'RandomSuffix',
      ),
    );
    final maxDurabilityInput = FoxyFormItem(
      label: '最大耐久',
      child: FoxyNumberInput<int>(
        placeholder: 'MaxDurability',
        controller: viewModel.maxDurabilityController,
      ),
    );
    final buyPriceInput = FoxyFormItem(
      label: '购买价格',
      child: FoxyNumberInput<int>(
        placeholder: 'BuyPrice',
        controller: viewModel.buyPriceController,
      ),
    );
    final sellPriceInput = FoxyFormItem(
      label: '出售价格',
      child: FoxyNumberInput<int>(
        placeholder: 'SellPrice',
        controller: viewModel.sellPriceController,
      ),
    );
    final buyCountInput = FoxyFormItem(
      label: '每次购买数量',
      child: FoxyNumberInput<int>(
        placeholder: 'BuyCount',
        controller: viewModel.buyCountController,
      ),
    );
    final maxcountInput = FoxyFormItem(
      label: '持有上限',
      child: FoxyNumberInput<int>(
        placeholder: 'maxcount',
        controller: viewModel.maxcountController,
      ),
    );
    final stackableInput = FoxyFormItem(
      label: '每格堆叠上限',
      child: FoxyNumberInput<int>(
        placeholder: 'stackable',
        controller: viewModel.stackableController,
      ),
    );
    final totemCategoryInput = FoxyFormItem(
      label: '图腾类别',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.totemCategory,
        placeholder: 'TotemCategory',
        controller: viewModel.totemCategoryController,
      ),
    );
    final foodTypeInput = FoxyFormItem(
      label: '食物类型',
      child: FoxyEnumPicker<int>(
        title: '食物类型',
        controller: viewModel.foodTypeController,
        options: ItemEnums.itemFoodTypeOptions,
        placeholder: 'FoodType',
      ),
    );
    final bagFamilyInput = FoxyFormItem(
      label: '背包类别',
      child: FoxyFlagPicker(
        controller: viewModel.bagFamilyController,
        flags: ItemFlags.itemBagFamilyOptions,
        title: '背包类别',
        placeholder: 'BagFamily',
      ),
    );
    final containerSlotsInput = FoxyFormItem(
      label: '容器槽位',
      child: FoxyNumberInput<int>(
        placeholder: 'ContainerSlots',
        controller: viewModel.containerSlotsController,
      ),
    );
    final itemLimitCategoryInput = FoxyFormItem(
      label: '限制类别',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemLimitCategory,
        placeholder: 'ItemLimitCategory',
        controller: viewModel.itemLimitCategoryController,
      ),
    );
    final startquestInput = FoxyFormItem(
      label: '起始任务',
      child: FoxyEntityPicker(
        delegate: QuestEntityPickerDelegates.questTemplate,
        controller: viewModel.startquestController,
        placeholder: 'startquest',
      ),
    );
    final durationInput = FoxyFormItem(
      label: '持续时间(s)',
      child: FoxyNumberInput<int>(
        placeholder: 'duration',
        controller: viewModel.durationController,
      ),
    );
    final disenchantIdInput = FoxyFormItem(
      label: '分解ID',
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.disenchantLoot,
        placeholder: 'DisenchantID',
        controller: viewModel.disenchantIdController,
      ),
    );
    final minMoneyLootInput = FoxyFormItem(
      label: '最小金钱',
      child: FoxyNumberInput<int>(
        placeholder: 'minMoneyLoot',
        controller: viewModel.minMoneyLootController,
      ),
    );
    final maxMoneyLootInput = FoxyFormItem(
      label: '最大金钱',
      child: FoxyNumberInput<int>(
        placeholder: 'maxMoneyLoot',
        controller: viewModel.maxMoneyLootController,
      ),
    );

    final setRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: itemsetInput),
          Expanded(child: randomPropertyInput),
          Expanded(child: randomSuffixInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    final pricingRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: buyPriceInput),
          Expanded(child: sellPriceInput),
          Expanded(child: buyCountInput),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: stackableInput),
          Expanded(child: maxcountInput),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    final containerMiscRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: containerSlotsInput),
          Expanded(child: bagFamilyInput),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: maxDurabilityInput),
          Expanded(child: totemCategoryInput),
          Expanded(child: foodTypeInput),
          Expanded(child: itemLimitCategoryInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: startquestInput),
          Expanded(child: durationInput),
          Expanded(child: disenchantIdInput),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: minMoneyLootInput),
          Expanded(child: maxMoneyLootInput),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// ==================== Card 3: Flags ====================
    final flagsInput = FoxyFormItem(
      label: '物品标志',
      child: FoxyFlagPicker(
        controller: viewModel.flagsController,
        flags: ItemFlags.itemFlagOptions,
        title: '物品标志',
        placeholder: 'Flags',
      ),
    );
    final flagsExtraInput = FoxyFormItem(
      label: '额外标志',
      child: FoxyFlagPicker(
        controller: viewModel.flagsExtraController,
        flags: ItemFlags.itemFlagsExtraOptions,
        title: '额外标志',
        placeholder: 'FlagsExtra',
      ),
    );
    final flagsCustomInput = FoxyFormItem(
      label: '自定义标志',
      child: FoxyFlagPicker(
        controller: viewModel.flagsCustomController,
        flags: ItemFlags.itemFlagsCustomOptions,
        title: '自定义标志',
        placeholder: 'flagsCustom',
      ),
    );

    final flagsRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: flagsInput),
          Expanded(child: flagsExtraInput),
          Expanded(child: flagsCustomInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormSection(title: '基本信息', children: basicRows),
            FoxyFormSection(title: '套装与随机', children: setRows),
            FoxyFormSection(title: '价格与数量', children: pricingRows),
            FoxyFormSection(title: '容器与杂项', children: containerMiscRows),
            FoxyFormSection(title: '标志', children: flagsRows),
            ItemTemplateCombatSectionView(viewModel: viewModel),
            // Save/cancel buttons
          ],
        ),
      ),
    );
  }

  Future<void> _persist(BuildContext context) async {
    try {
      await viewModel.persist();
      if (!context.mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!context.mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
