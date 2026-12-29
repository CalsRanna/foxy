import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_action_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_action_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class PlayerCreateInfoActionView extends StatefulWidget {
  final int? race;
  final int? playerClass;
  const PlayerCreateInfoActionView({super.key, this.race, this.playerClass});

  @override
  State<PlayerCreateInfoActionView> createState() =>
      _PlayerCreateInfoActionViewState();
}

class _PlayerCreateInfoActionViewState extends State<PlayerCreateInfoActionView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<PlayerCreateInfoActionLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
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
  }

  @override
  void didUpdateWidget(covariant PlayerCreateInfoActionView oldWidget) {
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

  Widget _buildActionInput() {
    return switch (viewModel.actionType.value) {
      0 => FoxyEntityPicker(
        controller: viewModel.actionController,
        delegate: SpellEntityPickerDelegates.spell,
        placeholder: 'action',
      ),
      128 => FoxyEntityPicker(
        controller: viewModel.actionController,
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'action',
      ),
      _ => FoxyNumberInput<int>(
        placeholder: 'action',
        controller: viewModel.actionController,
      ),
    };
  }

  Widget _buildDialog(BuildContext dialogContext, {required bool isEditing}) {
    return FoxyFormDialog(
      tableName: viewModel.formTableName,
      title: isEditing
          ? context.t.modules.playerCreateInfo.titles.editActions
          : context.t.modules.playerCreateInfo.titles.addAction,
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
                  options: PlayerCreateInfoConstants.playerRaceOptions,
                  placeholder: 'race',
                ),
              ),
              FoxyFormItem(
                label: context.t.modules.playerCreateInfo.fields.labelClass,
                child: FoxyEnumPicker<int>(
                  title: context.t.modules.playerCreateInfo.fields.labelClass,
                  controller: viewModel.classController,
                  options: PlayerCreateInfoConstants.playerClassOptions,
                  placeholder: 'class',
                ),
              ),
              FoxyFormItem(
                label: context.t.modules.playerCreateInfo.fields.button,
                child: FoxyNumberInput<int>(
                  placeholder: 'button',
                  controller: viewModel.buttonController,
                ),
              ),
            ],
          ),
          FoxyFormRow.dialog(
            children: [
              FoxyFormItem(
                label: context.t.modules.playerCreateInfo.fields.type,
                child: FoxyEnumPicker<int>(
                  title: context.t.modules.playerCreateInfo.fields.type,
                  controller: viewModel.typeController,
                  options:
                      PlayerCreateInfoConstants.playerActionButtonTypeOptions,
                  placeholder: 'type',
                ),
              ),
              FoxyFormItem(
                label: context.t.modules.playerCreateInfo.fields.actions,
                child: SignalBuilder(builder: (_) => _buildActionInput()),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTable() {
    final actions = viewModel.items.value;

    return FoxyDataTable<BriefPlayerCreateInfoActionEntity>(
      queryVersion: viewModel.queryVersion.value,
      loading: viewModel.loading.value,
      rows: actions,
      columns: [
        FoxyTableColumn.fixed(
          label: context.t.modules.playerCreateInfo.columns.button,
          width: 120,
          cell: (_, item) => Text(item.button.toString()),
        ),
        FoxyTableColumn.flex(
          label: context.t.modules.playerCreateInfo.columns.type,
          cell: (_, item) => Text(context.t.definition(item.typeLabel)),
        ),
        FoxyTableColumn.flex(
          label: context.t.modules.playerCreateInfo.columns.actions,
          cell: (_, item) => Text(item.actionLabel),
        ),
      ],
      onRowDoubleTap: (item) async {
        if (!await _load(item.key)) return;
        if (!mounted) return;
        _showDialog(isEditing: true);
      },
      onRowSecondaryTapDownWithDetails: (item, details) {
        FoxyContextMenu.showRecordActions(
          context: context,
          position: details.globalPosition,
          onEdit: () async {
            if (!await _load(item.key)) return;
            if (!mounted) return;
            _showDialog(isEditing: true);
          },
          onDelete: () => _destroy(item.key),
          busy: viewModel.submitting.value,
        );
      },
    );
  }

  Future<void> _destroy(PlayerCreateInfoActionKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(PlayerCreateInfoActionKey key) async {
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
      builder: (dialogContext) =>
          _buildDialog(dialogContext, isEditing: isEditing),
    );
  }
}
