import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_text_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class CreatureTextView extends StatelessWidget {
  final CreatureTextDetailViewModel viewModel;

  const CreatureTextView({super.key, required this.viewModel});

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
          children: [_buildBasicSection(context), _buildTextSection(context)],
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
              label: context.t.modules.creatureText.fields.creatureId,
              child: FoxyEntityPicker(
                delegate: CreatureEntityPickerDelegates.creatureTemplate,
                controller: viewModel.creatureIdController,
                placeholder: 'CreatureID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.groupId,
              child: FoxyNumberInput<int>(
                controller: viewModel.groupIdController,
                placeholder: 'GroupID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.type,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.creatureText.fields.type,
                controller: viewModel.typeController,
                options: CreatureTextConstants.chatTypes,
                placeholder: 'Type',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.language,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.creatureText.fields.language,
                controller: viewModel.languageController,
                options: GossipMenuOptionConstants.npcTextLanguages,
                placeholder: 'Language',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.probability,
              child: FoxyNumberInput<double>(
                controller: viewModel.probabilityController,
                placeholder: 'Probability',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.textRange,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.creatureText.fields.textRange,
                controller: viewModel.textRangeController,
                options: CreatureTextConstants.textRanges,
                placeholder: 'TextRange',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.duration,
              child: FoxyNumberInput<int>(
                controller: viewModel.durationController,
                placeholder: 'Duration',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.creatureText.titles.textAndPresentation,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.text,
              fieldKey: 'Text',
              child: SignalBuilder(
                builder: (_) {
                  final key = viewModel.persistedKey.value;
                  return FoxyLocalePicker(
                    entry: key?.creatureId,
                    ownerKey: key,
                    controller: viewModel.textController,
                    delegate: CreatureLocalePickerDelegates.creatureTextText,
                    placeholder: 'Text',
                    title: context.t.modules.creatureText.fields.text,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.broadcastTextId,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.broadcastText,
                controller: viewModel.broadcastTextIdController,
                placeholder: 'BroadcastTextId',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.emote,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.dbcEmote,
                controller: viewModel.emoteController,
                placeholder: 'Emote',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.sound,
              child: FoxyNumberInput<int>(
                controller: viewModel.soundController,
                placeholder: 'Sound',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.comment,
              child: FoxyStringInput(
                controller: viewModel.commentController,
                placeholder: 'comment',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
