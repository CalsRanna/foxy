import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Dialog form fields for the `npc_vendor` sub-tab ([NpcVendorView] inside
/// [CreatureTemplateDetailPage]).
class NpcVendorFormFields extends StatelessWidget {
  final IntFieldController entryController;
  final IntFieldController slotController;
  final IntFieldController itemController;
  final IntFieldController maxcountController;
  final IntFieldController incrtimeController;
  final IntFieldController extendedCostController;
  final IntFieldController verifiedBuildController;
  final bool useCreaturePicker;

  const NpcVendorFormFields({
    super.key,
    required this.entryController,
    required this.slotController,
    required this.itemController,
    required this.maxcountController,
    required this.incrtimeController,
    required this.extendedCostController,
    required this.verifiedBuildController,
    this.useCreaturePicker = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '生物模板 ID',
                child: useCreaturePicker
                    ? FoxyEntityPicker(
                        delegate:
                            CreatureEntityPickerDelegates.creatureTemplate,
                        controller: entryController,
                        placeholder: 'entry',
                      )
                    : FoxyNumberInput<int>(
                        controller: entryController,
                        placeholder: 'entry',
                      ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '商品排序',
                child: FoxyNumberInput<int>(
                  controller: slotController,
                  placeholder: 'slot',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '物品',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.itemTemplate,
                  controller: itemController,
                  placeholder: 'item',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '库存上限',
                child: FoxyNumberInput<int>(
                  controller: maxcountController,
                  placeholder: 'maxcount',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '补货间隔(s)',
                child: FoxyNumberInput<int>(
                  controller: incrtimeController,
                  placeholder: 'incrtime',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '购买条件 ID',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.itemExtendedCost,
                  controller: extendedCostController,
                  placeholder: 'ExtendedCost',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '验证版本',
                child: FoxyNumberInput<int>(
                  controller: verifiedBuildController,
                  placeholder: 'VerifiedBuild',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }
}
