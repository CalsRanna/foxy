import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_sort_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class QuestSortView extends StatelessWidget {
  final QuestSortDetailViewModel viewModel;

  const QuestSortView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: context.t.modules.questSort.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final nameInput = FoxyFormItem(
      label: context.t.modules.questSort.fields.name,
      child: SignalBuilder(
        builder: (_) {
          final id = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: id,
            controller: viewModel.nameController,
            title:
                context.t.modules.questSort.titles.localizeTaskCatalogueNames,
            placeholder: 'SortName_lang_zhCN',
            delegate: QuestLocalePickerDelegates.dbcQuestSortSortName,
            onSaved: viewModel.applySortNameLocales,
          );
        },
      ),
    );
    final sortNameLangFlagsInput = FoxyFormItem(
      label: context.t.modules.questSort.fields.sortNamelangFlags,
      child: FoxyNumberInput<int>(
        placeholder: 'SortName_lang_Flags',
        controller: viewModel.sortNameLangFlagsController,
      ),
    );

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
            FoxyFormSection(
              title: context.t.common.basicInfo,
              children: [
                FoxyFormRow.detail(
                  children: [idInput, nameInput, sortNameLangFlagsInput],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
