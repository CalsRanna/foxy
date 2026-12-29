import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_race_class_info_entity.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/skill_race_class_info_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// Skill race/class restrictions sub-tab (`dbc_skill_race_class_info`).
class SkillRaceClassInfoView extends StatefulWidget {
  final int skillLineId;

  const SkillRaceClassInfoView({super.key, required this.skillLineId});

  @override
  State<SkillRaceClassInfoView> createState() => _SkillRaceClassInfoViewState();
}

class _SkillRaceClassInfoViewState extends State<SkillRaceClassInfoView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<SkillRaceClassInfoLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant SkillRaceClassInfoView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.skillLineId != widget.skillLineId) {
      viewModel.setLinkKey(widget.skillLineId);
    }
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    viewModel.initSignals(linkKey: widget.skillLineId);
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.skillId,
              child: FoxyNumberInput<int>(
                controller: viewModel.skillIdController,
                placeholder: 'SkillID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.minLevel,
              child: FoxyNumberInput<int>(
                controller: viewModel.minLevelController,
                placeholder: 'MinLevel',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.raceMask,
              child: FoxyFlagPicker(
                controller: viewModel.raceMaskController,
                flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                title: context.t.modules.skillLine.fields.raceMask,
                placeholder: 'RaceMask',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.classMask,
              child: FoxyFlagPicker(
                controller: viewModel.classMaskController,
                flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
                title: context.t.modules.skillLine.fields.classMask,
                placeholder: 'ClassMask',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.flags,
              child: FoxyNumberInput<int>(
                controller: viewModel.flagsController,
                placeholder: 'Flags',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.skillTierId,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.skillTiers,
                controller: viewModel.skillTierIdController,
                placeholder: 'SkillTierID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.skillCostIndex,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.skillCostsData,
                controller: viewModel.skillCostIndexController,
                placeholder: 'SkillCostIndex',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable() {
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefSkillRaceClassInfoEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: viewModel.items.value,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.skillLine.columns.raceMask,
            cell: (_, item) => Text(
              item.raceMask == 0
                  ? context.t.modules.skillLine.all
                  : FlagItem.maskLabel(
                      item.raceMask,
                      PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                      translate: context.t.definition,
                    ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.skillLine.columns.classMask,
            cell: (_, item) => Text(
              item.classMask == 0
                  ? context.t.modules.skillLine.all
                  : FlagItem.maskLabel(
                      item.classMask,
                      PlayerCreateInfoConstants.playerCreateClassMaskFlags,
                      translate: context.t.definition,
                    ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.skillLine.columns.minLevel,
            width: 120,
            cell: (_, item) => Text(item.minLevel.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.skillLine.columns.skillLevelId,
            width: 120,
            cell: (_, item) => Text(item.skillTierId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.skillLine.columns.costId,
            width: 120,
            cell: (_, item) => Text(item.skillCostIndex.toString()),
          ),
        ],
        onRowDoubleTap: (item) async {
          if (!await _load(item.key)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(item.key)) return;
              if (!mounted) return;
              _showEditDialog();
            },
            onCopy: () => _copy(item.key),
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(SkillRaceClassInfoKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(SkillRaceClassInfoKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(SkillRaceClassInfoKey key) async {
    try {
      await viewModel.edit(key);
      return true;
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
        );
      }
      return false;
    }
  }

  Future<void> _showCreateDialog() async {
    try {
      await viewModel.create();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.createFailed(FoxyExceptions.describe(error)),
      );
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context
            .t
            .modules
            .skillLine
            .titles
            .newRacialAndProfessionalRestrictions,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  void _showEditDialog() {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context
            .t
            .modules
            .skillLine
            .titles
            .editEthnicAndProfessionalLimitations,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: true,
        ),
        child: _buildDialogForm(),
      ),
    );
  }
}
