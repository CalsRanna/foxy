import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_data_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_data_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Embedded `dbc_emotes_text_data` editor tab inside [EmoteTextDetailPage].
///
/// Every `dbc_emotes_text_data` row in the database is exclusively owned by a
/// single `dbc_emotes_text` slot (`EmoteText0`..`EmoteText15`), so editing and
/// creating slot texts lives directly under the owning emote text.
class EmoteTextDataSubView extends StatefulWidget {
  final EmoteTextDetailViewModel emoteTextViewModel;
  final bool active;

  const EmoteTextDataSubView({
    super.key,
    required this.emoteTextViewModel,
    this.active = true,
  });

  @override
  State<EmoteTextDataSubView> createState() => _EmoteTextDataSubViewState();
}

class _EmoteTextDataDialogForm extends StatelessWidget {
  final EmoteTextDataDetailViewModel viewModel;

  const _EmoteTextDataDialogForm({required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: FoxyTheme.spacingSm,
      children: [
        Expanded(
          child: FoxyFormItem(
            label: '编号',
            child: FoxyNumberInput<int>(
              placeholder: 'ID',
              controller: viewModel.idController,
            ),
          ),
        ),
        Expanded(
          child: FoxyFormItem(
            label: '文本内容',
            child: SignalBuilder(
              builder: (_) => FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: viewModel.textLangZhCNController,
                title: '表情文本本地化',
                placeholder: 'Text_lang_zhCN',
                delegate: DialogueLocalePickerDelegates.dbcEmotesTextDataText,
                onSaved: viewModel.applyTextLocales,
              ),
            ),
          ),
        ),
        Expanded(
          child: FoxyFormItem(
            label: '语言标志',
            child: FoxyNumberInput<int>(
              placeholder: 'Text_lang_Flags',
              controller: viewModel.textLangFlagsController,
            ),
          ),
        ),
      ],
    );
  }
}

