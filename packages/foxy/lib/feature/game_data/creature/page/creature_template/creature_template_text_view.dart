import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_text_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Creature text sub-tab (`creature_text`).
class CreatureTemplateTextView extends StatefulWidget {
  final int creatureId;

  const CreatureTemplateTextView({super.key, required this.creatureId});

  @override
  State<CreatureTemplateTextView> createState() =>
      _CreatureTemplateTextViewState();
}

class _CreatureTemplateTextViewState extends State<CreatureTemplateTextView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureTextLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (_) => _buildTable());
  }

  @override
  void didUpdateWidget(covariant CreatureTemplateTextView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.creatureId != widget.creatureId) {
      viewModel.setLinkKey(widget.creatureId);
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
    viewModel.initSignals(linkKey: widget.creatureId);
  }

  Widget _buildDialogForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.creatureId,
              child: FoxyNumberInput<int>(
                controller: viewModel.creatureIdController,
                placeholder: 'CreatureID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.textGroupId,
              child: FoxyNumberInput<int>(
                controller: viewModel.groupIdController,
                placeholder: 'GroupID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureText.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.type,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.creatureTemplate.fields.type,
                controller: viewModel.typeController,
                options: CreatureTextConstants.chatTypes,
                placeholder: 'Type',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.language,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.creatureTemplate.fields.language,
                controller: viewModel.languageController,
                options: GossipMenuOptionConstants.npcTextLanguages,
                placeholder: 'Language',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.textProbability,
              child: FoxyNumberInput<double>(
                controller: viewModel.probabilityController,
                placeholder: 'Probability',
              ),
            ),
          ],
        ),
        FoxyDialog.sectionTitle(
          context,
          context.t.modules.creatureTemplate.textAndPresentation,
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.text,
              fieldKey: 'Text',
              child: SignalBuilder(
                builder: (_) {
                  final selected = viewModel.selectedKey.value;
                  return FoxyLocalePicker(
                    entry: selected?.creatureId,
                    ownerKey: selected,
                    controller: viewModel.textController,
                    delegate: CreatureLocalePickerDelegates.creatureTextText,
                    placeholder: 'Text',
                    title: context.t.modules.creatureTemplate.fields.text,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.broadcastTextId,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.broadcastText,
                controller: viewModel.broadcastTextIdController,
                placeholder: 'BroadcastTextId',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.emote,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.dbcEmote,
                controller: viewModel.emoteController,
                placeholder: 'Emote',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.textRange,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.creatureTemplate.fields.textRange,
                controller: viewModel.textRangeController,
                options: CreatureTextConstants.textRanges,
                placeholder: 'TextRange',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.duration,
              child: FoxyNumberInput<int>(
                controller: viewModel.durationController,
                placeholder: 'Duration',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.sound,
              child: FoxyNumberInput<int>(
                controller: viewModel.soundController,
                placeholder: 'Sound',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.creatureTemplate.fields.comment,
              child: FoxyStringInput(
                controller: viewModel.commentController,
                placeholder: 'comment',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable() {
    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefCreatureTextEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: viewModel.items.value,
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.groupId,
            width: 120,
            cell: (_, item) => Text(item.groupId.toString()),
          ),
          FoxyTableColumn.fixed(
            label: 'ID',
            width: 120,
            cell: (_, item) => Text(item.id.toString()),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.chatType,
            width: 140,
            cell: (context, item) => Text(
              context.t.resolveOr(
                CreatureTextConstants.chatTypes[item.type],
                item.type.toString(),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.chance,
            width: 120,
            cell: (_, item) => Text(item.probability.toString()),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.creatureTemplate.columns.lineText,
            cell: (_, item) => Text(
              item.displayText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.creatureTemplate.columns.comment,
            width: 180,
            cell: (_, item) => Text(
              item.comment,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
        onRowDoubleTap: (item) async {
          viewModel.selectedKey.value = item.key;
          if (!await _load(item.key)) return;
          if (!mounted) return;
          _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = item.key;
              if (!await _load(item.key)) return;
              if (!mounted) return;
              _showEditDialog();
            },
            onCopy: () {
              viewModel.selectedKey.value = item.key;
              _copy(item.key);
            },
            onDelete: () {
              viewModel.selectedKey.value = item.key;
              _destroy(item.key);
            },
            busy: viewModel.submitting.value,
          );
        },
      ),
    );
  }

  Future<void> _copy(CreatureTextKey key) =>
      DialogUtil.instance.copyRecord(context, () => viewModel.copy(key));

  Future<void> _destroy(CreatureTextKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(CreatureTextKey key) async {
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
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.creatureTemplate.titles.addCreatureText,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  void _showEditDialog() {
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.creatureTemplate.titles.editCreatureText,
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
