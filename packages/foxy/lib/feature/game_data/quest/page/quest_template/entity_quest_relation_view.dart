import 'package:flutter/material.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/quest/model/entity_quest_relation.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/entity_quest_relation_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Reverse quest relation sub-tab (`*_queststarter` + `*_questender`) shown on
/// [CreatureTemplateDetailPage] and [GameObjectTemplateDetailPage].
class EntityQuestRelationView extends StatefulWidget {
  final int entityId;
  final bool isGameObject;

  const EntityQuestRelationView({
    super.key,
    required this.entityId,
    required this.isGameObject,
  });

  @override
  State<EntityQuestRelationView> createState() =>
      _EntityQuestRelationViewState();
}

class _EntityQuestRelationViewState extends State<EntityQuestRelationView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<EntityQuestRelationViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        return FoxyTableSection(
          card: false,
          onCreate: _showCreateDialog,
          createEnabled: widget.entityId > 0,
          page: viewModel.page.value,
          total: viewModel.total,
          onPageChange: viewModel.paginate,
          table: FoxyDataTable<EntityQuestRelation>(
            queryVersion: viewModel.queryVersion.value,
            loading: viewModel.loading.value,
            pinnedRowCount: 1,
            rows: viewModel.pageItems.value,
            columns: [
              FoxyTableColumn.fixed(
                label: '任务 ID',
                width: 120,
                cell: (_, row) => Text(row.questId.toString()),
              ),
              FoxyTableColumn.flex(
                label: '任务标题',
                cell: (_, row) => Text(
                  row.questTitle.isNotEmpty ? row.questTitle : '-',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              FoxyTableColumn.fixed(
                label: '关联方式',
                width: 140,
                cell: (_, row) => Text(row.roleLabel),
              ),
            ],
            onRowDoubleTap: (row) => _openQuest(row.questId),
            onRowSecondaryTapDownWithDetails: (row, details) {
              FoxyContextMenu.showRecordActions(
                context: context,
                position: details.globalPosition,
                onEdit: () => _openQuest(row.questId),
                onDelete: () => _remove(row),
                busy: viewModel.submitting.value,
              );
            },
          ),
        );
      },
    );
  }

  @override
  void didUpdateWidget(covariant EntityQuestRelationView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entityId != widget.entityId ||
        oldWidget.isGameObject != widget.isGameObject) {
      viewModel.initSignals(
        entityId: widget.entityId,
        isGameObject: widget.isGameObject,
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
    viewModel.initSignals(
      entityId: widget.entityId,
      isGameObject: widget.isGameObject,
    );
  }

  void _openQuest(int questId) {
    GetIt.instance.get<RouterFacade>().pushDetail(
      route: QuestTemplateDetailRoute(questTemplateKey: questId),
      menu: RouterMenu.questTemplate,
      onPopped: () {
        if (mounted) viewModel.refresh();
      },
    );
  }

  Future<void> _remove(EntityQuestRelation relation) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
    if (!confirmed) return;
    try {
      await viewModel.removeRelation(relation);
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    }
  }

  void _showCreateDialog() {
    viewModel.prepareCreate();
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: '新增任务关联',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.storeRelation,
        ),
        child: Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '任务',
                child: FoxyEntityPicker(
                  delegate: QuestEntityPickerDelegates.questTemplate,
                  controller: viewModel.questIdController,
                  placeholder: 'quest',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '关联方式',
                child: FoxyEnumPicker<int>(
                  title: '关联方式',
                  controller: viewModel.roleController,
                  options: EntityQuestRelationViewModel.roleOptions,
                  placeholder: 'role',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
      ),
    );
  }
}
