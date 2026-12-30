import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_template_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class GameObjectTemplateView extends StatelessWidget {
  static final gameObjectLootDelegate =
      LootEntityPickerDelegates.gameObjectLoot;
  final GameObjectTemplateDetailViewModel viewModel;

  const GameObjectTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SignalBuilder(
        builder: (_) {
          final savedEntry = viewModel.persistedKey.value;
          return SingleChildScrollView(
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
                              context.t.modules.gameObjectTemplate.fields.name,
                          child: FoxyLocalePicker(
                            entry: savedEntry,
                            controller: viewModel.nameController,
                            delegate: WorldLocalePickerDelegates.gameObjectName,
                            placeholder: 'name',
                            title: context
                                .t
                                .modules
                                .gameObjectTemplate
                                .fields
                                .name,
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .gameObjectTemplate
                              .fields
                              .castBarCaption,
                          child: FoxyLocalePicker(
                            entry: savedEntry,
                            controller: viewModel.castBarCaptionController,
                            delegate:
                                WorldLocalePickerDelegates.gameObjectCaption,
                            placeholder: 'castBarCaption',
                            title: context
                                .t
                                .modules
                                .gameObjectTemplate
                                .fields
                                .castBarCaption,
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .gameObjectTemplate
                              .fields
                              .iconName,
                          child: FoxyStringInput(
                            controller: viewModel.iconNameController,
                            placeholder: 'IconName',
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
                      .typeAndAppearance,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label:
                              context.t.modules.gameObjectTemplate.fields.type,
                          child: FoxyEnumPicker<int>(
                            title: context
                                .t
                                .modules
                                .gameObjectTemplate
                                .fields
                                .type,
                            controller: viewModel.typeController,
                            options: GameObjectConstants.gameObjectTypeOptions,
                            placeholder: 'type',
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .gameObjectTemplate
                              .fields
                              .displayId,
                          child: FoxyEntityPicker(
                            delegate: WorldEntityPickerDelegates
                                .gameObjectDisplayInfo,
                            controller: viewModel.displayIdController,
                            placeholder: 'displayId',
                          ),
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.gameObjectTemplate.fields.size,
                          child: FoxyNumberInput<double>(
                            placeholder: 'size',
                            controller: viewModel.sizeController,
                          ),
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.gameObjectTemplate.fields.unk1,
                          child: FoxyStringInput(
                            controller: viewModel.unk1Controller,
                            placeholder: 'unk1',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title:
                      context.t.modules.gameObjectTemplate.titles.dynamicData,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        _dataInput(context, 0, viewModel.data0Controller),
                        _dataInput(context, 1, viewModel.data1Controller),
                        _dataInput(context, 2, viewModel.data2Controller),
                        _dataInput(context, 3, viewModel.data3Controller),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _dataInput(context, 4, viewModel.data4Controller),
                        _dataInput(context, 5, viewModel.data5Controller),
                        _dataInput(context, 6, viewModel.data6Controller),
                        _dataInput(context, 7, viewModel.data7Controller),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _dataInput(context, 8, viewModel.data8Controller),
                        _dataInput(context, 9, viewModel.data9Controller),
                        _dataInput(context, 10, viewModel.data10Controller),
                        _dataInput(context, 11, viewModel.data11Controller),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _dataInput(context, 12, viewModel.data12Controller),
                        _dataInput(context, 13, viewModel.data13Controller),
                        _dataInput(context, 14, viewModel.data14Controller),
                        _dataInput(context, 15, viewModel.data15Controller),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _dataInput(context, 16, viewModel.data16Controller),
                        _dataInput(context, 17, viewModel.data17Controller),
                        _dataInput(context, 18, viewModel.data18Controller),
                        _dataInput(context, 19, viewModel.data19Controller),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _dataInput(context, 20, viewModel.data20Controller),
                        _dataInput(context, 21, viewModel.data21Controller),
                        _dataInput(context, 22, viewModel.data22Controller),
                        _dataInput(context, 23, viewModel.data23Controller),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: context.t.modules.gameObjectTemplate.titles.aiScript,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .gameObjectTemplate
                              .fields
                              .aiName,
                          child: FoxyStringInput(
                            controller: viewModel.aiNameController,
                            placeholder: 'AIName',
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .gameObjectTemplate
                              .fields
                              .scriptName,
                          child: FoxyStringInput(
                            controller: viewModel.scriptNameController,
                            placeholder: 'ScriptName',
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .gameObjectTemplate
                              .fields
                              .verifiedBuild,
                          child: FoxyNumberInput<int>(
                            placeholder: 'VerifiedBuild',
                            controller: viewModel.verifiedBuildController,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _dataEditor(
    BuildContext context,
    IntegerFieldSpec<GameObjectDataReference> spec,
    IntFieldControllerGroup controllers,
    int index,
  ) {
    final column = 'Data$index';
    return switch (spec) {
      IntegerNumberFieldSpec() => FoxyNumberInput<int>(
        controller: controllers.numberController,
        placeholder: column,
      ),
      IntegerEnumFieldSpec(:final options) => FoxyEnumPicker<int>(
        title: context.t.resolve(spec.label),
        controller: controllers.enumController,
        options: options,
        placeholder: column,
      ),
      IntegerFlagsFieldSpec(:final flags) => FoxyFlagPicker(
        controller: controllers.flagController,
        flags: flags,
        title: context.t.resolve(spec.label),
        placeholder: column,
      ),
      IntegerReferenceFieldSpec(:final reference) => switch (reference) {
        GameObjectDataReference.area => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.areaTable,
        ),
        GameObjectDataReference.cinematicSequence => _referencePicker(
          column,
          controllers,
          ReferenceEntityPickerDelegates.cinematicSequence,
        ),
        GameObjectDataReference.creatureTemplate => _referencePicker(
          column,
          controllers,
          CreatureEntityPickerDelegates.creatureTemplate,
        ),
        GameObjectDataReference.destructibleModelData => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.destructibleModelData,
        ),
        GameObjectDataReference.gameObjectLoot => _referencePicker(
          column,
          controllers,
          gameObjectLootDelegate,
        ),
        GameObjectDataReference.gameObjectDisplayInfo => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.gameObjectDisplayInfo,
        ),
        GameObjectDataReference.gameObjectTemplate => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.gameObjectTemplate,
        ),
        GameObjectDataReference.gossipMenu => _referencePicker(
          column,
          controllers,
          DialogueEntityPickerDelegates.gossipMenu,
        ),
        GameObjectDataReference.lock => _referencePicker(
          column,
          controllers,
          ReferenceEntityPickerDelegates.lock,
        ),
        GameObjectDataReference.map => _referencePicker(
          column,
          controllers,
          ReferenceEntityPickerDelegates.map,
        ),
        GameObjectDataReference.pageText => _referencePicker(
          column,
          controllers,
          DialogueEntityPickerDelegates.pageText,
        ),
        GameObjectDataReference.questTemplate => _referencePicker(
          column,
          controllers,
          QuestEntityPickerDelegates.questTemplate,
        ),
        GameObjectDataReference.spell => _referencePicker(
          column,
          controllers,
          SpellEntityPickerDelegates.spell,
        ),
        GameObjectDataReference.spellFocusObject => _referencePicker(
          column,
          controllers,
          SpellEntityPickerDelegates.spellFocusObject,
        ),
        GameObjectDataReference.taxiPath => _referencePicker(
          column,
          controllers,
          ReferenceEntityPickerDelegates.taxiPath,
        ),
        // The sealed spec guarantees the reference branch always carries a
        // real reference; none can only come from a config error, so expose
        // it instead of rendering silently.
        GameObjectDataReference.none => throw ArgumentError(
          '$reference is not a valid reference spec',
        ),
      },
    };
  }

  FoxyFormItem _dataInput(
    BuildContext context,
    int index,
    IntFieldControllerGroup controllers,
  ) {
    final spec = GameObjectConstants.dataFieldSpec(
      viewModel.selectedType.value,
      index,
    );
    return FoxyFormItem(
      label: context.t.resolve(spec.label),
      child: _dataEditor(context, spec, controllers, index),
    );
  }

  /// Reference-field picker built from [delegate]: the concrete row type
  /// follows from the delegate, so each reference branch instantiates the
  /// picker at the call site with no type erasure.
  Widget _referencePicker<T>(
    String column,
    IntFieldControllerGroup controllers,
    FoxyEntityPickerDelegate<T> delegate,
  ) {
    return FoxyEntityPicker<T>(
      controller: controllers.numberController,
      delegate: delegate,
      placeholder: column,
    );
  }
}
