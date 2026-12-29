import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_display_info_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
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
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            _buildBasicSection(context),
            _buildIconAndModelSection(context),
            _buildGeosetSection(context),
            _buildTextureSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.itemDisplayInfo.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemDisplayInfo.fields.flags,
              child: FoxyNumberInput<int>(
                controller: viewModel.flagsController,
                placeholder: 'Flags',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemDisplayInfo.fields.itemVisual,
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemVisuals,
                controller: viewModel.itemVisualController,
                placeholder: 'ItemVisual',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemDisplayInfo.fields.spellVisualId,
              child: FoxyNumberInput<int>(
                controller: viewModel.spellVisualIdController,
                placeholder: 'SpellVisualID',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.itemDisplayInfo.fields.groupSoundIndex,
              child: FoxyNumberInput<int>(
                controller: viewModel.groupSoundIndexController,
                placeholder: 'GroupSoundIndex',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemDisplayInfo.fields.particleColorId,
              child: FoxyNumberInput<int>(
                controller: viewModel.particleColorIdController,
                placeholder: 'ParticleColorID',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGeosetSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.itemDisplayInfo.titles.geometryAndHelmets,
      children: [
        FoxyFormRow.detail(
          children: [
            _intField(
              context.t.modules.itemDisplayInfo.fields.value0,
              'GeosetGroup0',
              viewModel.geosetGroup0Controller,
            ),
            _intField(
              context.t.modules.itemDisplayInfo.fields.value1,
              'GeosetGroup1',
              viewModel.geosetGroup1Controller,
            ),
            _intField(
              context.t.modules.itemDisplayInfo.fields.value2,
              'GeosetGroup2',
              viewModel.geosetGroup2Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _intField(
              context.t.modules.itemDisplayInfo.fields.helmetSVisible,
              'HelmetGeosetVisID0',
              viewModel.helmetGeosetVisId0Controller,
            ),
            _intField(
              context.t.modules.itemDisplayInfo.fields.femaleHelmVisible,
              'HelmetGeosetVisID1',
              viewModel.helmetGeosetVisId1Controller,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIconAndModelSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.itemDisplayInfo.titles.iconsAndModels,
      children: [
        FoxyFormRow.detail(
          children: [
            _stringField(
              context.t.modules.itemDisplayInfo.fields.mainIcon,
              'InventoryIcon0',
              viewModel.inventoryIcon0Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.subIcon,
              'InventoryIcon1',
              viewModel.inventoryIcon1Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.leftModel,
              'ModelName0',
              viewModel.modelName0Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.rightModel,
              'ModelName1',
              viewModel.modelName1Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _stringField(
              context.t.modules.itemDisplayInfo.fields.leftModelSticker,
              'ModelTexture0',
              viewModel.modelTexture0Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.rightModelTab,
              'ModelTexture1',
              viewModel.modelTexture1Controller,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextureSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.itemDisplayInfo.titles.armourPatches,
      children: [
        FoxyFormRow.detail(
          children: [
            _stringField(
              context.t.modules.itemDisplayInfo.fields.topArmMap,
              'Texture0',
              viewModel.texture0Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.lowerArmPap,
              'Texture1',
              viewModel.texture1Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.handpad,
              'Texture2',
              viewModel.texture2Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.upperTorsoTexture,
              'Texture3',
              viewModel.texture3Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _stringField(
              context.t.modules.itemDisplayInfo.fields.lowerTorsoTexture,
              'Texture4',
              viewModel.texture4Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.topLegSticker,
              'Texture5',
              viewModel.texture5Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.lowerLegPixmap,
              'Texture6',
              viewModel.texture6Controller,
            ),
            _stringField(
              context.t.modules.itemDisplayInfo.fields.footpad,
              'Texture7',
              viewModel.texture7Controller,
            ),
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
    return FoxyFormItem(
      label: label,
      child: FoxyNumberInput<int>(
        controller: controller,
        placeholder: placeholder,
      ),
    );
  }

  Widget _stringField(
    String label,
    String placeholder,
    StringFieldController controller,
  ) {
    return FoxyFormItem(
      label: label,
      child: FoxyStringInput(controller: controller, placeholder: placeholder),
    );
  }
}
