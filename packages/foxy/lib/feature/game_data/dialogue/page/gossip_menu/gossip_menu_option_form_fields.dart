import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu_option/gossip_action_field.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Dialog form fields for the `gossip_menu_option` sub-tab
/// ([GossipMenuOptionView] inside [GossipMenuDetailPage]).
class GossipMenuOptionFormFields extends StatelessWidget {
  final GossipMenuOptionKey? selectedKey;
  final IntFieldController menuIdController;
  final IntFieldController optionIdController;
  final EnumFieldController<int> optionIconController;
  final StringFieldController optionTextController;
  final IntFieldController optionBroadcastTextIdController;
  final EnumFieldController<int> optionTypeController;
  final FlagFieldController optionNpcFlagController;
  final IntFieldController actionMenuIdController;
  final IntFieldController actionPoiIdController;
  final EnumFieldController<int> boxCodedController;
  final IntFieldController boxMoneyController;
  final StringFieldController boxTextController;
  final IntFieldController boxBroadcastTextIdController;
  final IntFieldController verifiedBuildController;

  const GossipMenuOptionFormFields({
    super.key,
    required this.selectedKey,
    required this.menuIdController,
    required this.optionIdController,
    required this.optionIconController,
    required this.optionTextController,
    required this.optionBroadcastTextIdController,
    required this.optionTypeController,
    required this.optionNpcFlagController,
    required this.actionMenuIdController,
    required this.actionPoiIdController,
    required this.boxCodedController,
    required this.boxMoneyController,
    required this.boxTextController,
    required this.boxBroadcastTextIdController,
    required this.verifiedBuildController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.optionId,
              child: FoxyNumberInput<int>(
                controller: optionIdController,
                placeholder: 'OptionID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.menuId,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.gossipMenu,
                controller: menuIdController,
                placeholder: 'MenuID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.optionType,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.gossipMenu.fields.optionType,
                controller: optionTypeController,
                options: GossipMenuOptionConstants.gossipOptionTypes,
                placeholder: 'OptionType',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.optionIcon,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.gossipMenu.fields.optionIcon,
                controller: optionIconController,
                options: GossipMenuOptionConstants.gossipOptionIcons,
                placeholder: 'OptionIcon',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.optionNpcFlag,
              child: FoxyFlagPicker(
                controller: optionNpcFlagController,
                flags: CreatureFlags.npcFlagOptions,
                title: context.t.modules.gossipMenu.fields.optionNpcFlag,
                placeholder: 'OptionNpcFlag',
              ),
            ),
            ValueListenableBuilder(
              valueListenable: optionTypeController.controller,
              builder: (context, type, child) => GossipActionField.build(
                context,
                optionType: type ?? optionTypeController.fallback,
                actionMenuIdController: actionMenuIdController,
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.actionPoiId,
              child: FoxyEntityPicker(
                delegate: ReferenceEntityPickerDelegates.pointOfInterest,
                controller: actionPoiIdController,
                placeholder: 'ActionPoiID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.boxCoded,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.gossipMenu.fields.boxCoded,
                controller: boxCodedController,
                options: GossipMenuOptionConstants.gossipBooleanOptions,
                placeholder: 'BoxCoded',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.boxMoney,
              child: FoxyNumberInput<int>(
                controller: boxMoneyController,
                placeholder: 'BoxMoney',
              ),
            ),
          ],
        ),
        FoxyDialog.sectionTitle(
          context,
          context.t.modules.gossipMenu.optionsAndConfirmationText,
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.optionText,
              child: FoxyLocalePicker(
                entry: selectedKey?.menuId,
                ownerKey: selectedKey,
                controller: optionTextController,
                delegate:
                    DialogueLocalePickerDelegates.gossipMenuOptionOptionText,
                placeholder: 'OptionText',
                title: context.t.modules.gossipMenu.fields.optionText,
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.optionBroadcastTextId,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.broadcastText,
                controller: optionBroadcastTextIdController,
                placeholder: 'OptionBroadcastTextID',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.boxText,
              child: FoxyLocalePicker(
                entry: selectedKey?.menuId,
                ownerKey: selectedKey,
                controller: boxTextController,
                delegate: DialogueLocalePickerDelegates.gossipMenuOptionBoxText,
                placeholder: 'BoxText',
                title: context.t.modules.gossipMenu.fields.boxText,
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.boxBroadcastTextId,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.broadcastText,
                controller: boxBroadcastTextIdController,
                placeholder: 'BoxBroadcastTextID',
              ),
            ),
          ],
        ),
        FoxyFormRow.dialog(
          children: [
            FoxyFormItem(
              label: context.t.modules.gossipMenu.fields.verifiedBuild,
              child: FoxyNumberInput<int>(
                controller: verifiedBuildController,
                placeholder: 'VerifiedBuild',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
