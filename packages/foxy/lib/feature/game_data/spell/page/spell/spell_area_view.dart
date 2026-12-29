import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_area_entity.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_area_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

class SpellAreaView extends StatefulWidget {
  final int spellId;

  const SpellAreaView({super.key, required this.spellId});

  @override
  State<SpellAreaView> createState() => _SpellAreaViewState();
}

class _SpellAreaViewState extends State<SpellAreaView> with DialogErrorState {
  final viewModel = GetIt.instance.get<SpellAreaLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        return _buildTable();
      },
    );
  }

  @override
  void didUpdateWidget(covariant SpellAreaView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.spellId != widget.spellId) {
      viewModel.setLinkKey(widget.spellId);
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
    viewModel.initSignals(linkKey: widget.spellId);
  }

  Widget _buildAuraSpellCell(BriefSpellAreaEntity item) {
    final name = item.auraSpellName.trim();
    final iconPath = item.auraSpellTextureFilename.trim();
    if (item.auraSpell == 0 || (name.isEmpty && iconPath.isEmpty)) {
      return const SizedBox.shrink();
    }
    if (iconPath.isEmpty) {
      return Text(item.auraSpellName);
    }
    return FoxyIconText(
      iconPath: item.auraSpellTextureFilename,
      name: item.auraSpellName,
    );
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
              label: context.t.modules.spell.fields.spell,
              child: FoxyNumberInput<int>(
                controller: viewModel.spellController,
                placeholder: 'spell',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.spell.fields.area,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.areaTable,
                controller: viewModel.areaController,
                placeholder: 'area',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.spell.fields.autocast,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.spell.fields.autocast,
                controller: viewModel.autocastController,
                options: CreatureEnums.booleanOptions,
                placeholder: 'autocast',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.spell.fields.questStart,
              child: FoxyEntityPicker(
                delegate: QuestEntityPickerDelegates.questTemplate,
                controller: viewModel.questStartController,
                placeholder: 'quest_start',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.spell.fields.questStartStatus,
              child: FoxyFlagPicker(
                controller: viewModel.questStartStatusController,
                flags: SpellFlags.spellAreaQuestStatusOptions,
                title: context.t.modules.spell.titles.otherOrganiser,
                placeholder: 'quest_start_status',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.spell.fields.questEnd,
              child: FoxyEntityPicker(
                delegate: QuestEntityPickerDelegates.questTemplate,
                controller: viewModel.questEndController,
                placeholder: 'quest_end',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.spell.fields.questEndStatus,
              child: FoxyFlagPicker(
                controller: viewModel.questEndStatusController,
                flags: SpellFlags.spellAreaQuestStatusOptions,
                title: context.t.modules.spell.titles.otherOrganiser2,
                placeholder: 'quest_end_status',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.spell.fields.auraSpell,
              child: FoxyNumberInput<int>(
                controller: viewModel.auraSpellController,
                placeholder: 'aura_spell',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.spell.fields.racemask,
              child: FoxyFlagPicker(
                controller: viewModel.racemaskController,
                flags: ItemFlags.allowableRaceOptions,
                title: context.t.modules.spell.fields.racemask,
                placeholder: 'racemask',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.spell.fields.gender,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.spell.fields.gender,
                controller: viewModel.genderController,
                options: SpellEnums.spellAreaGenderOptions,
                placeholder: 'gender',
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
      table: FoxyDataTable<BriefSpellAreaEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.spell.columns.area,
            width: 180,
            cell: (_, item) => Text(item.areaLabel),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.spell.columns.startTheMission,
            width: 200,
            cell: (_, item) => Text(item.questStartLabel),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.spell.columns.endOfAssignment,
            width: 200,
            cell: (_, item) => Text(item.questEndLabel),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.spell.columns.aura,
            width: 120,
            cell: (_, item) => Text(item.auraSpell.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.spell.columns.haloName,
            width: 120,
            cell: (_, item) => _buildAuraSpellCell(item),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.spell.columns.startTaskMask,
            width: 120,
            cell: (_, item) => Text(item.questStartStatusText(context.t)),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.spell.columns.endOfTaskMask,
            cell: (_, item) => Text(item.questEndStatusText(context.t)),
          ),
        ],
        onRowDoubleTap: (item) async {
          final key = item.key;
          if (!await _load(key)) return;
          if (!mounted) return;
          _showEditDialog(context);
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          final key = item.key;
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(key)) return;
              if (!mounted) return;
              _showEditDialog(context);
            },
            onDelete: () => _destroy(key),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _destroy(SpellAreaKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(SpellAreaKey key) async {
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
        title: context.t.modules.spell.titles.newAreaApplicationConditions,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  void _showEditDialog(BuildContext context) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.spell.titles.editRegionalApplicationConditions,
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
