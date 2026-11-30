import 'package:flutter/material.dart';
import 'package:foxy/entity/creature_text_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/creature_text_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/delegate/foxy_locale_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy/widget/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:signals/signals_flutter.dart';

class CreatureTextView extends StatefulWidget {
  final CreatureTextDetailViewModel viewModel;

  const CreatureTextView({super.key, required this.viewModel});

  @override
  State<CreatureTextView> createState() => _CreatureTextViewState();
}

class _CreatureTextViewState extends State<CreatureTextView> {
  CreatureTextDetailViewModel get viewModel => widget.viewModel;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: _persist,
      child: SignalBuilder(
        builder: (_) {
          final key = viewModel.persistedKey.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [_buildBasicSection(), _buildTextSection(key)],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBasicSection() {
    return FoxyFormSection(
      title: '基本信息',
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '生物',
                child: FoxyEntityPicker(
                  delegate: FoxyEntityPickerDelegates.creatureTemplate,
                  controller: viewModel.creatureIdController,
                  placeholder: 'CreatureID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '组 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.groupIdController,
                  placeholder: 'GroupID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: 'ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.idController,
                  placeholder: 'ID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '聊天类型',
                child: FoxyEnumPicker<int>(
                  title: '聊天类型',
                  controller: viewModel.typeController,
                  options: CreatureTextConstants.chatTypes,
                  placeholder: 'Type',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '语言',
                child: FoxyEnumPicker<int>(
                  title: '语言',
                  controller: viewModel.languageController,
                  options: GossipMenuOptionConstants.npcTextLanguages,
                  placeholder: 'Language',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '几率',
                child: FoxyNumberInput<double>(
                  controller: viewModel.probabilityController,
                  placeholder: 'Probability',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '范围',
                child: FoxyEnumPicker<int>(
                  title: '范围',
                  controller: viewModel.textRangeController,
                  options: CreatureTextConstants.textRanges,
                  placeholder: 'TextRange',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '持续时间',
                child: FoxyNumberInput<int>(
                  controller: viewModel.durationController,
                  placeholder: 'Duration',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextSection(CreatureTextKey? key) {
    return FoxyFormSection(
      title: '文本与表现',
      children: [
        FoxyFormItem(
          label: '台词文本',
          child: FoxyLocalePicker(
            entry: key?.creatureId,
            ownerKey: key,
            controller: viewModel.textController,
            delegate: FoxyLocalePickerDelegates.creatureTextText,
            placeholder: 'Text',
            title: '台词文本',
          ),
        ),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '广播文本',
                child: FoxyEntityPicker(
                  delegate: FoxyEntityPickerDelegates.broadcastText,
                  controller: viewModel.broadcastTextIdController,
                  placeholder: 'BroadcastTextId',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '表情',
                child: FoxyEntityPicker(
                  delegate: FoxyEntityPickerDelegates.dbcEmote,
                  controller: viewModel.emoteController,
                  placeholder: 'Emote',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '音效',
                child: FoxyNumberInput<int>(
                  controller: viewModel.soundController,
                  placeholder: 'Sound',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '备注',
                child: FoxyStringInput(
                  controller: viewModel.commentController,
                  placeholder: 'comment',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _persist() async {
    try {
      await viewModel.persist();
      if (!mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
