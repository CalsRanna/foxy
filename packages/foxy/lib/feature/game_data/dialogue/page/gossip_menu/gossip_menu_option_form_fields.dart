import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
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
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '选项 ID',
                child: FoxyNumberInput<int>(
                  controller: optionIdController,
                  placeholder: 'OptionID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '菜单 ID',
                child: FoxyEntityPicker(
                  delegate: DialogueEntityPickerDelegates.gossipMenu,
                  controller: menuIdController,
                  placeholder: 'MenuID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '类型',
                child: FoxyEnumPicker<int>(
                  title: '类型',
                  controller: optionTypeController,
                  options: GossipMenuOptionConstants.gossipOptionTypes,
                  placeholder: 'OptionType',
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
                label: '图标',
                child: FoxyEnumPicker<int>(
                  title: '图标',
                  controller: optionIconController,
                  options: GossipMenuOptionConstants.gossipOptionIcons,
                  placeholder: 'OptionIcon',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '所需 NPC 标志',
                child: FoxyFlagPicker(
                  controller: optionNpcFlagController,
                  flags: CreatureFlags.npcFlagOptions,
                  title: '所需 NPC 标志',
                  placeholder: 'OptionNpcFlag',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '目标菜单 ID',
                child: FoxyEntityPicker(
                  delegate: DialogueEntityPickerDelegates.gossipMenu,
                  controller: actionMenuIdController,
                  placeholder: 'ActionMenuID',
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
                label: '兴趣点',
                child: FoxyEntityPicker(
                  delegate: ReferenceEntityPickerDelegates.pointOfInterest,
                  controller: actionPoiIdController,
                  placeholder: 'ActionPoiID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '需要输入文本',
                child: FoxyEnumPicker<int>(
                  title: '需要输入文本',
                  controller: boxCodedController,
                  options: GossipMenuOptionConstants.gossipBooleanOptions,
                  placeholder: 'BoxCoded',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '所需铜币',
                child: FoxyNumberInput<int>(
                  controller: boxMoneyController,
                  placeholder: 'BoxMoney',
                ),
              ),
            ),
          ],
        ),
        FoxyDialog.sectionTitle(context, '选项与确认文本'),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '选项文本',
                child: FoxyLocalePicker(
                  entry: selectedKey?.menuId,
                  ownerKey: selectedKey,
                  controller: optionTextController,
                  delegate:
                      DialogueLocalePickerDelegates.gossipMenuOptionOptionText,
                  placeholder: 'OptionText',
                  title: '选项文本',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '选项广播文本',
                child: FoxyEntityPicker(
                  delegate: DialogueEntityPickerDelegates.broadcastText,
                  controller: optionBroadcastTextIdController,
                  placeholder: 'OptionBroadcastTextID',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '确认文本',
                child: FoxyLocalePicker(
                  entry: selectedKey?.menuId,
                  ownerKey: selectedKey,
                  controller: boxTextController,
                  delegate:
                      DialogueLocalePickerDelegates.gossipMenuOptionBoxText,
                  placeholder: 'BoxText',
                  title: '确认文本',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '确认广播文本',
                child: FoxyEntityPicker(
                  delegate: DialogueEntityPickerDelegates.broadcastText,
                  controller: boxBroadcastTextIdController,
                  placeholder: 'BoxBroadcastTextID',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '验证版本',
                child: FoxyNumberInput<int>(
                  controller: verifiedBuildController,
                  placeholder: 'VerifiedBuild',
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
}
