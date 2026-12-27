import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/dungeon_access_template_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class DungeonAccessTemplateView extends StatelessWidget {
  final DungeonAccessTemplateDetailViewModel viewModel;

  const DungeonAccessTemplateView({super.key, required this.viewModel});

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
                        controller: viewModel.idController,
                        placeholder: 'id',
                      ),
                    ),
                    FoxyFormItem(
                      label: '副本地图',
                      child: FoxyEntityPicker(
                        delegate: WorldEntityPickerDelegates.instanceTemplate,
                        controller: viewModel.mapIdController,
                        placeholder: 'map_id',
                      ),
                    ),
                    FoxyFormItem(
                      label: '难度',
                      child: FoxyEnumPicker<int>(
                        title: '难度',
                        options:
                            ConditionValueConfig.conditionDifficultyOptions,
                        controller: viewModel.difficultyController,
                        placeholder: 'difficulty',
                      ),
                    ),
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: '备注',
                      child: FoxyStringInput(
                        controller: viewModel.commentController,
                        placeholder: 'comment',
                      ),
                    ),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '等级限制',
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: '最低等级',
                      child: FoxyNumberInput<int>(
                        controller: viewModel.minLevelController,
                        placeholder: 'min_level',
                      ),
                    ),
                    FoxyFormItem(
                      label: '最高等级',
                      child: FoxyNumberInput<int>(
                        controller: viewModel.maxLevelController,
                        placeholder: 'max_level',
                      ),
                    ),
                    FoxyFormItem(
                      label: '最低装等',
                      child: FoxyNumberInput<int>(
                        controller: viewModel.minAvgItemLevelController,
                        placeholder: 'min_avg_item_level',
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
