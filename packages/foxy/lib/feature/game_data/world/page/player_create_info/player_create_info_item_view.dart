import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_item_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_item_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class PlayerCreateInfoItemView extends StatefulWidget {
  final int? race;
  final int? playerClass;

  const PlayerCreateInfoItemView({super.key, this.race, this.playerClass});

  @override
  State<PlayerCreateInfoItemView> createState() =>
      _PlayerCreateInfoItemViewState();
}

class _PlayerCreateInfoItemViewState extends State<PlayerCreateInfoItemView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<PlayerCreateInfoItemLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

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
  void didUpdateWidget(covariant PlayerCreateInfoItemView oldWidget) {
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
    final items = viewModel.items.value;
    return FoxyDataTable<BriefPlayerCreateInfoItemEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      rows: items,
      columns: [
        FoxyTableColumn.fixed(
          label: context.t.modules.playerCreateInfo.columns.race,
          width: 120,
          cell: (_, item) => Text(context.t.definition(item.raceLabel)),
        ),
        FoxyTableColumn.fixed(
          label: context.t.modules.playerCreateInfo.columns.labelClass,
          width: 120,
          cell: (_, item) => Text(context.t.definition(item.classLabel)),
        ),
        FoxyTableColumn.fixed(
          label: context.t.modules.playerCreateInfo.columns.itemId,
          width: 120,
          cell: (_, item) => Text(item.itemId.toString()),
        ),
        FoxyTableColumn.flex(
          label: context.t.modules.playerCreateInfo.columns.itemName,
          cell: (context, item) => FoxyIconText(
            iconPath: item.itemIcon,
            name: item.displayName,
            nameColor: FoxyTheme.itemQualityColorOf(context, item.itemQuality),
          ),
        ),
        FoxyTableColumn.fixed(
          label: context.t.modules.playerCreateInfo.columns.count,
          width: 120,
          cell: (_, item) => Text(item.amount.toString()),
        ),
        FoxyTableColumn.flex(
          label: context.t.modules.playerCreateInfo.columns.comment,
          cell: (_, item) => Text(item.note),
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

  Future<void> _destroy(PlayerCreateInfoItemKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(PlayerCreateInfoItemKey key) async {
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
    _showDialog(isEditing: false);
  }

  void _showDialog({required bool isEditing}) {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: isEditing
            ? context.t.modules.playerCreateInfo.titles.editStartItem
            : context.t.modules.playerCreateInfo.titles.addStartItem,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
          editing: isEditing,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormRow.dialog(
              children: [
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.race,
                  child: FoxyEnumPicker<int>(
                    title: context.t.modules.playerCreateInfo.fields.race,
                    controller: viewModel.raceController,
                    options:
                        PlayerCreateInfoConstants.playerCreateItemRaceOptions,
                    placeholder: 'race',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.labelClass,
                  child: FoxyEnumPicker<int>(
                    title: context.t.modules.playerCreateInfo.fields.labelClass,
                    controller: viewModel.classController,
                    options:
                        PlayerCreateInfoConstants.playerCreateItemClassOptions,
                    placeholder: 'class',
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.itemid,
                  child: FoxyEntityPicker(
                    placeholder: 'itemid',
                    controller: viewModel.itemIdController,
                    delegate: ItemEntityPickerDelegates.itemTemplate,
                  ),
                ),
              ],
            ),
            FoxyFormRow.dialog(
              children: [
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.amount,
                  child: FoxyNumberInput<int>(
                    placeholder: 'amount',
                    controller: viewModel.amountController,
                  ),
                ),
                FoxyFormItem(
                  label: context.t.modules.playerCreateInfo.fields.note,
                  child: FoxyStringInput(
                    controller: viewModel.noteController,
                    placeholder: 'Note',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showEditDialog(BriefPlayerCreateInfoItemEntity item) async {
    if (!await _load(item.key)) return;
    if (!mounted) return;
    _showDialog(isEditing: true);
  }
}
