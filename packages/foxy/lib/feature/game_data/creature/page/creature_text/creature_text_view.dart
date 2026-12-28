import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_text_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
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
          children: [_buildBasicSection(), _buildTextSection()],
        ),
      ),
    );
  }

  Widget _buildBasicSection() {
    return FoxyFormSection(
      title: '基本信息',
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: '生物模板',
              child: FoxyEntityPicker(
                delegate: CreatureEntityPickerDelegates.creatureTemplate,
                controller: viewModel.creatureIdController,
                placeholder: 'CreatureID',
              ),
            ),
            FoxyFormItem(
              label: '组 ID',
              child: FoxyNumberInput<int>(
                controller: viewModel.groupIdController,
                placeholder: 'GroupID',
              ),
            ),
            FoxyFormItem(
              label: 'ID',
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: '聊天类型',
              child: FoxyEnumPicker<int>(
                title: '聊天类型',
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
              label: '语言',
              child: FoxyEnumPicker<int>(
                title: '语言',
                controller: viewModel.languageController,
                options: GossipMenuOptionConstants.npcTextLanguages,
                placeholder: 'Language',
              ),
            ),
            FoxyFormItem(
              label: '几率(%)',
              child: FoxyNumberInput<double>(
                controller: viewModel.probabilityController,
                placeholder: 'Probability',
              ),
            ),
            FoxyFormItem(
              label: '范围',
              child: FoxyEnumPicker<int>(
                title: '范围',
                controller: viewModel.textRangeController,
                options: CreatureTextConstants.textRanges,
                placeholder: 'TextRange',
              ),
            ),
            FoxyFormItem(
              label: '持续时间(ms)',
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

  Widget _buildTextSection() {
    return FoxyFormSection(
      title: '文本与表现',
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: '台词文本',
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
                    title: '台词文本',
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: '广播文本',
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.broadcastText,
                controller: viewModel.broadcastTextIdController,
                placeholder: 'BroadcastTextId',
              ),
            ),
            FoxyFormItem(
              label: '表情',
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.dbcEmote,
                controller: viewModel.emoteController,
                placeholder: 'Emote',
              ),
            ),
            FoxyFormItem(
              label: '音效',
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
              label: '备注',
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
