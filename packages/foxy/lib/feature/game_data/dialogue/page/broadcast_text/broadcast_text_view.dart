import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/broadcast_text_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class BroadcastTextView extends StatelessWidget {
  final BroadcastTextDetailViewModel viewModel;

  const BroadcastTextView({super.key, required this.viewModel});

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
          children: [
            _buildBasicSection(context),
            _buildTextSection(context),
            _buildEmoteSection(context),
          ],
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
              label: context.t.modules.broadcastText.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.broadcastText.fields.languageId,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.broadcastText.fields.languageId,
                controller: viewModel.languageIdController,
                options: GossipMenuOptionConstants.npcTextLanguages,
                placeholder: 'LanguageID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.broadcastText.fields.soundEntriesId,
              child: FoxyNumberInput<int>(
                controller: viewModel.soundEntriesIdController,
                placeholder: 'SoundEntriesId',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.broadcastText.fields.flags,
              child: FoxyNumberInput<int>(
                controller: viewModel.flagsController,
                placeholder: 'Flags',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.broadcastText.fields.emotesId,
              child: FoxyNumberInput<int>(
                controller: viewModel.emotesIdController,
                placeholder: 'EmotesID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.broadcastText.fields.verifiedBuild,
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

  Widget _buildEmoteSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.broadcastText.titles.emoticonConfiguration,
      children: [
        FoxyFormRow.detail(
          children: [
            _emoteField(
              context.t.modules.broadcastText.fields.emote1,
              'EmoteID1',
              viewModel.emoteId1Controller,
            ),
            _delayField(
              context.t.modules.broadcastText.fields.delay1,
              'EmoteDelay1',
              viewModel.emoteDelay1Controller,
            ),
            _emoteField(
              context.t.modules.broadcastText.fields.emote2,
              'EmoteID2',
              viewModel.emoteId2Controller,
            ),
            _delayField(
              context.t.modules.broadcastText.fields.delay2,
              'EmoteDelay2',
              viewModel.emoteDelay2Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _emoteField(
              context.t.modules.broadcastText.fields.emote3,
              'EmoteID3',
              viewModel.emoteId3Controller,
            ),
            _delayField(
              context.t.modules.broadcastText.fields.delay3,
              'EmoteDelay3',
              viewModel.emoteDelay3Controller,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.broadcastText.titles.text,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.broadcastText.fields.maleText,
              fieldKey: 'MaleText',
              child: SignalBuilder(
                builder: (_) => FoxyLocalePicker(
                  entry: viewModel.persistedKey.value,
                  controller: viewModel.maleTextController,
                  delegate: DialogueLocalePickerDelegates.broadcastTextMaleText,
                  placeholder: 'MaleText',
                  title: context.t.modules.broadcastText.fields.maleText,
                ),
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.broadcastText.fields.femaleText,
              fieldKey: 'FemaleText',
              child: SignalBuilder(
                builder: (_) => FoxyLocalePicker(
                  entry: viewModel.persistedKey.value,
                  controller: viewModel.femaleTextController,
                  delegate:
                      DialogueLocalePickerDelegates.broadcastTextFemaleText,
                  placeholder: 'FemaleText',
                  title: context.t.modules.broadcastText.fields.femaleText,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _delayField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return FoxyFormItem(
      label: label,
      child: FoxyNumberInput<int>(
        controller: controller,
        placeholder: placeholder,
      ),
    );
  }

  Widget _emoteField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return FoxyFormItem(
      label: label,
      child: FoxyEntityPicker(
        delegate: DialogueEntityPickerDelegates.dbcEmote,
        controller: controller,
        placeholder: placeholder,
      ),
    );
  }
}
