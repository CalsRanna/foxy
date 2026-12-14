import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_display_info_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';

class ItemDisplayInfoView extends StatelessWidget {
  final ItemDisplayInfoDetailViewModel viewModel;

  const ItemDisplayInfoView({super.key, required this.viewModel});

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
            _buildBasicSection(),
            _buildIconAndModelSection(),
            _buildGeosetSection(),
            _buildTextureSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicSection() {
    return FoxyFormSection(
      title: '基本信息',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '编号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.idController,
                  placeholder: 'ID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '标志',
                child: FoxyNumberInput<int>(
                  controller: viewModel.flagsController,
                  placeholder: 'Flags',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '物品特效',
                child: FoxyEntityPicker(
                  delegate: ItemEntityPickerDelegates.itemVisuals,
                  controller: viewModel.itemVisualController,
                  placeholder: 'ItemVisual',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '法术视觉',
                child: FoxyNumberInput<int>(
                  controller: viewModel.spellVisualIdController,
                  placeholder: 'SpellVisualID',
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
                label: '音效组',
                child: FoxyNumberInput<int>(
                  controller: viewModel.groupSoundIndexController,
                  placeholder: 'GroupSoundIndex',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '粒子颜色',
                child: FoxyNumberInput<int>(
                  controller: viewModel.particleColorIdController,
                  placeholder: 'ParticleColorID',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildGeosetSection() {
    return FoxyFormSection(
      title: '几何体与头盔',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _intField(
              '几何组 0',
              'GeosetGroup0',
              viewModel.geosetGroup0Controller,
            ),
            _intField(
              '几何组 1',
              'GeosetGroup1',
              viewModel.geosetGroup1Controller,
            ),
            _intField(
              '几何组 2',
              'GeosetGroup2',
              viewModel.geosetGroup2Controller,
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _intField(
              '头盔可见男',
              'HelmetGeosetVisID0',
              viewModel.helmetGeosetVisId0Controller,
            ),
            _intField(
              '头盔可见女',
              'HelmetGeosetVisID1',
              viewModel.helmetGeosetVisId1Controller,
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildIconAndModelSection() {
    return FoxyFormSection(
      title: '图标与模型',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _stringField(
              '主图标',
              'InventoryIcon0',
              viewModel.inventoryIcon0Controller,
            ),
            _stringField(
              '副图标',
              'InventoryIcon1',
              viewModel.inventoryIcon1Controller,
            ),
            _stringField('左模型', 'ModelName0', viewModel.modelName0Controller),
            _stringField('右模型', 'ModelName1', viewModel.modelName1Controller),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _stringField(
              '左模型贴图',
              'ModelTexture0',
              viewModel.modelTexture0Controller,
            ),
            _stringField(
              '右模型贴图',
              'ModelTexture1',
              viewModel.modelTexture1Controller,
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildTextureSection() {
    return FoxyFormSection(
      title: '护甲贴图',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _stringField('上臂贴图', 'Texture0', viewModel.texture0Controller),
            _stringField('下臂贴图', 'Texture1', viewModel.texture1Controller),
            _stringField('手部贴图', 'Texture2', viewModel.texture2Controller),
            _stringField('上躯干贴图', 'Texture3', viewModel.texture3Controller),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _stringField('下躯干贴图', 'Texture4', viewModel.texture4Controller),
            _stringField('上腿贴图', 'Texture5', viewModel.texture5Controller),
            _stringField('下腿贴图', 'Texture6', viewModel.texture6Controller),
            _stringField('脚部贴图', 'Texture7', viewModel.texture7Controller),
          ],
        ),
      ],
    );
  }

  Widget _intField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return Expanded(
      child: FoxyFormItem(
        label: label,
        child: FoxyNumberInput<int>(
          controller: controller,
          placeholder: placeholder,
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

  Widget _stringField(
    String label,
    String placeholder,
    StringFieldController controller,
  ) {
    return Expanded(
      child: FoxyFormItem(
        label: label,
        child: FoxyStringInput(
          controller: controller,
          placeholder: placeholder,
        ),
      ),
    );
  }
}
