import 'package:flutter/widgets.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Shared by the standalone option editor and the menu's linked dialog.
abstract final class GossipActionField {
  static FoxyFormItem build(
    BuildContext context, {
    required int optionType,
    required IntFieldController actionMenuIdController,
  }) {
    return switch (GossipActionTarget.forOptionType(optionType)) {
      GossipActionTarget.menu => FoxyFormItem(
        label: context.t.modules.gossipMenuOption.fields.actionMenuId,
        child: FoxyEntityPicker(
          delegate: DialogueEntityPickerDelegates.gossipMenu,
          controller: actionMenuIdController,
          placeholder: 'ActionMenuID',
        ),
      ),
      GossipActionTarget.vendorList => FoxyFormItem(
        label: context.t.modules.gossipMenuOption.fields.vendorListId,
        child: FoxyEntityPicker(
          delegate: CreatureEntityPickerDelegates.vendorList,
          controller: actionMenuIdController,
          placeholder: 'ActionMenuID',
        ),
      ),
      GossipActionTarget.parameter => FoxyFormItem(
        label: context.t.modules.gossipMenuOption.fields.actionParameter,
        child: FoxyNumberInput<int>(
          controller: actionMenuIdController,
          placeholder: 'ActionMenuID',
        ),
      ),
    };
  }
}
