import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_template_addon_linked_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class GameObjectTemplateAddonView extends StatefulWidget {
  final int gameObjectId;

  const GameObjectTemplateAddonView({super.key, required this.gameObjectId});

  @override
  State<GameObjectTemplateAddonView> createState() =>
      _GameObjectTemplateAddonViewState();
}

class _GameObjectTemplateAddonViewState
    extends State<GameObjectTemplateAddonView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<GameObjectTemplateAddonLinkedDetailViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SignalBuilder(
        builder: (_) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingLg,
            children: [
              FoxyFormSection(
                title: context.t.common.basicInfo,
                children: [
                  FoxyFormRow.detail(
                    children: [
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .gameObjectTemplate
                            .fields
                            .templateEntry,
                        child: FoxyNumberInput<int>(
                          placeholder: 'entry',
                          controller: viewModel.entryController,
                        ),
                      ),
                      FoxyFormItem(
                        label:
                            context.t.modules.gameObjectTemplate.fields.faction,
                        child: FoxyEntityPicker(
                          delegate:
                              WorldEntityPickerDelegates.dbcFactionTemplate,
                          controller: viewModel.factionController,
                          placeholder: 'faction',
                        ),
                      ),
                      FoxyFormItem(
                        label:
                            context.t.modules.gameObjectTemplate.fields.flags,
                        child: FoxyFlagPicker(
                          controller: viewModel.flagsController,
                          flags: GameObjectConstants.gameObjectFlagItems,
                          title: context
                              .t
                              .modules
                              .gameObjectTemplate
                              .titles
                              .gameObjectMarker,
                          placeholder: 'flags',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              FoxyFormSection(
                title: context
                    .t
                    .modules
                    .gameObjectTemplate
                    .titles
                    .moneyAndDecoration,
                children: [
                  FoxyFormRow.detail(
                    children: [
                      FoxyFormItem(
                        label:
                            context.t.modules.gameObjectTemplate.fields.mingold,
                        child: FoxyNumberInput<int>(
                          placeholder: 'mingold',
                          controller: viewModel.minGoldController,
                        ),
                      ),
                      FoxyFormItem(
                        label:
                            context.t.modules.gameObjectTemplate.fields.maxgold,
                        child: FoxyNumberInput<int>(
                          placeholder: 'maxgold',
                          controller: viewModel.maxGoldController,
                        ),
                      ),
                    ],
                  ),
                  FoxyFormRow.detail(
                    children: [
                      _artKitInput(0, viewModel.artkit0Controller),
                      _artKitInput(1, viewModel.artkit1Controller),
                      _artKitInput(2, viewModel.artkit2Controller),
                      _artKitInput(3, viewModel.artkit3Controller),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant GameObjectTemplateAddonView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.gameObjectId != widget.gameObjectId) {
      _initialize();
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
    _initialize();
  }

  FoxyFormItem _artKitInput(int index, IntFieldController controller) {
    return FoxyFormItem(
      label: context.t.modules.gameObjectTemplate.fields.display('$index'),
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.gameObjectArtKit,
        controller: controller,
        placeholder: 'artkit$index',
      ),
    );
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(linkKey: widget.gameObjectId);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
