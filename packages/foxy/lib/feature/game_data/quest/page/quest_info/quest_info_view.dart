import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_info_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class QuestInfoView extends StatelessWidget {
  final QuestInfoDetailViewModel viewModel;

  const QuestInfoView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: context.t.modules.questInfo.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final nameInput = FoxyFormItem(
      label: context.t.modules.questInfo.fields.name,
      child: SignalBuilder(
        builder: (_) {
          final id = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: id,
            controller: viewModel.nameController,
            title:
                context.t.modules.questInfo.titles.localizationOfJobTypeNames,
            placeholder: 'InfoName_lang_zhCN',
            delegate: QuestLocalePickerDelegates.dbcQuestInfoInfoName,
            onSaved: viewModel.applyInfoNameLocales,
          );
        },
      ),
    );
    final infoNameLangFlagsInput = FoxyFormItem(
      label: context.t.modules.questInfo.fields.infoNamelangFlags,
      child: FoxyNumberInput<int>(
        placeholder: 'InfoName_lang_Flags',
        controller: viewModel.infoNameLangFlagsController,
      ),
    );

    final rows = [
      FoxyFormRow.detail(
        children: [idInput, nameInput, infoNameLangFlagsInput],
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
            FoxyFormSection(title: context.t.common.basicInfo, children: rows),
          ],
        ),
      ),
    );
  }
}
