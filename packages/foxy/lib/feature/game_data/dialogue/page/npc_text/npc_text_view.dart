import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/npc_text_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class NpcTextView extends StatelessWidget {
  final NpcTextDetailViewModel viewModel;

  const NpcTextView({super.key, required this.viewModel});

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
            _buildMetaSection(context),
            _buildEntrySection(
              context,
              index: 0,
              text0Controller: viewModel.text00Controller,
              text1Controller: viewModel.text01Controller,
              text0Delegate: DialogueLocalePickerDelegates.npcTextText00,
              text1Delegate: DialogueLocalePickerDelegates.npcTextText01,
              broadcastController: viewModel.broadcastTextId0Controller,
              languageController: viewModel.lang0Controller,
              probabilityController: viewModel.probability0Controller,
              delay0Controller: viewModel.em00Controller,
              emote0Controller: viewModel.em01Controller,
              delay1Controller: viewModel.em02Controller,
              emote1Controller: viewModel.em03Controller,
              delay2Controller: viewModel.em04Controller,
              emote2Controller: viewModel.em05Controller,
            ),
            _buildEntrySection(
              context,
              index: 1,
              text0Controller: viewModel.text10Controller,
              text1Controller: viewModel.text11Controller,
              text0Delegate: DialogueLocalePickerDelegates.npcTextText10,
              text1Delegate: DialogueLocalePickerDelegates.npcTextText11,
              broadcastController: viewModel.broadcastTextId1Controller,
              languageController: viewModel.lang1Controller,
              probabilityController: viewModel.probability1Controller,
              delay0Controller: viewModel.em10Controller,
              emote0Controller: viewModel.em11Controller,
              delay1Controller: viewModel.em12Controller,
              emote1Controller: viewModel.em13Controller,
              delay2Controller: viewModel.em14Controller,
              emote2Controller: viewModel.em15Controller,
            ),
            _buildEntrySection(
              context,
              index: 2,
              text0Controller: viewModel.text20Controller,
              text1Controller: viewModel.text21Controller,
              text0Delegate: DialogueLocalePickerDelegates.npcTextText20,
              text1Delegate: DialogueLocalePickerDelegates.npcTextText21,
              broadcastController: viewModel.broadcastTextId2Controller,
              languageController: viewModel.lang2Controller,
              probabilityController: viewModel.probability2Controller,
              delay0Controller: viewModel.em20Controller,
              emote0Controller: viewModel.em21Controller,
              delay1Controller: viewModel.em22Controller,
              emote1Controller: viewModel.em23Controller,
              delay2Controller: viewModel.em24Controller,
              emote2Controller: viewModel.em25Controller,
            ),
            _buildEntrySection(
              context,
              index: 3,
              text0Controller: viewModel.text30Controller,
              text1Controller: viewModel.text31Controller,
              text0Delegate: DialogueLocalePickerDelegates.npcTextText30,
              text1Delegate: DialogueLocalePickerDelegates.npcTextText31,
              broadcastController: viewModel.broadcastTextId3Controller,
              languageController: viewModel.lang3Controller,
              probabilityController: viewModel.probability3Controller,
              delay0Controller: viewModel.em30Controller,
              emote0Controller: viewModel.em31Controller,
              delay1Controller: viewModel.em32Controller,
              emote1Controller: viewModel.em33Controller,
              delay2Controller: viewModel.em34Controller,
              emote2Controller: viewModel.em35Controller,
            ),
            _buildEntrySection(
              context,
              index: 4,
              text0Controller: viewModel.text40Controller,
              text1Controller: viewModel.text41Controller,
              text0Delegate: DialogueLocalePickerDelegates.npcTextText40,
              text1Delegate: DialogueLocalePickerDelegates.npcTextText41,
              broadcastController: viewModel.broadcastTextId4Controller,
              languageController: viewModel.lang4Controller,
              probabilityController: viewModel.probability4Controller,
              delay0Controller: viewModel.em40Controller,
              emote0Controller: viewModel.em41Controller,
              delay1Controller: viewModel.em42Controller,
              emote1Controller: viewModel.em43Controller,
              delay2Controller: viewModel.em44Controller,
              emote2Controller: viewModel.em45Controller,
            ),
            _buildEntrySection(
              context,
              index: 5,
              text0Controller: viewModel.text50Controller,
              text1Controller: viewModel.text51Controller,
              text0Delegate: DialogueLocalePickerDelegates.npcTextText50,
              text1Delegate: DialogueLocalePickerDelegates.npcTextText51,
              broadcastController: viewModel.broadcastTextId5Controller,
              languageController: viewModel.lang5Controller,
              probabilityController: viewModel.probability5Controller,
              delay0Controller: viewModel.em50Controller,
              emote0Controller: viewModel.em51Controller,
              delay1Controller: viewModel.em52Controller,
              emote1Controller: viewModel.em53Controller,
              delay2Controller: viewModel.em54Controller,
              emote2Controller: viewModel.em55Controller,
            ),
            _buildEntrySection(
              context,
              index: 6,
              text0Controller: viewModel.text60Controller,
              text1Controller: viewModel.text61Controller,
              text0Delegate: DialogueLocalePickerDelegates.npcTextText60,
              text1Delegate: DialogueLocalePickerDelegates.npcTextText61,
              broadcastController: viewModel.broadcastTextId6Controller,
              languageController: viewModel.lang6Controller,
              probabilityController: viewModel.probability6Controller,
              delay0Controller: viewModel.em60Controller,
              emote0Controller: viewModel.em61Controller,
              delay1Controller: viewModel.em62Controller,
              emote1Controller: viewModel.em63Controller,
              delay2Controller: viewModel.em64Controller,
              emote2Controller: viewModel.em65Controller,
            ),
            _buildEntrySection(
              context,
              index: 7,
              text0Controller: viewModel.text70Controller,
              text1Controller: viewModel.text71Controller,
              text0Delegate: DialogueLocalePickerDelegates.npcTextText70,
              text1Delegate: DialogueLocalePickerDelegates.npcTextText71,
              broadcastController: viewModel.broadcastTextId7Controller,
              languageController: viewModel.lang7Controller,
              probabilityController: viewModel.probability7Controller,
              delay0Controller: viewModel.em70Controller,
              emote0Controller: viewModel.em71Controller,
              delay1Controller: viewModel.em72Controller,
              emote1Controller: viewModel.em73Controller,
              delay2Controller: viewModel.em74Controller,
              emote2Controller: viewModel.em75Controller,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEntrySection(
    BuildContext context, {
    required int index,
    required StringFieldController text0Controller,
    required StringFieldController text1Controller,
    required DatabaseLocaleEditorDelegate text0Delegate,
    required DatabaseLocaleEditorDelegate text1Delegate,
    required IntFieldController broadcastController,
    required EnumFieldController<int> languageController,
    required DoubleFieldController probabilityController,
    required IntFieldController delay0Controller,
    required IntFieldController emote0Controller,
    required IntFieldController delay1Controller,
    required IntFieldController emote1Controller,
    required IntFieldController delay2Controller,
    required IntFieldController emote2Controller,
  }) {
    return FoxyFormSection(
      title: context.t.modules.npcText.titles.group('$index'),
      children: [
        FoxyFormRow.detail(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FoxyFormItem(
              label: context.t.modules.npcText.fields.language,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.npcText.titles.textLanguage('$index'),
                controller: languageController,
                options: GossipMenuOptionConstants.npcTextLanguages,
                placeholder: 'lang$index',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.npcText.fields.probability,
              child: FoxyNumberInput<double>(
                controller: probabilityController,
                placeholder: 'Probability$index',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.npcText.fields.broadcast,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.broadcastText,
                controller: broadcastController,
                placeholder: 'BroadcastTextID$index',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FoxyFormItem(
              label: context.t.modules.npcText.fields.text0,
              fieldKey: 'text${index}_0',
              child: SignalBuilder(
                builder: (_) => FoxyLocalePicker(
                  entry: viewModel.persistedKey.value,
                  controller: text0Controller,
                  delegate: text0Delegate,
                  placeholder: 'text${index}_0',
                  title: context.t.modules.npcText.titles.firstVariantText(
                    '$index',
                  ),
                ),
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.npcText.fields.text1,
              fieldKey: 'text${index}_1',
              child: SignalBuilder(
                builder: (_) => FoxyLocalePicker(
                  entry: viewModel.persistedKey.value,
                  controller: text1Controller,
                  delegate: text1Delegate,
                  placeholder: 'text${index}_1',
                  title: context.t.modules.npcText.titles.secondVariantText(
                    '$index',
                  ),
                ),
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _delayField(
              context.t.modules.npcText.fields.delay1,
              'em${index}_0',
              delay0Controller,
            ),
            _emoteField(
              context.t.modules.npcText.fields.emote1,
              'em${index}_1',
              emote0Controller,
            ),
            _delayField(
              context.t.modules.npcText.fields.delay2,
              'em${index}_2',
              delay1Controller,
            ),
            _emoteField(
              context.t.modules.npcText.fields.emote2,
              'em${index}_3',
              emote1Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _delayField(
              context.t.modules.npcText.fields.delay3,
              'em${index}_4',
              delay2Controller,
            ),
            _emoteField(
              context.t.modules.npcText.fields.emote3,
              'em${index}_5',
              emote2Controller,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMetaSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.npcText.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.npcText.fields.verifiedBuild,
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
