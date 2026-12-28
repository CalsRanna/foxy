import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/dbc_faction_template_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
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
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            _buildBasicSection(context),
            _buildGroupSection(context),
            _buildEnemiesSection(context),
            _buildFriendsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.faction,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.factionController,
                placeholder: 'Faction',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.flags,
              child: FoxyFlagPicker(
                title: context
                    .t
                    .modules
                    .dbcFactionTemplate
                    .titles
                    .arrayTemplateMark,
                controller: viewModel.flagsController,
                flags: FactionConstants.factionTemplateFlags,
                placeholder: 'Flags',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEnemiesSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.dbcFactionTemplate.titles.prominentHostileCamp,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.enemies0,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.enemies0Controller,
                placeholder: 'Enemies0',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.enemies1,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.enemies1Controller,
                placeholder: 'Enemies1',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.enemies2,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.enemies2Controller,
                placeholder: 'Enemies2',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.enemies3,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.enemies3Controller,
                placeholder: 'Enemies3',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFriendsSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.dbcFactionTemplate.titles.prominentFriendlyCamp,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.friend0,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.friend0Controller,
                placeholder: 'Friend0',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.friend1,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.friend1Controller,
                placeholder: 'Friend1',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.friend2,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.friend2Controller,
                placeholder: 'Friend2',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.friend3,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                controller: viewModel.friend3Controller,
                placeholder: 'Friend3',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGroupSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.dbcFactionTemplate.titles.groupMask,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.factionGroup,
              child: FoxyFlagPicker(
                title: context.t.modules.dbcFactionTemplate.fields.factionGroup,
                controller: viewModel.factionGroupController,
                flags: FactionConstants.factionMasks,
                placeholder: 'FactionGroup',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.friendGroup,
              child: FoxyFlagPicker(
                title: context.t.modules.dbcFactionTemplate.fields.friendGroup,
                controller: viewModel.friendGroupController,
                flags: FactionConstants.factionMasks,
                placeholder: 'FriendGroup',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.dbcFactionTemplate.fields.enemyGroup,
              child: FoxyFlagPicker(
                title: context.t.modules.dbcFactionTemplate.fields.enemyGroup,
                controller: viewModel.enemyGroupController,
                flags: FactionConstants.factionMasks,
                placeholder: 'EnemyGroup',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
