import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/view_model/game_object_loot_template_linked_list_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class GameObjectLootTemplateView extends StatefulWidget {
  final int linkKey;

  const GameObjectLootTemplateView({super.key, required this.linkKey});

  @override
  State<GameObjectLootTemplateView> createState() =>
      _GameObjectLootTemplateViewState();
}

class _GameObjectLootTemplateViewState extends State<GameObjectLootTemplateView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<GameObjectLootTemplateLinkedListViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: _buildContent);
  }

  @override
  void didUpdateWidget(covariant GameObjectLootTemplateView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.linkKey != widget.linkKey && widget.linkKey > 0) {
      viewModel.setLinkKey(widget.linkKey);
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
    if (widget.linkKey > 0) {
      viewModel.initSignals(linkKey: widget.linkKey);
    }
  }

  Widget _buildContent(BuildContext context) {
    final items = viewModel.items.value;

    return FoxyTableSection(
      card: false,
      onCreate: _showCreateDialog,
      page: viewModel.page.value,
      total: viewModel.total.value,
      onPageChange: viewModel.paginate,
      table: FoxyDataTable<BriefGameObjectLootTemplateEntity>(
        queryVersion: viewModel.queryVersion.value,
        loading: viewModel.loading.value,
        rows: items,
        onRowDoubleTap: (item) async {
          viewModel.selectedKey.value = item.key;
          await _showEditDialog();
        },
        onRowSecondaryTapDownWithDetails: (item, details) {
          FoxyContextMenu.showRecordActions(
            context: context,
            position: details.globalPosition,
            onEdit: () async {
              viewModel.selectedKey.value = item.key;
              await _showEditDialog();
            },
            onDelete: () => _destroy(item.key),
            busy: viewModel.submitting.value,
          );
        },
        columns: [
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObjectTemplate.columns.itemId,
            width: 120,
            cell: (_, item) => Text(
              item.reference != 0 ? '${item.item} (R)' : item.item.toString(),
            ),
          ),
          FoxyTableColumn.flex(
            label: context.t.modules.gameObjectTemplate.columns.itemName,
            cell: (context, item) {
              final qualityColor = FoxyTheme.itemQualityColorOf(
                context,
                item.itemQuality,
              );
              return item.reference != 0
                  ? Text(
                      context.t.modules.gameObjectTemplate.quoteDropTemplate(
                        '${item.reference}',
                      ),
                      style: TextStyle(
                        color: FoxyTheme.colorsOf(context).mutedForeground,
                      ),
                    )
                  : FoxyIconText(
                      iconPath: item.itemIcon,
                      name: item.displayName,
                      nameColor: qualityColor,
                    );
            },
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObjectTemplate.columns.chance,
            width: 120,
            cell: (_, item) => Text('${item.chance.toStringAsFixed(2)}%'),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObjectTemplate.columns.count,
            width: 120,
            cell: (_, item) => Text('${item.minCount}-${item.maxCount}'),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObjectTemplate.columns.quest,
            width: 120,
            cell: (_, item) => Text(
              item.questRequired
                  ? context.t.modules.gameObjectTemplate.yes
                  : context.t.modules.gameObjectTemplate.no,
            ),
          ),
          FoxyTableColumn.fixed(
            label: context.t.modules.gameObjectTemplate.columns.group,
            width: 120,
            cell: (_, item) => Text(item.groupId.toString()),
          ),
        ],
      ),
    );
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
              label: context.t.modules.gameObjectTemplate.fields.entry,
              child: FoxyNumberInput<int>(
                controller: viewModel.entryController,
                placeholder: 'Entry',
              ),
            ),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: viewModel.referenceController.controller,
              builder: (_, value, _) {
                final hasReference = (int.tryParse(value.text.trim()) ?? 0) > 0;
                return FoxyFormItem(
                  label: hasReference
                      ? context.t.modules.gameObjectTemplate.fields.item
                      : context.t.modules.gameObjectTemplate.fields.lootItemId,
                  child: hasReference
                      ? FoxyNumberInput<int>(
                          controller: viewModel.itemController,
                          placeholder: 'Item',
                        )
                      : FoxyEntityPicker(
                          delegate: ItemEntityPickerDelegates.itemTemplate,
                          controller: viewModel.itemController,
                          placeholder: 'Item',
                        ),
                );
              },
            ),
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.reference,
              child: FoxyEntityPicker(
                delegate: LootEntityPickerDelegates.referenceLoot,
                controller: viewModel.referenceController,
                placeholder: 'Reference',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.chance,
              child: FoxyNumberInput<double>(
                controller: viewModel.chanceController,
                placeholder: 'Chance',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.questRequired,
              child: FoxyEnumPicker<int>(
                title:
                    context.t.modules.gameObjectTemplate.fields.questRequired,
                controller: viewModel.questRequiredController,
                options: CreatureEnums.booleanOptions,
                placeholder: 'QuestRequired',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.lootMode,
              child: FoxyFlagPicker(
                controller: viewModel.lootModeController,
                flags: CreatureFlags.lootModeFlagOptions,
                title: context.t.modules.gameObjectTemplate.fields.lootMode,
                placeholder: 'LootMode',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.groupId,
              child: FoxyNumberInput<int>(
                controller: viewModel.groupIdController,
                placeholder: 'GroupId',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.minCount,
              child: FoxyNumberInput<int>(
                controller: viewModel.minCountController,
                placeholder: 'MinCount',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.maxCount,
              child: FoxyNumberInput<int>(
                controller: viewModel.maxCountController,
                placeholder: 'MaxCount',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gameObjectTemplate.fields.comment,
              child: FoxyStringInput(
                controller: viewModel.commentController,
                placeholder: 'Comment',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _destroy(GameObjectLootTemplateKey key) =>
      DialogUtil.instance.deleteRecord(context, () => viewModel.destroy(key));

  Future<bool> _load(GameObjectLootTemplateKey key) async {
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
        title: context.t.modules.gameObjectTemplate.titles.addDrop,
        actions: FoxyFormDialog.saveActions(
          context: dialogContext,
          submitting: viewModel.submitting,
          onSubmit: viewModel.persist,
        ),
        child: _buildDialogForm(),
      ),
    );
  }

  Future<void> _showEditDialog() async {
    if (!await _load(viewModel.selectedKey.value!)) return;
    if (!mounted) return;
    DialogUtil.show(
      context: context,
      builder: (dialogContext) => FoxyFormDialog(
        tableName: viewModel.formTableName,
        title: context.t.modules.gameObjectTemplate.titles.editFall,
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
