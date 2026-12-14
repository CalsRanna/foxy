import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/dbc_faction_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class DbcFactionTemplateView extends StatelessWidget {
  final DbcFactionTemplateDetailViewModel viewModel;

  const DbcFactionTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            _buildBasicSection(),
            _buildGroupSection(),
            _buildEnemiesSection(),
            _buildFriendsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicSection() {
    return FoxyFormSection(
      title: '基本信息',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '编号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.idController,
                  placeholder: 'ID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '关联阵营',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.factionController,
                  placeholder: 'Faction',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '模板标志',
                child: FoxyFlagPicker(
                  title: '阵营模板标志',
                  controller: viewModel.flagsController,
                  flags: FactionConstants.factionTemplateFlags,
                  placeholder: 'Flags',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildEnemiesSection() {
    return FoxyFormSection(
      title: '显式敌对阵营',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '敌对阵营 0',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.enemies0Controller,
                  placeholder: 'Enemies0',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '敌对阵营 1',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.enemies1Controller,
                  placeholder: 'Enemies1',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '敌对阵营 2',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.enemies2Controller,
                  placeholder: 'Enemies2',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '敌对阵营 3',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.enemies3Controller,
                  placeholder: 'Enemies3',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFriendsSection() {
    return FoxyFormSection(
      title: '显式友好阵营',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '友好阵营 0',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.friend0Controller,
                  placeholder: 'Friend0',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '友好阵营 1',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.friend1Controller,
                  placeholder: 'Friend1',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '友好阵营 2',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.friend2Controller,
                  placeholder: 'Friend2',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '友好阵营 3',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.friend3Controller,
                  placeholder: 'Friend3',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGroupSection() {
    return FoxyFormSection(
      title: '阵营分组掩码',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '所属阵营组',
                child: FoxyFlagPicker(
                  title: '所属阵营组',
                  controller: viewModel.factionGroupController,
                  flags: FactionConstants.factionMasks,
                  placeholder: 'FactionGroup',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '友好阵营组',
                child: FoxyFlagPicker(
                  title: '友好阵营组',
                  controller: viewModel.friendGroupController,
                  flags: FactionConstants.factionMasks,
                  placeholder: 'FriendGroup',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '敌对阵营组',
                child: FoxyFlagPicker(
                  title: '敌对阵营组',
                  controller: viewModel.enemyGroupController,
                  flags: FactionConstants.factionMasks,
                  placeholder: 'EnemyGroup',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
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
