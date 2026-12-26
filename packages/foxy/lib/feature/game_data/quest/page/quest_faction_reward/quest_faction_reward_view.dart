import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_faction_reward_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy_ui/foxy_ui.dart';

class QuestFactionRewardView extends StatelessWidget {
  final QuestFactionRewardDetailViewModel viewModel;

  const QuestFactionRewardView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    /// Basic
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );

    final difficulty0Input = FoxyFormItem(
      label: '难度 0',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty0',
        controller: viewModel.difficulty0Controller,
      ),
    );
    final difficulty1Input = FoxyFormItem(
      label: '难度 1',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty1',
        controller: viewModel.difficulty1Controller,
      ),
    );
    final difficulty2Input = FoxyFormItem(
      label: '难度 2',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty2',
        controller: viewModel.difficulty2Controller,
      ),
    );
    final difficulty3Input = FoxyFormItem(
      label: '难度 3',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty3',
        controller: viewModel.difficulty3Controller,
      ),
    );
    final difficulty4Input = FoxyFormItem(
      label: '难度 4',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty4',
        controller: viewModel.difficulty4Controller,
      ),
    );
    final difficulty5Input = FoxyFormItem(
      label: '难度 5',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty5',
        controller: viewModel.difficulty5Controller,
      ),
    );
    final difficulty6Input = FoxyFormItem(
      label: '难度 6',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty6',
        controller: viewModel.difficulty6Controller,
      ),
    );
    final difficulty7Input = FoxyFormItem(
      label: '难度 7',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty7',
        controller: viewModel.difficulty7Controller,
      ),
    );
    final difficulty8Input = FoxyFormItem(
      label: '难度 8',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty8',
        controller: viewModel.difficulty8Controller,
      ),
    );
    final difficulty9Input = FoxyFormItem(
      label: '难度 9',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty9',
        controller: viewModel.difficulty9Controller,
      ),
    );

    /// 1. Basic info
    final basicRows = [
      FoxyFormRow.detail(children: [idInput]),
    ];

    /// 2. Reputation reward values
    final difficultyRows = [
      FoxyFormRow.detail(
        children: [
          difficulty0Input,
          difficulty1Input,
          difficulty2Input,
          difficulty3Input,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          difficulty4Input,
          difficulty5Input,
          difficulty6Input,
          difficulty7Input,
        ],
      ),
      FoxyFormRow.detail(children: [difficulty8Input, difficulty9Input]),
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
            FoxyFormSection(title: '声望奖励值', children: difficultyRows),
          ],
        ),
      ),
    );
  }
}
