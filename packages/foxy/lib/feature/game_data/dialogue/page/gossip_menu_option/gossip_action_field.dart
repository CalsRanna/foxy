import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Shared by the standalone option editor and the menu's linked dialog.
abstract final class GossipActionField {
  static FoxyFormItem build({
    required int optionType,
    required IntFieldController actionMenuIdController,
  }) {
    return switch (GossipActionTarget.forOptionType(optionType)) {
      GossipActionTarget.menu => FoxyFormItem(
        label: '目标菜单 ID',
        child: FoxyEntityPicker(
          delegate: DialogueEntityPickerDelegates.gossipMenu,
          controller: actionMenuIdController,
          placeholder: 'ActionMenuID',
        ),
      ),
      GossipActionTarget.vendorList => FoxyFormItem(
        label: '商品列表 ID',
        child: FoxyEntityPicker(
          delegate: CreatureEntityPickerDelegates.vendorList,
          controller: actionMenuIdController,
          placeholder: 'ActionMenuID',
        ),
      ),
      GossipActionTarget.parameter => FoxyFormItem(
        label: '动作参数',
        child: FoxyNumberInput<int>(
          controller: actionMenuIdController,
          placeholder: 'ActionMenuID',
        ),
      ),
    };
  }
}
