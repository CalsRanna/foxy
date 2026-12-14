import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class PlayerCreateInfoView extends StatelessWidget {
  final PlayerCreateInfoDetailViewModel viewModel;

  const PlayerCreateInfoView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SingleChildScrollView(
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
                        label: '种族',
                        child: FoxyEnumPicker<int>(
                          title: '种族',
                          controller: viewModel.raceController,
                          options: PlayerCreateInfoConstants.playerRaceOptions,
                          placeholder: 'race',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '职业',
                        child: FoxyEnumPicker<int>(
                          title: '职业',
                          controller: viewModel.classController,
                          options: PlayerCreateInfoConstants.playerClassOptions,
                          placeholder: 'class',
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '地图',
                        child: FoxyEntityPicker(
                          placeholder: 'map',
                          controller: viewModel.mapController,
                          delegate:
                              ReferenceEntityPickerDelegates.playerCreateMap,
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '区域',
                        child: FoxyEntityPicker(
                          placeholder: 'zone',
                          controller: viewModel.zoneController,
                          delegate: WorldEntityPickerDelegates.areaTable,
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
                        label: 'X坐标',
                        child: FoxyNumberInput<double>(
                          placeholder: 'position_x',
                          controller: viewModel.positionXController,
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: 'Y坐标',
                        child: FoxyNumberInput<double>(
                          placeholder: 'position_y',
                          controller: viewModel.positionYController,
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: 'Z坐标',
                        child: FoxyNumberInput<double>(
                          placeholder: 'position_z',
                          controller: viewModel.positionZController,
                        ),
                      ),
                    ),
                    Expanded(
                      child: FoxyFormItem(
                        label: '朝向',
                        child: FoxyNumberInput<double>(
                          placeholder: 'orientation',
                          controller: viewModel.orientationController,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _persist(BuildContext context) async {
    try {
      await viewModel.persist();
      if (!context.mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!context.mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
