import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/picker/npc_vendor_picker_sources.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_signed_entity_picker.dart';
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
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context
                  .t
                  .modules
                  .creatureTemplate
                  .fields
                  .referencedCreatureEntry,
              child: useCreaturePicker
                  ? FoxyEntityPicker(
                      delegate: CreatureEntityPickerDelegates.creatureTemplate,
                      controller: entryController,
                      placeholder: 'entry',
                    )
                  : FoxyNumberInput<int>(
                      controller: entryController,
                      placeholder: 'entry',
                    ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.slot,
              child: FoxyNumberInput<int>(
                controller: slotController,
                placeholder: 'slot',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.vendorItemOrList,
              child: FoxySignedEntityPicker(
                positiveSource: NpcVendorPickerSources.item,
                negativeSource: NpcVendorPickerSources.vendorList,
                controller: itemController,
                placeholder: 'item',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.maxStock,
              child: FoxyNumberInput<int>(
                controller: maxcountController,
                placeholder: 'maxcount',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.incrtime,
              child: FoxyNumberInput<int>(
                controller: incrtimeController,
                placeholder: 'incrtime',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.extendedCost,
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemExtendedCost,
                controller: extendedCostController,
                placeholder: 'ExtendedCost',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.verifiedBuild,
              child: FoxyNumberInput<int>(
                controller: verifiedBuildController,
                placeholder: 'VerifiedBuild',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
