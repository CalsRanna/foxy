import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/emote_text_data_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_locale_picker_delegates.dart';
import 'package:foxy/widget/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:signals/signals_flutter.dart';

class EmoteTextDataView extends StatelessWidget {
  final EmoteTextDataDetailViewModel viewModel;

  const EmoteTextDataView({super.key, required this.viewModel});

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
      label: '文本内容',
      child: SignalBuilder(
        builder: (_) => FoxyLocalePicker(
          entry: viewModel.persistedKey.value,
          controller: viewModel.textLangZhCNController,
          title: '表情文本本地化',
          placeholder: 'Text_lang_zhCN',
          delegate: FoxyLocalePickerDelegates.dbcEmotesTextDataText,
          onSaved: viewModel.applyTextLocales,
        ),
      ),
    );
    final flagsInput = FoxyFormItem(
      label: '语言标志',
      child: FoxyNumberInput<int>(
        placeholder: 'Text_lang_Flags',
        controller: viewModel.textLangFlagsController,
      ),
    );

    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxySpacing.md,
          children: [
            FoxyFormSection(
              title: '基本信息',
              children: [
                Row(
                  spacing: FoxySpacing.sm,
                  children: [
                    Expanded(child: idInput),
                    Expanded(child: textInput),
                    Expanded(child: flagsInput),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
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
