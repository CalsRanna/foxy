import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_formation_entity.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_formation_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals_flutter/signals_flutter.dart';

class CreatureFormationView extends StatefulWidget {
  final int guid;

  const CreatureFormationView({super.key, required this.guid});

  @override
  State<CreatureFormationView> createState() => _CreatureFormationViewState();
}

class _CreatureFormationViewState extends State<CreatureFormationView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureFormationLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) => SignalBuilder(
    builder: (_) {
      if (viewModel.refreshError.value != null) {
        return Center(
          child: ShadButton.outline(
            onPressed: viewModel.refresh,
            child: const Text('重新加载'),
          ),
        );
      }
      return _buildTable(viewModel.members.value);
    },
  );

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    viewModel.initSignals(widget.guid);
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingLg,
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '队长实例',
                child: FoxyEntityPicker(
                  delegate: CreatureEntityPickerDelegates.formationLeader,
                  controller: viewModel.leaderGuidController,
                  placeholder: 'leaderGUID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '成员实例',
                child: FoxyEntityPicker(
                  delegate: CreatureEntityPickerDelegates.creature,
                  controller: viewModel.memberGuidController,
                  placeholder: 'memberGUID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '编队行为',
                child: FoxyFlagPicker(
                  controller: viewModel.groupAIController,
                  flags: CreatureFlags.formationOptions,
                  title: '编队行为',
                  placeholder: 'groupAI',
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
                label: '跟随距离',
                child: FoxyNumberInput<double>(
                  controller: viewModel.distController,
                  placeholder: 'dist',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '角度（°）',
                child: FoxyNumberInput<double>(
                  controller: viewModel.angleController,
                  placeholder: 'angle',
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
                label: '折返点 1',
                child: FoxyNumberInput<int>(
                  controller: viewModel.point1Controller,
                  placeholder: 'point_1',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '折返点 2',
                child: FoxyNumberInput<int>(
                  controller: viewModel.point2Controller,
                  placeholder: 'point_2',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildTable(List<CreatureFormationRow> members) {
    final first = members.firstOrNull?.member;
    final leaderGuid = first?.leaderGuid ?? widget.guid;
    final page = viewModel.page.value;
    final size = viewModel.pageSize;
    final busy = viewModel.submitting.value || viewModel.loading.value;
    return FoxyTableSection(
      card: false,
      createEnabled: !busy,
      onCreate: () => _openEditor(
        CreatureFormationEntity(
          leaderGuid: leaderGuid,
          memberGuid: first?.isLeader == true ? 0 : leaderGuid,
        ),
      ),
      page: page,
      pageSize: size,
      total: members.length,
      onPageChange: (page) => viewModel.page.value = page,
      table: FoxyDataTable<CreatureFormationRow>(
        pinnedRowCount: 1,
        queryVersion: page,
        loading: viewModel.loading.value,
        rows: members.skip((page - 1) * size).take(size).toList(),
        columns: [
          FoxyTableColumn.fixed(
            label: 'GUID',
            width: 120,
            cell: (_, row) => Text(row.member.memberGuid.toString()),
          ),
          FoxyTableColumn.flex(
            label: '模板名称',
            cell: (_, row) =>
                Text(row.templateName.isEmpty ? '-' : row.templateName),
          ),
          FoxyTableColumn.fixed(
            label: '跟随距离',
            width: 120,
            cell: (_, row) => Text(row.member.dist.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '角度',
            width: 120,
            cell: (_, row) => Text(row.member.angle.toString()),
          ),
          FoxyTableColumn.flex(
            label: '编队行为',
            cell: (_, row) => Text(row.member.groupAI.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '折返点 1',
            width: 120,
            cell: (_, row) => Text(row.member.point1.toString()),
          ),
          FoxyTableColumn.fixed(
            label: '折返点 2',
            width: 120,
            cell: (_, row) => Text(row.member.point2.toString()),
          ),
        ],
        onRowDoubleTap: (row) => _openEditor(row.member, editing: true),
        onRowSecondaryTapDownWithDetails: (row, details) {
          final color = FoxyTheme.colorsOf(context).destructive;
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            busy: busy,
            onEdit: () => _openEditor(row.member, editing: true),
            extraItems: [
              ShadContextMenuItem(
                enabled: !busy,
                leading: Icon(
                  LucideIcons.trash,
                  size: FoxyTheme.iconSizeMd,
                  color: color,
                ),
                onPressed: () => _remove(row.member),
                child: Text(
                  row.member.isLeader ? '解散编队' : '移出成员',
                  style: TextStyle(color: color),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _openEditor(CreatureFormationEntity row, {bool editing = false}) {
    if (viewModel.submitting.value || viewModel.loading.value) return;
    viewModel.prepare(row);
    DialogUtil.show<void>(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: editing ? '编辑生物编队' : '新增生物编队',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: () => viewModel.persist(row, editing: editing),
          editing: editing,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  Future<void> _remove(CreatureFormationEntity row) async {
    final action = row.isLeader ? '解散编队' : '移出成员';
    // Explain whether the whole formation or only one membership is removed.
    // ignore: foxy_lint/table_standard_confirm_copy
    final confirmed = await DialogUtil.instance.confirm(
      context: context,
      title: action,
      description: row.isLeader
          ? '确定要解散队长 #${row.leaderGuid} 的编队吗？将移除整队的编队关系，不会删除生物实例。'
          : '确定要将 #${row.memberGuid} 移出编队吗？不会删除生物实例。',
      confirmText: action,
      destructive: true,
    );
    if (!mounted || !confirmed) return;
    try {
      if (row.isLeader) {
        await viewModel.disband(row);
      } else {
        await viewModel.remove(row);
      }
      if (mounted) DialogUtil.instance.success('$action成功');
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.error('$action失败：${FoxyExceptions.message(error)}');
      }
    }
  }
}
