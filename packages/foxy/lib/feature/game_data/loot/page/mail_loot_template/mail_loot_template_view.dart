import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/view_model/mail_loot_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class MailLootTemplateView extends StatelessWidget {
  final MailLootTemplateDetailViewModel viewModel;

  const MailLootTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SignalBuilder(builder: (_) => _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    final entryInput = FoxyFormItem(
      label: context.t.modules.mailLootTemplate.fields.entry,
      child: FoxyEntityPicker(
        delegate: ReferenceEntityPickerDelegates.mailTemplate,
        placeholder: 'Entry',
        controller: viewModel.entryController,
      ),
    );
    final itemInput = FoxyFormItem(
      label: viewModel.hasReference.value
          ? context.t.modules.mailLootTemplate.fields.item
          : context.t.modules.mailLootTemplate.fields.lootItemId,
      child: viewModel.hasReference.value
          ? FoxyNumberInput<int>(
              placeholder: 'Item',
              controller: viewModel.itemController,
            )
          : FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              controller: viewModel.itemController,
              placeholder: 'Item',
            ),
    );
    final referenceInput = FoxyFormItem(
      label: context.t.modules.mailLootTemplate.fields.reference,
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.referenceLoot,
        placeholder: 'Reference',
        controller: viewModel.referenceController,
      ),
    );
    final chanceInput = FoxyFormItem(
      label: context.t.modules.mailLootTemplate.fields.chance,
      child: FoxyNumberInput<double>(
        placeholder: 'Chance',
        controller: viewModel.chanceController,
      ),
    );
    final questRequiredInput = FoxyFormItem(
      label: context.t.modules.mailLootTemplate.fields.questRequired,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.mailLootTemplate.fields.questRequired,
        controller: viewModel.questRequiredController,
        options: CreatureEnums.booleanOptions,
        placeholder: 'QuestRequired',
      ),
    );
    final lootModeInput = FoxyFormItem(
      label: context.t.modules.mailLootTemplate.fields.lootMode,
      child: FoxyFlagPicker(
        placeholder: 'LootMode',
        controller: viewModel.lootModeController,
        flags: CreatureFlags.lootModeFlagOptions,
        title: context.t.modules.mailLootTemplate.fields.lootMode,
      ),
    );
    final groupIdInput = FoxyFormItem(
      label: context.t.modules.mailLootTemplate.fields.groupId,
      child: FoxyNumberInput<int>(
        placeholder: 'GroupId',
        controller: viewModel.groupIdController,
      ),
    );
    final minCountInput = FoxyFormItem(
      label: context.t.modules.mailLootTemplate.fields.minCount,
      child: FoxyNumberInput<int>(
        placeholder: 'MinCount',
        controller: viewModel.minCountController,
      ),
    );
    final maxCountInput = FoxyFormItem(
      label: context.t.modules.mailLootTemplate.fields.maxCount,
      child: FoxyNumberInput<int>(
        placeholder: 'MaxCount',
        controller: viewModel.maxCountController,
      ),
    );
    final commentInput = FoxyFormItem(
      label: context.t.modules.mailLootTemplate.fields.comment,
      child: FoxyStringInput(
        controller: viewModel.commentController,
        placeholder: 'Comment',
      ),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: FoxyTheme.spacingLg,
        children: [
          FoxyFormSection(
            title: context.t.common.basicInfo,
            children: [
              FoxyFormRow.detail(
                children: [entryInput, itemInput, referenceInput, chanceInput],
              ),
              FoxyFormRow.detail(
                children: [questRequiredInput, lootModeInput, groupIdInput],
              ),
              FoxyFormRow.detail(
                children: [minCountInput, maxCountInput, commentInput],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
