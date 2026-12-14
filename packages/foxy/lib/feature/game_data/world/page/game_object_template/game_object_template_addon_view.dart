import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_template_addon_linked_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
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
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: _persist,
      child: SignalBuilder(
        builder: (_) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingLg,
            children: [
              FoxyFormSection(
                title: '基本信息',
                children: [
                  Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: FoxyFormItem(
                          label: '编号',
                          child: FoxyNumberInput<int>(
                            placeholder: 'entry',
                            controller: viewModel.entryController,
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '阵营模板',
                          child: FoxyEntityPicker(
                            delegate:
                                WorldEntityPickerDelegates.dbcFactionTemplate,
                            controller: viewModel.factionController,
                            placeholder: 'faction',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '标志位',
                          child: FoxyFlagPicker(
                            controller: viewModel.flagsController,
                            flags: GameObjectConstants.gameObjectFlagItems,
                            title: '游戏对象标志位',
                            placeholder: 'flags',
                          ),
                        ),
                      ),
                      const Expanded(child: SizedBox()),
                    ],
                  ),
                ],
              ),
              FoxyFormSection(
                title: '金钱与装饰',
                children: [
                  Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: FoxyFormItem(
                          label: '最小铜币',
                          child: FoxyNumberInput<int>(
                            placeholder: 'mingold',
                            controller: viewModel.minGoldController,
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '最大铜币',
                          child: FoxyNumberInput<int>(
                            placeholder: 'maxgold',
                            controller: viewModel.maxGoldController,
                          ),
                        ),
                      ),
                      const Expanded(child: SizedBox()),
                      const Expanded(child: SizedBox()),
                    ],
                  ),
                  Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: _artKitInput(0, viewModel.artkit0Controller),
                      ),
                      Expanded(
                        child: _artKitInput(1, viewModel.artkit1Controller),
                      ),
                      Expanded(
                        child: _artKitInput(2, viewModel.artkit2Controller),
                      ),
                      Expanded(
                        child: _artKitInput(3, viewModel.artkit3Controller),
                      ),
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
      label: 'ArtKit $index',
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
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _persist() async {
    try {
      await viewModel.persist();
      if (!mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
