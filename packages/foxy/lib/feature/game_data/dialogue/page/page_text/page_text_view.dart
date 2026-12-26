import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/page_text_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class PageTextView extends StatelessWidget {
  final PageTextDetailViewModel viewModel;

  const PageTextView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final textInput = FoxyFormItem(
      label: '文本',
      child: SignalBuilder(
        builder: (_) => FoxyLocalePicker(
          entry: viewModel.persistedKey.value,
          controller: viewModel.textController,
          delegate: DialogueLocalePickerDelegates.pageTextText,
          placeholder: 'Text',
          title: '文本',
        ),
      ),
    );
    final nextPageIdInput = FoxyFormItem(
      label: '下一页文本',
      child: FoxyEntityPicker(
        delegate: DialogueEntityPickerDelegates.pageText,
        placeholder: 'NextPageID',
        controller: viewModel.nextPageIdController,
      ),
    );
    final verifiedBuildInput = FoxyFormItem(
      label: '验证版本',
      child: FoxyNumberInput<int>(
        placeholder: 'VerifiedBuild',
        controller: viewModel.verifiedBuildController,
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
              title: '基本信息',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: idInput),
                    Expanded(child: textInput),
                    Expanded(child: nextPageIdInput),
                    Expanded(child: verifiedBuildInput),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
