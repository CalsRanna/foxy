import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_line_ability_entity.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/skill_line_ability_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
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
import 'package:signals/signals_flutter.dart';

class SkillLineAbilityView extends StatefulWidget {
  final int skillLineId;

  const SkillLineAbilityView({super.key, required this.skillLineId});

  @override
  State<SkillLineAbilityView> createState() => _SkillLineAbilityViewState();
}

class _SkillLineAbilityViewState extends State<SkillLineAbilityView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<SkillLineAbilityLinkedListViewModel>();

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
  void didUpdateWidget(covariant SkillLineAbilityView oldWidget) {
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
              label: context.t.modules.skillLine.fields.skillLine,
              child: FoxyNumberInput<int>(
                controller: viewModel.skillLineController,
                placeholder: 'SkillLine',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.spell,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                controller: viewModel.spellController,
                placeholder: 'Spell',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.acquireMethod,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.skillLine.fields.acquireMethod,
                controller: viewModel.acquireMethodController,
                options: SkillLineConstants.skillAcquireMethodOptions,
                placeholder: 'AcquireMethod',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.minSkillLineRank,
              child: FoxyNumberInput<int>(
                placeholder: 'MinSkillLineRank',
                controller: viewModel.minSkillLineRankController,
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.supercededBySpell,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                controller: viewModel.supercededBySpellController,
                placeholder: 'SupercededBySpell',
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
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.excludeRace,
              child: FoxyFlagPicker(
                controller: viewModel.excludeRaceController,
                flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                title: context.t.modules.skillLine.fields.excludeRace,
                placeholder: 'ExcludeRace',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.excludeClass,
              child: FoxyFlagPicker(
                controller: viewModel.excludeClassController,
                flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
                title: context.t.modules.skillLine.fields.excludeClass,
                placeholder: 'ExcludeClass',
              ),
            ),
          ],
        ),
        FoxyDialog.sectionTitle(
          context,
          context.t.modules.skillLine.levelCapsAndPoints,
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.trivialSkillLineRankLow,
              child: FoxyNumberInput<int>(
                placeholder: 'TrivialSkillLineRankLow',
                controller: viewModel.trivialSkillLineRankLowController,
              ),
            ),
            FoxyFormItem(
              label:
                  context.t.modules.skillLine.fields.trivialSkillLineRankHigh,
              child: FoxyNumberInput<int>(
                placeholder: 'TrivialSkillLineRankHigh',
                controller: viewModel.trivialSkillLineRankHighController,
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.characterPoints0,
              child: FoxyNumberInput<int>(
                placeholder: 'CharacterPoints0',
                controller: viewModel.characterPoints0Controller,
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.skillLine.fields.characterPoints1,
              child: FoxyNumberInput<int>(
                placeholder: 'CharacterPoints1',
                controller: viewModel.characterPoints1Controller,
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
      table: FoxyDataTable<BriefSkillLineAbilityEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.common.fields.entry,
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.skillLine.columns.access,
            width: 120,
            cell: (_, item) => Text(
              context.t.definition(
                SkillLineConstants.skillAcquireMethodOptions[item
                        .acquireMethod] ??
                    item.acquireMethod.toString(),
              ),
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.skillLine.columns.minimumSkillLevel,
            width: 140,
            cell: (_, item) => Text(item.minSkillLineRank.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.skillLine.columns.spell,
            cell: (_, item) => FoxyIconText(
              iconPath: item.textureFilename,
              name: item.displaySpellName,
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.common.fields.description,
            cell: (_, item) => Text(
              item.displaySpellDescription,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        onRowDoubleTap: (item) async {
          viewModel.selectedKey.value = item.key;
          if (!await _load(viewModel.selectedKey.value!)) return;
          if (!mounted) return;
          _showEditDialog(context);
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          viewModel.selectedKey.value = item.key;
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              if (!await _load(viewModel.selectedKey.value!)) return;
              if (!mounted) return;
              _showEditDialog(context);
            },
            onCopy: () => _copy(viewModel.selectedKey.value!),
            onDelete: () => _destroy(viewModel.selectedKey.value!),
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(SkillLineAbilityKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(SkillLineAbilityKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(SkillLineAbilityKey key) async {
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
        title: context.t.modules.skillLine.titles.addAssociationTrick,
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
        title: context.t.modules.skillLine.titles.editAssociation,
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
