import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/area_table_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class AreaTableView extends StatelessWidget {
  final AreaTableDetailViewModel viewModel;

  const AreaTableView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    /// Basic
    final idInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final nameInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.name,
      child: SignalBuilder(
        builder: (_) {
          final id = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: id,
            controller: viewModel.nameController,
            title: context.t.modules.areaTable.titles.localizationOfAreaNames,
            placeholder: 'AreaName_lang_zhCN',
            delegate: WorldLocalePickerDelegates.dbcAreaTableAreaName,
            onSaved: viewModel.applyAreaNameLocales,
          );
        },
      ),
    );
    final continentIdInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.continentID,
      child: FoxyEntityPicker(
        placeholder: 'ContinentID',
        controller: viewModel.continentIdController,
        delegate: ReferenceEntityPickerDelegates.map,
      ),
    );
    final parentAreaIdInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.parentAreaID,
      child: FoxyEntityPicker(
        placeholder: 'ParentAreaID',
        controller: viewModel.parentAreaIdController,
        delegate: WorldEntityPickerDelegates.areaTable,
      ),
    );
    final areaBitInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.areaBit,
      child: FoxyNumberInput<int>(
        placeholder: 'AreaBit',
        controller: viewModel.areaBitController,
      ),
    );
    final flagsInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.flags,
      child: FoxyFlagPicker(
        placeholder: 'Flags',
        controller: viewModel.flagsController,
        flags: AreaTableConstants.areaFlagOptions,
        title: context.t.modules.areaTable.fields.flags,
      ),
    );
    final factionGroupMaskInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.factionGroupMask,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.areaTable.fields.factionGroupMask,
        controller: viewModel.factionGroupMaskController,
        options: AreaTableConstants.areaTeamOptions,
        placeholder: 'FactionGroupMask',
      ),
    );
    final explorationLevelInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.explorationLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'ExplorationLevel',
        controller: viewModel.explorationLevelController,
      ),
    );
    final areaNameLangFlagsInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.areaNamelangFlags,
      child: FoxyNumberInput<int>(
        placeholder: 'AreaName_lang_Flags',
        controller: viewModel.areaNameLangFlagsController,
      ),
    );

    /// Sound
    final ambientMultiplierInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.ambientmultiplier,
      child: FoxyNumberInput<double>(
        placeholder: 'Ambient_multiplier',
        controller: viewModel.ambientMultiplierController,
      ),
    );
    final ambienceIdInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.ambienceID,
      child: FoxyEntityPicker(
        placeholder: 'AmbienceID',
        controller: viewModel.ambienceIdController,
        delegate: ReferenceEntityPickerDelegates.soundAmbience,
      ),
    );
    final zoneMusicInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.zoneMusic,
      child: FoxyEntityPicker(
        placeholder: 'ZoneMusic',
        controller: viewModel.zoneMusicController,
        delegate: ReferenceEntityPickerDelegates.zoneMusic,
      ),
    );
    final introSoundInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.introSound,
      child: FoxyEntityPicker(
        placeholder: 'IntroSound',
        controller: viewModel.introSoundController,
        delegate: ReferenceEntityPickerDelegates.zoneIntroMusic,
      ),
    );
    final soundProviderPrefInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.soundProviderPref,
      child: FoxyEntityPicker(
        placeholder: 'SoundProviderPref',
        controller: viewModel.soundProviderPrefController,
        delegate: ReferenceEntityPickerDelegates.soundProviderPreferences,
      ),
    );
    final soundProviderPrefUnderwaterInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.soundProviderPrefUnderwater,
      child: FoxyEntityPicker(
        placeholder: 'SoundProviderPrefUnderwater',
        controller: viewModel.soundProviderPrefUnderwaterController,
        delegate: ReferenceEntityPickerDelegates.soundProviderPreferences,
      ),
    );
    final lightIdInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.lightID,
      child: FoxyEntityPicker(
        placeholder: 'LightID',
        controller: viewModel.lightIdController,
        delegate: ReferenceEntityPickerDelegates.light,
      ),
    );
    final minElevationInput = FoxyFormItem(
      label: context.t.modules.areaTable.fields.minElevation,
      child: FoxyNumberInput<double>(
        placeholder: 'MinElevation',
        controller: viewModel.minElevationController,
      ),
    );

    /// Liquid
    final liquidTypeId0Input = FoxyFormItem(
      label: context.t.modules.areaTable.fields.liquidTypeID0,
      child: FoxyEntityPicker(
        placeholder: 'LiquidTypeID0',
        controller: viewModel.liquidTypeId0Controller,
        delegate: ReferenceEntityPickerDelegates.liquidType,
      ),
    );
    final liquidTypeId1Input = FoxyFormItem(
      label: context.t.modules.areaTable.fields.liquidTypeID1,
      child: FoxyEntityPicker(
        placeholder: 'LiquidTypeID1',
        controller: viewModel.liquidTypeId1Controller,
        delegate: ReferenceEntityPickerDelegates.liquidType,
      ),
    );
    final liquidTypeId2Input = FoxyFormItem(
      label: context.t.modules.areaTable.fields.liquidTypeID2,
      child: FoxyEntityPicker(
        placeholder: 'LiquidTypeID2',
        controller: viewModel.liquidTypeId2Controller,
        delegate: ReferenceEntityPickerDelegates.liquidType,
      ),
    );
    final liquidTypeId3Input = FoxyFormItem(
      label: context.t.modules.areaTable.fields.liquidTypeID3,
      child: FoxyEntityPicker(
        placeholder: 'LiquidTypeID3',
        controller: viewModel.liquidTypeId3Controller,
        delegate: ReferenceEntityPickerDelegates.liquidType,
      ),
    );

    /// 1. Basic info
    final basicRows = [
      FoxyFormRow.detail(
        children: [idInput, nameInput, continentIdInput, parentAreaIdInput],
      ),
      FoxyFormRow.detail(
        children: [
          areaBitInput,
          flagsInput,
          factionGroupMaskInput,
          explorationLevelInput,
        ],
      ),
      FoxyFormRow.detail(children: [areaNameLangFlagsInput]),
    ];

    /// 2. Environment & sound
    final soundRows = [
      FoxyFormRow.detail(
        children: [
          ambienceIdInput,
          ambientMultiplierInput,
          zoneMusicInput,
          introSoundInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          soundProviderPrefInput,
          soundProviderPrefUnderwaterInput,
          lightIdInput,
          minElevationInput,
        ],
      ),
    ];

    /// 3. Liquid types
    final liquidRows = [
      FoxyFormRow.detail(
        children: [
          liquidTypeId0Input,
          liquidTypeId1Input,
          liquidTypeId2Input,
          liquidTypeId3Input,
        ],
      ),
    ];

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
            FoxyFormSection(
              title: context.t.common.basicInfo,
              children: basicRows,
            ),
            FoxyFormSection(
              title: context.t.modules.areaTable.titles.environmentAndSound,
              children: soundRows,
            ),
            FoxyFormSection(
              title: context.t.modules.areaTable.titles.liquidType,
              children: liquidRows,
            ),
          ],
        ),
      ),
    );
  }
}
