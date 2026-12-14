import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/rule/view_model/disable_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class DisableView extends StatelessWidget {
  final DisableDetailViewModel viewModel;

  const DisableView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SignalBuilder(
        builder: (_) {
          final sourceType = viewModel.selectedSourceType.value;
          final flagOptions = DisableConstants.flagsForSourceType(sourceType);
          return SingleChildScrollView(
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
                        Expanded(
                          child: FoxyFormItem(
                            label: '禁用类型',
                            child: FoxyEnumPicker<int>(
                              title: '禁用类型',
                              controller: viewModel.sourceTypeController,
                              options: DisableConstants.sourceTypes,
                              placeholder: 'sourceType',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: _entryLabel(sourceType),
                            child: _buildEntryField(sourceType),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '标志',
                            child: flagOptions.isNotEmpty
                                ? FoxyFlagPicker(
                                    title: '禁用标志',
                                    controller: viewModel
                                        .flagsController
                                        .flagController,
                                    flags: flagOptions,
                                    placeholder: 'flags',
                                  )
                                : FoxyNumberInput<int>(
                                    controller: viewModel
                                        .flagsController
                                        .numberController,
                                    placeholder: 'flags',
                                  ),
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                      ],
                    ),
                    Row(
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        Expanded(
                          child: FoxyFormItem(
                            label: sourceType == 0 ? '地图列表' : '参数 0',
                            child: FoxyStringInput(
                              controller: viewModel.params0Controller,
                              placeholder: 'params_0',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: sourceType == 0 ? '区域列表' : '参数 1',
                            child: FoxyStringInput(
                              controller: viewModel.params1Controller,
                              placeholder: 'params_1',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '备注',
                            child: FoxyStringInput(
                              controller: viewModel.commentController,
                              placeholder: 'comment',
                            ),
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildEntryField(int sourceType) {
    return switch (sourceType) {
      0 => FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      1 => FoxyEntityPicker(
        delegate: QuestEntityPickerDelegates.questTemplate,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      2 || 6 || 8 => FoxyEntityPicker(
        delegate: ReferenceEntityPickerDelegates.map,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      7 => FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.gameObjectTemplate,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      9 => FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.gameEvent,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      10 => FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
      _ => FoxyNumberInput<int>(
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
    };
  }

  String _entryLabel(int sourceType) => switch (sourceType) {
    0 => '法术 ID',
    1 => '任务 ID',
    2 || 6 || 8 => '地图 ID',
    3 => '战场 ID',
    4 => '成就条件 ID',
    5 => '户外 PVP ID',
    7 => '游戏对象 ID',
    9 => '游戏事件 ID',
    10 => '物品 Entry',
    _ => '目标 ID',
  };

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
