import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/view_model/scaling_stat_distribution_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class ScalingStatDistributionView extends StatelessWidget {
  final ScalingStatDistributionDetailViewModel viewModel;

  const ScalingStatDistributionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final maxlevelInput = FoxyFormItem(
      label: '最大等级',
      child: FoxyNumberInput<int>(
        placeholder: 'Maxlevel',
        controller: viewModel.maxlevelController,
      ),
    );

    final statId0Input = FoxyFormItem(
      label: '属性类型 0',
      child: FoxyEnumPicker<int>(
        title: '属性类型 0',
        controller: viewModel.statId0Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID0',
      ),
    );
    final bonus0Input = FoxyFormItem(
      label: '缩放系数 0',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus0',
        controller: viewModel.bonus0Controller,
      ),
    );
    final statId1Input = FoxyFormItem(
      label: '属性类型 1',
      child: FoxyEnumPicker<int>(
        title: '属性类型 1',
        controller: viewModel.statId1Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID1',
      ),
    );
    final bonus1Input = FoxyFormItem(
      label: '缩放系数 1',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus1',
        controller: viewModel.bonus1Controller,
      ),
    );
    final statId2Input = FoxyFormItem(
      label: '属性类型 2',
      child: FoxyEnumPicker<int>(
        title: '属性类型 2',
        controller: viewModel.statId2Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID2',
      ),
    );
    final bonus2Input = FoxyFormItem(
      label: '缩放系数 2',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus2',
        controller: viewModel.bonus2Controller,
      ),
    );
    final statId3Input = FoxyFormItem(
      label: '属性类型 3',
      child: FoxyEnumPicker<int>(
        title: '属性类型 3',
        controller: viewModel.statId3Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID3',
      ),
    );
    final bonus3Input = FoxyFormItem(
      label: '缩放系数 3',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus3',
        controller: viewModel.bonus3Controller,
      ),
    );
    final statId4Input = FoxyFormItem(
      label: '属性类型 4',
      child: FoxyEnumPicker<int>(
        title: '属性类型 4',
        controller: viewModel.statId4Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID4',
      ),
    );
    final bonus4Input = FoxyFormItem(
      label: '缩放系数 4',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus4',
        controller: viewModel.bonus4Controller,
      ),
    );
    final statId5Input = FoxyFormItem(
      label: '属性类型 5',
      child: FoxyEnumPicker<int>(
        title: '属性类型 5',
        controller: viewModel.statId5Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID5',
      ),
    );
    final bonus5Input = FoxyFormItem(
      label: '缩放系数 5',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus5',
        controller: viewModel.bonus5Controller,
      ),
    );
    final statId6Input = FoxyFormItem(
      label: '属性类型 6',
      child: FoxyEnumPicker<int>(
        title: '属性类型 6',
        controller: viewModel.statId6Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID6',
      ),
    );
    final bonus6Input = FoxyFormItem(
      label: '缩放系数 6',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus6',
        controller: viewModel.bonus6Controller,
      ),
    );
    final statId7Input = FoxyFormItem(
      label: '属性类型 7',
      child: FoxyEnumPicker<int>(
        title: '属性类型 7',
        controller: viewModel.statId7Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID7',
      ),
    );
    final bonus7Input = FoxyFormItem(
      label: '缩放系数 7',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus7',
        controller: viewModel.bonus7Controller,
      ),
    );
    final statId8Input = FoxyFormItem(
      label: '属性类型 8',
      child: FoxyEnumPicker<int>(
        title: '属性类型 8',
        controller: viewModel.statId8Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID8',
      ),
    );
    final bonus8Input = FoxyFormItem(
      label: '缩放系数 8',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus8',
        controller: viewModel.bonus8Controller,
      ),
    );
    final statId9Input = FoxyFormItem(
      label: '属性类型 9',
      child: FoxyEnumPicker<int>(
        title: '属性类型 9',
        controller: viewModel.statId9Controller,
        options:
            ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
        placeholder: 'StatID9',
      ),
    );
    final bonus9Input = FoxyFormItem(
      label: '缩放系数 9',
      child: FoxyNumberInput<int>(
        placeholder: 'Bonus9',
        controller: viewModel.bonus9Controller,
      ),
    );

    final basicRows = [
      FoxyFormRow.detail(children: [idInput, maxlevelInput]),
    ];
    final statRows = [
      FoxyFormRow.detail(
        children: [statId0Input, bonus0Input, statId1Input, bonus1Input],
      ),
      FoxyFormRow.detail(
        children: [statId2Input, bonus2Input, statId3Input, bonus3Input],
      ),
      FoxyFormRow.detail(
        children: [statId4Input, bonus4Input, statId5Input, bonus5Input],
      ),
      FoxyFormRow.detail(
        children: [statId6Input, bonus6Input, statId7Input, bonus7Input],
      ),
      FoxyFormRow.detail(
        children: [statId8Input, bonus8Input, statId9Input, bonus9Input],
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
            FoxyFormSection(title: '缩放属性', children: statRows),
          ],
        ),
      ),
    );
  }
}
