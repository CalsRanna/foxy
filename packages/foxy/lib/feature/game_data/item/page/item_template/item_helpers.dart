import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/message.dart';

/// Item class / inventory type / subclass display-name helpers.
abstract final class ItemHelpers {
  static FoxyMessage getItemClassName(int classId) =>
      ItemEnums.itemClassOptions[classId] ??
      FoxyMessageAccessors.msg.modules.itemTemplate.unknown;

  static FoxyMessage getItemInventoryTypeName(int inventoryType) =>
      ItemEnums.itemInventoryTypeOptions[inventoryType] ??
      FoxyMessageAccessors.msg.modules.itemTemplate.unknown;

  static FoxyMessage getItemSubclassName(int classId, int subclass) {
    if (classId < 0 || classId >= ItemConstants.itemSubclasses.length) {
      return FoxyMessageAccessors.msg.modules.itemTemplate.unknown;
    }
    final subclasses = ItemConstants.itemSubclasses[classId];
    if (subclass < 0 || subclass >= subclasses.length) {
      return FoxyMessageAccessors.msg.modules.itemTemplate.unknown;
    }
    return subclasses[subclass];
  }
}
