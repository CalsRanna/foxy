import 'package:flutter/material.dart';
import 'package:foxy/view_model/broadcast_text_detail_view_model.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/delegate/foxy_locale_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy/widget/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:signals/signals_flutter.dart';

class BroadcastTextView extends StatefulWidget {
  final BroadcastTextDetailViewModel viewModel;

  const BroadcastTextView({super.key, required this.viewModel});

  @override
  State<BroadcastTextView> createState() => _BroadcastTextViewState();
}

class _BroadcastTextViewState extends State<BroadcastTextView> {
  BroadcastTextDetailViewModel get viewModel => widget.viewModel;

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
          final entry = viewModel.persistedKey.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                _buildBasicSection(),
                _buildTextSection(entry),
                _buildEmoteSection(),
              ],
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
                label: '编号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.idController,
                  placeholder: 'ID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '语言',
                child: FoxyEnumPicker<int>(
                  title: '语言',
                  controller: viewModel.languageIdController,
                  options: GossipMenuOptionConstants.npcTextLanguages,
                  placeholder: 'LanguageID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '音效编号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.soundEntriesIdController,
                  placeholder: 'SoundEntriesId',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '标志',
                child: FoxyNumberInput<int>(
                  controller: viewModel.flagsController,
                  placeholder: 'Flags',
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
                label: '表情集 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.emotesIdController,
                  placeholder: 'EmotesID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '验证版本',
                child: FoxyNumberInput<int>(
                  controller: viewModel.verifiedBuildController,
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

  Widget _buildEmoteSection() {
    return FoxyFormSection(
      title: '表情配置',
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: _emoteField(
                '表情 1',
                'EmoteID1',
                viewModel.emoteId1Controller,
              ),
            ),
            Expanded(
              child: _delayField(
                '延迟 1',
                'EmoteDelay1',
                viewModel.emoteDelay1Controller,
              ),
            ),
            Expanded(
              child: _emoteField(
                '表情 2',
                'EmoteID2',
                viewModel.emoteId2Controller,
              ),
            ),
            Expanded(
              child: _delayField(
                '延迟 2',
                'EmoteDelay2',
                viewModel.emoteDelay2Controller,
              ),
            ),
          ],
        ),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: _emoteField(
                '表情 3',
                'EmoteID3',
                viewModel.emoteId3Controller,
              ),
            ),
            Expanded(
              child: _delayField(
                '延迟 3',
                'EmoteDelay3',
                viewModel.emoteDelay3Controller,
              ),
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildTextSection(int? entry) {
    return FoxyFormSection(
      title: '文本内容',
      children: [
        FoxyFormItem(
          label: '男性文本',
          child: FoxyLocalePicker(
            entry: entry,
            controller: viewModel.maleTextController,
            delegate: FoxyLocalePickerDelegates.broadcastTextMaleText,
            placeholder: 'MaleText',
            title: '男性文本',
          ),
        ),
        FoxyFormItem(
          label: '女性文本',
          child: FoxyLocalePicker(
            entry: entry,
            controller: viewModel.femaleTextController,
            delegate: FoxyLocalePickerDelegates.broadcastTextFemaleText,
            placeholder: 'FemaleText',
            title: '女性文本',
          ),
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
        delegate: FoxyEntityPickerDelegates.dbcEmote,
        controller: controller,
        placeholder: placeholder,
      ),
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
