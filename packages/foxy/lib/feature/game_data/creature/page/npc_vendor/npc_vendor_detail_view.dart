import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/picker/npc_vendor_picker_sources.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_signed_entity_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Main form view for standalone `npc_vendor` detail page.
class NpcVendorDetailView extends StatelessWidget {
  final NpcVendorDetailViewModel viewModel;

  const NpcVendorDetailView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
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
          children: [_buildBasicSection(context)],
        ),
      ),
    );
  }

  Widget _buildBasicSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.npcVendor.fields.entry,
              // A creature is a shortcut. Standalone vendor list IDs are valid.
              // ignore: foxy_lint/picker_field_requires_meaning
              child: FoxyEntityPicker(
                delegate: CreatureEntityPickerDelegates.creatureTemplate,
                controller: viewModel.entryController,
                placeholder: 'entry',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.npcVendor.fields.slot,
              child: FoxyNumberInput<int>(
                controller: viewModel.slotController,
                placeholder: 'slot',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.npcVendor.fields.item,
              child: FoxySignedEntityPicker(
                positiveSource: NpcVendorPickerSources.item,
                negativeSource: NpcVendorPickerSources.vendorList,
                controller: viewModel.itemController,
                placeholder: 'item',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.npcVendor.fields.maxcount,
              child: FoxyNumberInput<int>(
                controller: viewModel.maxcountController,
                placeholder: 'maxcount',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.npcVendor.fields.incrtime,
              child: FoxyNumberInput<int>(
                controller: viewModel.incrtimeController,
                placeholder: 'incrtime',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.npcVendor.fields.extendedCost,
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemExtendedCost,
                controller: viewModel.extendedCostController,
                placeholder: 'ExtendedCost',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.npcVendor.fields.verifiedBuild,
              child: FoxyNumberInput<int>(
                controller: viewModel.verifiedBuildController,
                placeholder: 'VerifiedBuild',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
