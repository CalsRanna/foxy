import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_skill_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_skill_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class PlayerCreateInfoSkillView extends StatefulWidget {
  final int? race;
  final int? playerClass;

  const PlayerCreateInfoSkillView({super.key, this.race, this.playerClass});

  @override
  State<PlayerCreateInfoSkillView> createState() =>
      _PlayerCreateInfoSkillViewState();
}

class _PlayerCreateInfoSkillViewState extends State<PlayerCreateInfoSkillView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<PlayerCreateInfoSkillLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) => SignalBuilder(
    builder: (_) => FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      createEnabled: widget.race != null && widget.playerClass != null,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: _buildTable(),
    ),
  );

  @override
  void didUpdateWidget(covariant PlayerCreateInfoSkillView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.race != widget.race ||
        oldWidget.playerClass != widget.playerClass) {
      final race = widget.race;
      final playerClass = widget.playerClass;
      if (race == null || playerClass == null) return;
      viewModel.setLinkKey(
        PlayerCreateInfoKey(race: race, class_: playerClass),
      );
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
    final race = widget.race;
    final playerClass = widget.playerClass;
    if (race == null || playerClass == null) return;
    viewModel.initSignals(
      linkKey: PlayerCreateInfoKey(race: race, class_: playerClass),
    );
  }

  Widget _buildTable() {
    final rows = viewModel.items.value;
    return FoxyDataTable<BriefPlayerCreateInfoSkillEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      rows: rows,
      columns: [
        FoxyTableColumn.flex(
          label: context.t.modules.playerCreateInfo.columns.raceMask,
          cell: (_, row) => Text(row.raceMaskText(context.t)),
        ),
        FoxyTableColumn.flex(
          label: context.t.modules.playerCreateInfo.columns.classMask,
          cell: (_, row) => Text(row.classMaskText(context.t)),
        ),
        FoxyTableColumn.fixed(
          label: context.t.modules.playerCreateInfo.columns.skill,
          width: 120,
          cell: (_, row) => Text(row.skill.toString()),
        ),
        FoxyTableColumn.flex(
          label: context.t.modules.playerCreateInfo.columns.skillsName,
          cell: (_, row) => row.skill <= 0
              ? const Text('-')
              : FoxyIconText(
                  iconPath: row.textureFilename,
                  name: row.skillName,
                ),
        ),
        FoxyTableColumn.fixed(
          label: context.t.modules.playerCreateInfo.columns.order,
          width: 120,
          cell: (_, row) => Text(row.rank.toString()),
        ),
        FoxyTableColumn.flex(
          label: context.t.modules.playerCreateInfo.columns.comment,
          cell: (_, row) => Text(row.comment.isEmpty ? '-' : row.comment),
        ),
      ],
      onRowDoubleTap: (row) => _showEditDialog(row),
      onRowSecondaryTapDownWithDetails: (row, details) {
        FoxyContextMenu.showRecordActions(
          context: context,
          position: details.globalPosition,
          onEdit: () => _showEditDialog(row),
          onDelete: () => _destroy(row.key),
          busy: viewModel.submitting.value,
        );
      },
    );
  }

  Future<void> _destroy(PlayerCreateInfoSkillKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(PlayerCreateInfoSkillKey key) async {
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
    _showDialog(context.t.modules.playerCreateInfo.newSkills);
  }

  void _showDialog(String title) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: title,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: viewModel.editingKey.value != null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormRow.dialog(
              children: [
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.raceMask,
                  child: FoxyFlagPicker(
                    controller: viewModel.raceMaskController,
                    flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                    title: context.t.modules.playerCreateInfo.fields.raceMask,
                    placeholder: 'raceMask',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.classMask,
                  child: FoxyFlagPicker(
                    controller: viewModel.classMaskController,
                    flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
                    title: context.t.modules.playerCreateInfo.fields.classMask,
                    placeholder: 'classMask',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.skill,
                  child: FoxyEntityPicker(
                    controller: viewModel.skillController,
                    delegate: SpellEntityPickerDelegates.skillLine,
                    placeholder: 'skill',
                  ),
                ),
              ],
            ),
            FoxyFormRow.dialog(
              children: [
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.rank,
                  child: FoxyNumberInput<int>(
                    controller: viewModel.rankController,
                    placeholder: 'rank',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.comment,
                  child: FoxyStringInput(
                    controller: viewModel.commentController,
                    placeholder: 'comment',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showEditDialog(BriefPlayerCreateInfoSkillEntity entity) async {
    if (!await _load(entity.key)) return;
    if (!mounted) return;
    _showDialog(context.t.modules.playerCreateInfo.editorialSkills);
  }
}
