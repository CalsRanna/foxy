import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_spell_custom_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_spell_custom_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class PlayerCreateInfoSpellCustomView extends StatefulWidget {
  final int? race;
  final int? playerClass;

  const PlayerCreateInfoSpellCustomView({
    super.key,
    this.race,
    this.playerClass,
  });

  @override
  State<PlayerCreateInfoSpellCustomView> createState() =>
      _PlayerCreateInfoSpellCustomViewState();
}

class _PlayerCreateInfoSpellCustomViewState
    extends State<PlayerCreateInfoSpellCustomView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<PlayerCreateInfoSpellCustomLinkedListViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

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
  void didUpdateWidget(covariant PlayerCreateInfoSpellCustomView oldWidget) {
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
    final spells = viewModel.items.value;
    return FoxyDataTable<BriefPlayerCreateInfoSpellCustomEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      pinnedRowCount: 1,
      rows: spells,
      columns: [
        FoxyTableColumn.fixed(
          label: '种族掩码',
          width: 120,
          cell: (_, item) => Text(item.raceMaskLabel),
        ),
        FoxyTableColumn.fixed(
          label: '职业掩码',
          width: 120,
          cell: (_, item) => Text(item.classMaskLabel),
        ),
        FoxyTableColumn.fixed(
          label: '法术',
          width: 120,
          cell: (_, item) => Text(item.spell.toString()),
        ),
        FoxyTableColumn.flex(
          label: '法术名称',
          cell: (_, item) => FoxyIconText(
            iconPath: item.textureFilename,
            name: item.spellName,
          ),
        ),
        FoxyTableColumn.flex(
          label: '备注',
          cell: (_, item) => Text(item.note.isEmpty ? '-' : item.note),
        ),
      ],
      onRowDoubleTap: (item) => _showEditDialog(item),
      onRowSecondaryTapDownWithDetails: (item, details) {
        FoxyContextMenu.showRecordActions(
          context: context,
          position: details.globalPosition,
          onEdit: () => _showEditDialog(item),
          onDelete: () => _destroy(item.key),
          busy: viewModel.submitting.value,
        );
      },
    );
  }

  Future<void> _destroy(PlayerCreateInfoSpellCustomKey key) async {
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

  Future<bool> _load(PlayerCreateInfoSpellCustomKey key) async {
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
    _showDialog(isEditing: false);
  }

  void _showDialog({required bool isEditing}) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: isEditing ? '编辑自定义法术' : '新增自定义法术',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: isEditing,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxyTheme.spacingMd,
          children: [
            Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '种族掩码',
                    child: FoxyFlagPicker(
                      controller: viewModel.raceMaskController,
                      flags:
                          PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
                      title: '种族掩码',
                      placeholder: 'racemask',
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
                      placeholder: 'classmask',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '法术',
                    child: FoxyEntityPicker(
                      placeholder: 'Spell',
                      controller: viewModel.spellController,
                      delegate: SpellEntityPickerDelegates.spell,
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
                    label: '备注',
                    child: FoxyStringInput(
                      controller: viewModel.noteController,
                      placeholder: 'Note',
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                const Expanded(child: SizedBox()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showEditDialog(
    BriefPlayerCreateInfoSpellCustomEntity item,
  ) async {
    if (!await _load(item.key)) return;
    if (!mounted) return;
    _showDialog(isEditing: true);
  }
}
