import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_trainer_entity.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_trainer_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// Trainer spells tab (`trainer_spell`).
class TrainerSpellView extends StatefulWidget {
  final int trainerId;

  const TrainerSpellView({super.key, required this.trainerId});

  @override
  State<TrainerSpellView> createState() => _TrainerSpellViewState();
}

class _TrainerSpellViewState extends State<TrainerSpellView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<NpcTrainerLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant TrainerSpellView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trainerId != widget.trainerId && widget.trainerId > 0) {
      viewModel.setLinkKey(widget.trainerId);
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
    if (widget.trainerId > 0) {
      viewModel.initSignals(linkKey: widget.trainerId);
    }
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
              label: context.t.modules.trainer.fields.trainerId,
              child: FoxyNumberInput<int>(
                controller: viewModel.trainerIdController,
                placeholder: 'TrainerId',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.trainer.fields.spellId,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                controller: viewModel.spellIdController,
                placeholder: 'SpellId',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.trainer.fields.moneyCost,
              child: FoxyNumberInput<int>(
                controller: viewModel.moneyCostController,
                placeholder: 'MoneyCost',
              ),
            ),
          ],
        ),
        FoxyDialog.sectionTitle(
          context,
          context.t.modules.trainer.requirements,
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.trainer.fields.reqLevel,
              child: FoxyNumberInput<int>(
                controller: viewModel.reqLevelController,
                placeholder: 'ReqLevel',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.trainer.fields.reqSkillLine,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.skillLine,
                controller: viewModel.reqSkillLineController,
                placeholder: 'ReqSkillLine',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.trainer.fields.reqSkillRank,
              child: FoxyNumberInput<int>(
                controller: viewModel.reqSkillRankController,
                placeholder: 'ReqSkillRank',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.trainer.fields.reqAbility1,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                controller: viewModel.reqAbility1Controller,
                placeholder: 'ReqAbility1',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.trainer.fields.reqAbility2,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                controller: viewModel.reqAbility2Controller,
                placeholder: 'ReqAbility2',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.trainer.fields.reqAbility3,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                controller: viewModel.reqAbility3Controller,
                placeholder: 'ReqAbility3',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.trainer.fields.verifiedBuild,
              child: FoxyNumberInput<int>(
                controller: viewModel.verifiedBuildController,
                placeholder: 'VerifiedBuild',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable() {
    final items = viewModel.items.value;
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefNpcTrainerEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.trainer.columns.skillId,
            width: 120,
            cell: (_, trainer) => Text(trainer.spellId.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.trainer.columns.skillsName,
            cell: (_, trainer) {
              final displayName = trainer.spellSubtext.isNotEmpty
                  ? '${trainer.spellName} - ${trainer.spellSubtext}'
                  : trainer.spellName;
              return FoxyIconText(
                iconPath: trainer.textureFilename,
                name: displayName,
              );
            },
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.trainer.columns.costOfCopper,
            width: 120,
            cell: (_, trainer) => Text(trainer.moneyCost.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.trainer.columns.skillsLineId,
            width: 120,
            cell: (_, trainer) => Text(trainer.reqSkillLine.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.trainer.columns.skillsLineName,
            width: 160,
            cell: (_, trainer) => trainer.reqSkillLine <= 0
                ? const Text('-')
                : FoxyIconText(
                    iconPath: trainer.skillLineTextureFilename,
                    name: trainer.skillLineName,
                  ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.trainer.columns.levelRequirements,
            width: 120,
            cell: (_, trainer) => Text(trainer.reqLevel.toString()),
          ),
        ],
        onRowDoubleTap: (trainer) async {
          if (!await _load(trainer.key)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (trainer, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(trainer.key)) return;
              if (!mounted) return;
              _showEditDialog();
            },
            onDelete: () => _destroy(trainer.key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(NpcTrainerKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(NpcTrainerKey key) async {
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
        title: context.t.modules.trainer.titles.newTrainerSkills,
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
        title: context.t.modules.trainer.titles.editorialTrainerSkills,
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
