import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/view_model/pool_template_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_ui/foxy_ui.dart';

class PoolTemplateView extends StatelessWidget {
  final PoolTemplateDetailViewModel viewModel;

  const PoolTemplateView({super.key, required this.viewModel});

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
            FoxyFormSection(
              title: '基本信息',
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: '编号',
                      child: FoxyNumberInput<int>(
                        controller: viewModel.entryController,
                        placeholder: 'entry',
                      ),
                    ),
                    FoxyFormItem(
                      label: '刷新上限',
                      child: FoxyNumberInput<int>(
                        controller: viewModel.maxLimitController,
                        placeholder: 'max_limit',
                      ),
                    ),
                    FoxyFormItem(
                      label: '描述',
                      child: FoxyStringInput(
                        controller: viewModel.descriptionController,
                        placeholder: 'description',
                      ),
                    ),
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
