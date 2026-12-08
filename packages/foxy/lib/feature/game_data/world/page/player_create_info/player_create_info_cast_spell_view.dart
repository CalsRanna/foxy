import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_cast_spell_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_cast_spell_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_nullable_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class PlayerCreateInfoCastSpellView extends StatefulWidget {
  final int? race;
  final int? playerClass;

  const PlayerCreateInfoCastSpellView({super.key, this.race, this.playerClass});

  @override
  State<PlayerCreateInfoCastSpellView> createState() =>
      _PlayerCreateInfoCastSpellViewState();
}

class _PlayerCreateInfoCastSpellViewState
    extends State<PlayerCreateInfoCastSpellView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<PlayerCreateInfoCastSpellLinkedListViewModel>();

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
  void didUpdateWidget(covariant PlayerCreateInfoCastSpellView oldWidget) {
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
    return FoxyDataTable<BriefPlayerCreateInfoCastSpellEntity>(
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
          label: '法术',
          width: 120,
          cell: (_, row) => Text(row.spell.toString()),
        ),
        FoxyTableColumn.flex(
          label: '法术名称',
          cell: (_, row) =>
              FoxyIconText(iconPath: row.textureFilename, name: row.spellName),
        ),
        FoxyTableColumn.flex(
          label: '备注',
          cell: (_, row) {
            final note = row.note;
            return Text(note == null || note.isEmpty ? '-' : note);
          },
        ),
      ],
      onRowDoubleTap: (row) async {
        if (!await _load(row.key)) return;
        if (!mounted) return;
        _showDialog('编辑登录施法');
      },
      onRowSecondaryTapDownWithDetails: (row, details) {
        FoxyContextMenu.showRecordActions(
          context: context,
          position: details.globalPosition,
          onEdit: () async {
            if (!await _load(row.key)) return;
            if (!mounted) return;
            _showDialog('编辑登录施法');
          },
          onDelete: () => _destroy(row.key),
          busy: viewModel.submitting.value,
        );
      },
    );
  }

  Future<void> _destroy(PlayerCreateInfoCastSpellKey key) async {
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

  Future<bool> _load(PlayerCreateInfoCastSpellKey key) async {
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
    if (mounted) _showDialog('新增登录施法');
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
                    label: '法术',
                    child: FoxyEntityPicker(
                      controller: viewModel.spellController,
                      delegate: SpellEntityPickerDelegates.spell,
                      placeholder: 'spell',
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
                    child: FoxyNullableStringInput(
                      controller: viewModel.noteController,
                      placeholder: 'note',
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
}
