import 'package:flutter/material.dart';
import 'package:foxy/entity/player_create_info_entity.dart';
import 'package:foxy/entity/player_create_info_skill_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/player_create_info_skill_linked_list_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_form_dialog.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_flag_picker.dart';
import 'package:foxy/widget/table/foxy_shared_warning_banner.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) => SignalBuilder(
    builder: (_) {
      final hasSharedMask = viewModel.items.value.any(
        (row) =>
            FoxySharedWarningBanner.isSharedBitmask(row.raceMask) ||
            FoxySharedWarningBanner.isSharedBitmask(row.classMask),
      );
      final section = FoxyTableSection(
        card: false,
        onCreate: _showCreateDialog,
        createEnabled: widget.race != null && widget.playerClass != null,
        page: viewModel.page.value,
        total: viewModel.total.value,
        onPageChange: viewModel.paginate,
        table: _buildTable(),
      );
      if (!hasSharedMask) return section;
      return Column(
        spacing: FoxySpacing.sm,
        children: [
          const FoxySharedWarningBanner(
            message: '当前列表中包含跨种族或跨职业共享的初始技能（掩码为 0 或多选），修改将同时影响所有匹配的出生角色。',
          ),
          Expanded(child: section),
        ],
      );
    },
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
      pinnedRowCount: 1,
      rows: rows,
      columns: [
        FoxyTableColumn.flex(
          label: '种族掩码',
          cell: (_, row) => Text(row.raceMaskLabel),
        ),
        FoxyTableColumn.flex(
          label: '职业掩码',
          cell: (_, row) => Text(row.classMaskLabel),
        ),
        FoxyTableColumn.fixed(
          label: '技能',
          width: 120,
          cell: (_, row) => Text(row.skill.toString()),
        ),
        FoxyTableColumn.flex(
          label: '技能名称',
          cell: (_, row) => row.skill <= 0
              ? const Text('-')
              : FoxyIconText(
                  iconPath: row.textureFilename,
                  name: row.skillName,
                ),
        ),
        FoxyTableColumn.fixed(
          label: '阶数',
          width: 120,
          mono: true,
          cell: (_, row) => Text(row.rank.toString()),
        ),
        FoxyTableColumn.flex(
          label: '备注',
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

  Future<void> _destroy(PlayerCreateInfoSkillKey key) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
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

  Future<bool> _load(PlayerCreateInfoSkillKey key) async {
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
    _showDialog('新增技能');
  }

  void _showDialog(String title) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: title,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: viewModel.editingKey.value != null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxySpacing.md,
          children: [
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '种族掩码',
                    child: FoxyFlagPicker(
                      controller: viewModel.raceMaskController,
                      flags:
                          PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                      title: '种族掩码',
                      placeholder: 'raceMask',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '职业掩码',
                    child: FoxyFlagPicker(
                      controller: viewModel.classMaskController,
                      flags:
                          PlayerCreateInfoConstants.playerCreateClassMaskFlags,
                      title: '职业掩码',
                      placeholder: 'classMask',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '技能',
                    child: FoxyEntityPicker(
                      controller: viewModel.skillController,
                      delegate: FoxyEntityPickerDelegates.skillLine,
                      placeholder: 'skill',
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '阶数',
                    child: FoxyNumberInput<int>(
                      controller: viewModel.rankController,
                      placeholder: 'rank',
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
      ),
    );
  }

  Future<void> _showEditDialog(BriefPlayerCreateInfoSkillEntity entity) async {
    if (!await _load(entity.key)) return;
    if (!mounted) return;
    _showDialog('编辑技能');
  }
}
