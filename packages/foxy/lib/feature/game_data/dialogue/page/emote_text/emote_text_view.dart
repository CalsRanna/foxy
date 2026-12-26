import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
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
      FoxyFormRow.detail(children: [idInput, nameInput, emoteIdInput]),
    ];
    final emoteTextRows = [
      FoxyFormRow.detail(
        children: [
          emoteText0Input,
          emoteText1Input,
          emoteText2Input,
          emoteText3Input,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          emoteText4Input,
          emoteText5Input,
          emoteText6Input,
          emoteText7Input,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          emoteText8Input,
          emoteText9Input,
          emoteText10Input,
          emoteText11Input,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          emoteText12Input,
          emoteText13Input,
          emoteText14Input,
          emoteText15Input,
        ],
      ),
    ];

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
            FoxyFormSection(title: '基本信息', children: basicRows),
            FoxyFormSection(title: '表情文本', children: emoteTextRows),
          ],
        ),
      ),
    );
  }
}
