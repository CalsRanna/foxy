import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Item class / inventory type / subclass display-name helpers.
abstract final class ItemHelpers {
  static FoxyMessage getItemClassName(int classId) =>
      ItemEnums.itemClassOptions[classId] ?? FoxyMsg.modulesItemTemplateUnknown;

  static FoxyMessage getItemInventoryTypeName(int inventoryType) =>
      ItemEnums.itemInventoryTypeOptions[inventoryType] ??
      FoxyMsg.modulesItemTemplateUnknown;

  static FoxyMessage getItemSubclassName(int classId, int subclass) {
    if (classId < 0 || classId >= ItemConstants.itemSubclasses.length) {
      return FoxyMsg.modulesItemTemplateUnknown;
    }
    final subclasses = ItemConstants.itemSubclasses[classId];
    if (subclass < 0 || subclass >= subclasses.length) {
      return FoxyMsg.modulesItemTemplateUnknown;
    }
    return subclasses[subclass];
  }
}
