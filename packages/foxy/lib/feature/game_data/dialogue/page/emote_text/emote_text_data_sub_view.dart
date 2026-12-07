import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_data_entity.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_data_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Embedded `dbc_emotes_text_data` editor tab inside [EmoteTextDetailPage].
///
/// Every `dbc_emotes_text_data` row in the database is exclusively owned by a
/// single `dbc_emotes_text` slot (`EmoteText0`..`EmoteText15`), so editing and
/// creating slot texts lives directly under the owning emote text.
class EmoteTextDataSubView extends StatefulWidget {
  final EmoteTextDetailViewModel emoteTextViewModel;

  const EmoteTextDataSubView({super.key, required this.emoteTextViewModel});

  @override
  State<EmoteTextDataSubView> createState() => _EmoteTextDataSubViewState();
}

class _EmoteTextDataDialogForm extends StatelessWidget {
  final EmoteTextDataDetailViewModel viewModel;

  const _EmoteTextDataDialogForm({required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: FoxySpacing.sm,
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
  void dispose() {
    _loadToken++;
    _entitySubscription?.call();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _entitySubscription = widget.emoteTextViewModel.entity.subscribe((_) {
      _refresh();
    });
    _refresh();
  }

  Future<void> _clearSlot(_EmoteTextSlotRow row) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认删除',
      description: '确定要删除这条记录吗？此操作不可撤销。',
      confirmText: '删除',
      destructive: true,
    );
    if (!confirmed) return;
    _submitting.value = true;
    try {
      widget.emoteTextViewModel.setSlotId(row.slotIndex, 0);
      await widget.emoteTextViewModel.persist();
      if (row.data != null) {
        await widget.emoteTextViewModel.destroySlotData(row.dataId);
      }
      if (!mounted) return;
      DialogUtil.instance.success('删除成功');
      await _refresh();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) _submitting.value = false;
    }
  }

  Future<void> _openSlotDialog(_EmoteTextSlotRow row) async {
    final detailViewModel = GetIt.instance.get<EmoteTextDataDetailViewModel>();
    final isNew = row.dataId <= 0 || row.data == null;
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
            await detailViewModel.persist();
            final savedId = detailViewModel.persistedKey.value;
            if (savedId != null && savedId != row.dataId) {
              widget.emoteTextViewModel.setSlotId(row.slotIndex, savedId);
              await widget.emoteTextViewModel.persist();
            }
            await _refresh();
          },
        ),
        child: _EmoteTextDataDialogForm(viewModel: detailViewModel),
      ),
    );
    detailViewModel.dispose();
  }

  Future<void> _refresh() async {
    final token = ++_loadToken;
    final slotIds = widget.emoteTextViewModel.slotIds;
    _loading.value = true;
    try {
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
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    } finally {
      if (token == _loadToken && mounted) _loading.value = false;
    }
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
