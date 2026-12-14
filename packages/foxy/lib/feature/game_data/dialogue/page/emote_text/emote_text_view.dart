import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';

class EmoteTextView extends StatelessWidget {
  final EmoteTextDetailViewModel viewModel;

  const EmoteTextView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final nameInput = FoxyFormItem(
      label: '名称',
      child: FoxyStringInput(
        controller: viewModel.nameController,
        placeholder: 'Name',
      ),
    );
    final emoteIdInput = FoxyFormItem(
      label: '动作表情',
      child: FoxyEntityPicker(
        placeholder: 'EmoteID',
        controller: viewModel.emoteIdController,
        delegate: DialogueEntityPickerDelegates.dbcEmote,
      ),
    );
    final emoteText0Input = FoxyFormItem(
      label: '表情文本 0',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText0',
        controller: viewModel.emoteText0Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText1Input = FoxyFormItem(
      label: '表情文本 1',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText1',
        controller: viewModel.emoteText1Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText2Input = FoxyFormItem(
      label: '表情文本 2',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText2',
        controller: viewModel.emoteText2Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText3Input = FoxyFormItem(
      label: '表情文本 3',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText3',
        controller: viewModel.emoteText3Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText4Input = FoxyFormItem(
      label: '表情文本 4',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText4',
        controller: viewModel.emoteText4Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText5Input = FoxyFormItem(
      label: '表情文本 5',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText5',
        controller: viewModel.emoteText5Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText6Input = FoxyFormItem(
      label: '表情文本 6',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText6',
        controller: viewModel.emoteText6Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText7Input = FoxyFormItem(
      label: '表情文本 7',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText7',
        controller: viewModel.emoteText7Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText8Input = FoxyFormItem(
      label: '表情文本 8',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText8',
        controller: viewModel.emoteText8Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText9Input = FoxyFormItem(
      label: '表情文本 9',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText9',
        controller: viewModel.emoteText9Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText10Input = FoxyFormItem(
      label: '表情文本 10',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText10',
        controller: viewModel.emoteText10Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText11Input = FoxyFormItem(
      label: '表情文本 11',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText11',
        controller: viewModel.emoteText11Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText12Input = FoxyFormItem(
      label: '表情文本 12',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText12',
        controller: viewModel.emoteText12Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText13Input = FoxyFormItem(
      label: '表情文本 13',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText13',
        controller: viewModel.emoteText13Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText14Input = FoxyFormItem(
      label: '表情文本 14',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText14',
        controller: viewModel.emoteText14Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );
    final emoteText15Input = FoxyFormItem(
      label: '表情文本 15',
      child: FoxyEntityPicker(
        placeholder: 'EmoteText15',
        controller: viewModel.emoteText15Controller,
        delegate: DialogueEntityPickerDelegates.emoteTextData,
      ),
    );

    final basicRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: idInput),
          Expanded(child: nameInput),
          Expanded(child: emoteIdInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];
    final emoteTextRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: emoteText0Input),
          Expanded(child: emoteText1Input),
          Expanded(child: emoteText2Input),
          Expanded(child: emoteText3Input),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: emoteText4Input),
          Expanded(child: emoteText5Input),
          Expanded(child: emoteText6Input),
          Expanded(child: emoteText7Input),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: emoteText8Input),
          Expanded(child: emoteText9Input),
          Expanded(child: emoteText10Input),
          Expanded(child: emoteText11Input),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: emoteText12Input),
          Expanded(child: emoteText13Input),
          Expanded(child: emoteText14Input),
          Expanded(child: emoteText15Input),
        ],
      ),
    ];

    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormSection(title: '基本信息', children: basicRows),
            FoxyFormSection(title: '表情文本', children: emoteTextRows),
          ],
        ),
      ),
    );
  }

  Future<void> _persist(BuildContext context) async {
    try {
      await viewModel.persist();
      if (!context.mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!context.mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
