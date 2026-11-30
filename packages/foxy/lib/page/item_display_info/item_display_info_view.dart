import 'package:flutter/material.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/item_display_info_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';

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
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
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
          spacing: 8,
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
                  delegate: FoxyEntityPickerDelegates.itemVisuals,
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
          spacing: 8,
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
          spacing: 8,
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
            _intField(
              '头盔可见（男）',
              'HelmetGeosetVisID0',
              viewModel.helmetGeosetVisId0Controller,
            ),
          ],
        ),
        Row(
          spacing: 8,
          children: [
            _intField(
              '头盔可见（女）',
              'HelmetGeosetVisID1',
              viewModel.helmetGeosetVisId1Controller,
            ),
            const Expanded(child: SizedBox()),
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
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '主图标',
                child: Row(
                  spacing: 8,
                  children: [
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable:
                          viewModel.inventoryIcon0Controller.controller,
                      builder: (_, value, _) => ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: FoxyGameAssetIcon(rawPath: value.text, size: 36),
                      ),
                    ),
                    Expanded(
                      child: FoxyStringInput(
                        controller: viewModel.inventoryIcon0Controller,
                        placeholder: 'InventoryIcon0',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '副图标',
                child: Row(
                  spacing: 8,
                  children: [
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable:
                          viewModel.inventoryIcon1Controller.controller,
                      builder: (_, value, _) => ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: FoxyGameAssetIcon(rawPath: value.text, size: 36),
                      ),
                    ),
                    Expanded(
                      child: FoxyStringInput(
                        controller: viewModel.inventoryIcon1Controller,
                        placeholder: 'InventoryIcon1',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _stringField('左模型', 'ModelName0', viewModel.modelName0Controller),
            _stringField('右模型', 'ModelName1', viewModel.modelName1Controller),
          ],
        ),
        Row(
          spacing: 8,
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
          spacing: 8,
          children: [
            _stringField('贴图 0（上臂）', 'Texture0', viewModel.texture0Controller),
            _stringField('贴图 1（下臂）', 'Texture1', viewModel.texture1Controller),
            _stringField('贴图 2（手部）', 'Texture2', viewModel.texture2Controller),
            _stringField('贴图 3（上躯干）', 'Texture3', viewModel.texture3Controller),
          ],
        ),
        Row(
          spacing: 8,
          children: [
            _stringField('贴图 4（下躯干）', 'Texture4', viewModel.texture4Controller),
            _stringField('贴图 5（上腿）', 'Texture5', viewModel.texture5Controller),
            _stringField('贴图 6（下腿）', 'Texture6', viewModel.texture6Controller),
            _stringField('贴图 7（脚部）', 'Texture7', viewModel.texture7Controller),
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
      DialogUtil.instance.success('物品外观数据已保存');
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
