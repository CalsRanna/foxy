import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/dungeon_access_template_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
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
              title: context.t.common.basicInfo,
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: context.t.modules.dungeonAccessTemplate.fields.id,
                      child: FoxyNumberInput<int>(
                        controller: viewModel.idController,
                        placeholder: 'id',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.dungeonAccessTemplate.fields.mapId,
                      child: FoxyEntityPicker(
                        delegate: WorldEntityPickerDelegates.instanceTemplate,
                        controller: viewModel.mapIdController,
                        placeholder: 'map_id',
                      ),
                    ),
                    FoxyFormItem(
                      label: context
                          .t
                          .modules
                          .dungeonAccessTemplate
                          .fields
                          .difficulty,
                      child: FoxyEnumPicker<int>(
                        title: context
                            .t
                            .modules
                            .dungeonAccessTemplate
                            .fields
                            .difficulty,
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
                      label: context
                          .t
                          .modules
                          .dungeonAccessTemplate
                          .fields
                          .comment,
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
              title: context.t.modules.dungeonAccessTemplate.titles.levelLimit,
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: context
                          .t
                          .modules
                          .dungeonAccessTemplate
                          .fields
                          .minLevel,
                      child: FoxyNumberInput<int>(
                        controller: viewModel.minLevelController,
                        placeholder: 'min_level',
                      ),
                    ),
                    FoxyFormItem(
                      label: context
                          .t
                          .modules
                          .dungeonAccessTemplate
                          .fields
                          .maxLevel,
                      child: FoxyNumberInput<int>(
                        controller: viewModel.maxLevelController,
                        placeholder: 'max_level',
                      ),
                    ),
                    FoxyFormItem(
                      label: context
                          .t
                          .modules
                          .dungeonAccessTemplate
                          .fields
                          .minAvgItemLevel,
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