class _EmoteTextDataSubViewState extends State<EmoteTextDataSubView> {
  final _loading = signal(false);
  final _submitting = signal(false);
  final _rows = signal<List<_EmoteTextSlotRow>>(const []);
  final _queryVersion = signal(0);
  void Function()? _entitySubscription;
  int _loadToken = 0;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final rows = _rows.value;
        final nextEmpty = rows
            .where((row) => row.dataId <= 0 || row.data == null)
            .firstOrNull;
        return FoxyTableSection(
          card: false,
          onCreate: () {
            if (nextEmpty != null) _openSlotDialog(nextEmpty);
          },
          createEnabled: nextEmpty != null,
          page: 1,
          total: rows.length,
          onPageChange: (_) {},
          table: FoxyDataTable<_EmoteTextSlotRow>(
            queryVersion: _queryVersion.value,
            loading: _loading.value,
            pinnedRowCount: 1,
            rows: rows,
            columns: [
              FoxyTableColumn.fixed(
                label: '槽位',
                width: 140,
                cell: (_, row) => Text('EmoteText${row.slotIndex}'),
              ),
              FoxyTableColumn.fixed(
                label: '文本 ID',
                width: 120,
                cell: (_, row) =>
                    Text(row.dataId > 0 ? row.dataId.toString() : '-'),
              ),
              FoxyTableColumn.flex(
                label: '中文文本',
                cell: (_, row) {
                  final text = row.data?.textLangZhCN ?? '';
                  return Text(
                    text.isNotEmpty ? text : '-',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  );
                },
              ),
              FoxyTableColumn.flex(
                label: '英文文本',
                cell: (_, row) {
                  final text = row.data?.textLangEnUS ?? '';
                  return Text(
                    text.isNotEmpty ? text : '-',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  );
                },
              ),
            ],
            onRowDoubleTap: _openSlotDialog,
            onRowSecondaryTapDownWithDetails: (row, details) {
              FoxyContextMenu.showRecordActions(
                context: context,
                position: details.globalPosition,
                onEdit: () => _openSlotDialog(row),
                onDelete: row.dataId > 0 ? () => _clearSlot(row) : null,
                busy: _submitting.value,
              );
            },
          ),
        );
      },
    );
  }

  @override
  void didUpdateWidget(covariant EmoteTextDataSubView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.emoteTextViewModel != widget.emoteTextViewModel) {
      _subscribeEntity();
      if (widget.active) unawaited(_refresh());
    } else if (!oldWidget.active && widget.active) {
      unawaited(_refresh());
    }
  }

  @override
  void dispose() {
    _loadToken++;
    _entitySubscription?.call();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _subscribeEntity();
    if (widget.active) unawaited(_refresh());
  }

  Future<void> _clearSlot(_EmoteTextSlotRow row) async {
    if (_hasUnsavedMainChanges()) {
      DialogUtil.instance.error('基本信息存在未保存修改，请先保存或还原后再清空槽位。');
      return;
    }
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    if (_hasUnsavedMainChanges()) {
      DialogUtil.instance.error('基本信息存在未保存修改，请先保存或还原后再清空槽位。');
      return;
    }
    _submitting.value = true;
    final previousSlotId = row.dataId;
    var parentPersisted = false;
    try {
      widget.emoteTextViewModel.setSlotId(row.slotIndex, 0);
      await widget.emoteTextViewModel.persist();
      parentPersisted = true;
      if (row.data != null) {
        await widget.emoteTextViewModel.destroySlotData(row.dataId);
      }
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
      await _refresh();
    } catch (error) {
      if (!parentPersisted && !widget.emoteTextViewModel.isDisposed) {
        widget.emoteTextViewModel.setSlotId(row.slotIndex, previousSlotId);
      }
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) _submitting.value = false;
    }
  }

  bool _hasUnsavedMainChanges() {
    final vm = widget.emoteTextViewModel;
    if (vm.hasUnsavedChanges) return true;
    final saved = vm.entity.peek();
    if (saved == null) return false;
    try {
      return vm.idController.collect() != saved.id ||
          vm.nameController.collect() != saved.name ||
          vm.emoteIdController.collect() != saved.emoteId ||
          !_slotIdsMatchEntity(vm.slotIds, saved);
    } on FormatException {
      return true;
    }
  }

  Future<void> _openSlotDialog(_EmoteTextSlotRow row) async {
    final isNew = row.dataId <= 0 || row.data == null;
    if (isNew && _hasUnsavedMainChanges()) {
      DialogUtil.instance.error('基本信息存在未保存修改，请先保存或还原后再新增槽位文本。');
      return;
    }
    final detailViewModel = GetIt.instance.get<EmoteTextDataDetailViewModel>();
    try {
      await detailViewModel.initSignals(key: isNew ? null : row.dataId);
    } catch (error) {
      detailViewModel.dispose();
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
      return;
    }
    if (!mounted) {
      detailViewModel.dispose();
      return;
    }

    await DialogUtil.show<void>(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        title: isNew
            ? '新建 EmoteText${row.slotIndex} 文本'
            : '编辑 EmoteText${row.slotIndex} 文本',
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: detailViewModel.submitting,
          editing: !isNew,
          onSubmit: () async {
            final candidateId = detailViewModel.idController.collect();
            final needsParentBind = isNew || candidateId != row.dataId;
            if (needsParentBind) {
              if (_hasUnsavedMainChanges()) {
                throw const ValidationException(
                  'cannot update emote text slot while main form has unsaved changes',
                );
              }
              if (widget.emoteTextViewModel.submitting.peek()) {
                throw const BusyException(
                  'parent emote text save is already in progress',
                );
              }
            }
            await detailViewModel.persist();
            final savedId = detailViewModel.persistedKey.value;
            if (savedId != null && savedId != row.dataId) {
              final previousSlotId = row.dataId;
              widget.emoteTextViewModel.setSlotId(row.slotIndex, savedId);
              try {
                await widget.emoteTextViewModel.persist();
              } catch (_) {
                if (!widget.emoteTextViewModel.isDisposed) {
                  widget.emoteTextViewModel.setSlotId(
                    row.slotIndex,
                    previousSlotId,
                  );
                }
                rethrow;
              }
            }
            if (mounted) await _refresh();
          },
        ),
        child: _EmoteTextDataDialogForm(viewModel: detailViewModel),
      ),
    );
    detailViewModel.dispose();
  }

  Future<void> _refresh() async {
    final token = ++_loadToken;
    _loading.value = true;
    try {
      final slotIds = widget.emoteTextViewModel.slotIds;
      final dataById = await widget.emoteTextViewModel.loadSlotDatas();
      if (token != _loadToken || !mounted) return;
      _rows.value = [
        for (var i = 0; i < slotIds.length; i++)
          _EmoteTextSlotRow(
            slotIndex: i,
            dataId: slotIds[i],
            data: dataById[slotIds[i]],
          ),
      ];
      _queryVersion.value++;
    } catch (error) {
      if (token != _loadToken || !mounted) return;
      _showRefreshError('加载失败：${FoxyExceptions.message(error)}');
    } finally {
      if (token == _loadToken && mounted) _loading.value = false;
    }
  }

  void _showRefreshError(String message) {
    final binding = WidgetsBinding.instance;
    binding.addPostFrameCallback((_) {
      if (mounted) DialogUtil.instance.error(message);
    });
    binding.ensureVisualUpdate();
  }

  bool _slotIdsMatchEntity(List<int> slotIds, EmoteTextEntity entity) {
    final savedSlotIds = [
      entity.emoteText0,
      entity.emoteText1,
      entity.emoteText2,
      entity.emoteText3,
      entity.emoteText4,
      entity.emoteText5,
      entity.emoteText6,
      entity.emoteText7,
      entity.emoteText8,
      entity.emoteText9,
      entity.emoteText10,
      entity.emoteText11,
      entity.emoteText12,
      entity.emoteText13,
      entity.emoteText14,
      entity.emoteText15,
    ];
    if (slotIds.length != savedSlotIds.length) return false;
    for (var i = 0; i < slotIds.length; i++) {
      if (slotIds[i] != savedSlotIds[i]) return false;
    }
    return true;
  }

  void _subscribeEntity() {
    _entitySubscription?.call();
    var initial = true;
    _entitySubscription = widget.emoteTextViewModel.entity.subscribe((_) {
      if (initial) {
        initial = false;
        return;
      }
      if (widget.active) unawaited(_refresh());
    });
  }
}

final class _EmoteTextSlotRow {
  final int slotIndex;
  final int dataId;
  final EmoteTextDataEntity? data;

  const _EmoteTextSlotRow({
    required this.slotIndex,
    required this.dataId,
    required this.data,
  });
}
