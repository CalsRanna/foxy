import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_line_ability_entity.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/skill_line_ability_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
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
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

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
                label: '技能线',
                child: FoxyNumberInput<int>(
                  controller: viewModel.skillLineController,
                  placeholder: 'SkillLine',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '法术',
                child: FoxyEntityPicker(
                  delegate: SpellEntityPickerDelegates.spell,
                  controller: viewModel.spellController,
                  placeholder: 'Spell',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '获得方式',
                child: FoxyEnumPicker<int>(
                  title: '获得方式',
                  controller: viewModel.acquireMethodController,
                  options: SkillLineConstants.skillAcquireMethodOptions,
                  placeholder: 'AcquireMethod',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '最低技能等级',
                child: FoxyNumberInput<int>(
                  placeholder: 'MinSkillLineRank',
                  controller: viewModel.minSkillLineRankController,
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '取代法术',
                child: FoxyEntityPicker(
                  delegate: SpellEntityPickerDelegates.spell,
                  controller: viewModel.supercededBySpellController,
                  placeholder: 'SupercededBySpell',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '种族掩码',
                child: FoxyFlagPicker(
                  controller: viewModel.raceMaskController,
                  flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                  title: '种族掩码',
                  placeholder: 'RaceMask',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '职业掩码',
                child: FoxyFlagPicker(
                  controller: viewModel.classMaskController,
                  flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
                  title: '职业掩码',
                  placeholder: 'ClassMask',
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
                label: '排除种族',
                child: FoxyFlagPicker(
                  controller: viewModel.excludeRaceController,
                  flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                  title: '排除种族',
                  placeholder: 'ExcludeRace',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '排除职业',
                child: FoxyFlagPicker(
                  controller: viewModel.excludeClassController,
                  flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
                  title: '排除职业',
                  placeholder: 'ExcludeClass',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
        FoxyDialog.sectionTitle(context, '等级上限与点数'),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '变绿技能等级',
                child: FoxyNumberInput<int>(
                  placeholder: 'TrivialSkillLineRankLow',
                  controller: viewModel.trivialSkillLineRankLowController,
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '变灰技能等级',
                child: FoxyNumberInput<int>(
                  placeholder: 'TrivialSkillLineRankHigh',
                  controller: viewModel.trivialSkillLineRankHighController,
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
                label: '角色点数 0',
                child: FoxyNumberInput<int>(
                  placeholder: 'CharacterPoints0',
                  controller: viewModel.characterPoints0Controller,
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '角色点数 1',
                child: FoxyNumberInput<int>(
                  placeholder: 'CharacterPoints1',
                  controller: viewModel.characterPoints1Controller,
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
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
        pinnedRowCount: 1,
        rows: items,
        columns: [
          FoxyTableColumn.fixed(
            label: '编号',
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '获得方式',
            width: 120,
            cell: (_, item) => Text(
              SkillLineConstants.skillAcquireMethodOptions[item
                      .acquireMethod] ??
                  item.acquireMethod.toString(),
            ),
          ),
          FoxyTableColumn.fixed(
            label: '最低技能等级',
            width: 140,
            cell: (_, item) => Text(item.minSkillLineRank.toString()),
          ),
          FoxyTableColumn.flex(
            label: '法术',
            cell: (_, item) => FoxyIconText(
              iconPath: item.textureFilename,
              name: item.displaySpellName,
            ),
          ),
          FoxyTableColumn.flex(
            label: '描述',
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

  Future<void> _copy(SkillLineAbilityKey key) async {
    final confirmed = await DialogUtil.instance.confirmCopy();
    if (!confirmed) return;
    try {
      await viewModel.copy(key);
      if (!mounted) return;
      DialogUtil.instance.success('复制成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('复制失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _destroy(SkillLineAbilityKey key) async {
    final confirmed = await DialogUtil.instance.confirmDelete();
    if (!confirmed) return;
    try {
      await viewModel.destroy(key);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<bool> _load(SkillLineAbilityKey key) async {
    try {
      await viewModel.edit(key);
      return true;
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
      }
      return false;
    }
  }

  Future<void> _showCreateDialog() async {
    try {
      await viewModel.create();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('创建失败：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '新增关联法术',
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
        title: '编辑关联法术',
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
