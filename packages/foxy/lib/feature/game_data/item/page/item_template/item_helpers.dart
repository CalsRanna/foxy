import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

/// Item class / inventory type / subclass display-name helpers.
abstract final class ItemHelpers {
  static String getItemClassName(int classId) =>
      ItemEnums.itemClassOptions[classId] ??
      FoxyTexts.chinese.modules.itemTemplate.unknown;

  static String getItemInventoryTypeName(int inventoryType) =>
      ItemEnums.itemInventoryTypeOptions[inventoryType] ??
      FoxyTexts.chinese.modules.itemTemplate.unknown;

  static String getItemSubclassName(int classId, int subclass) {
    if (classId < 0 || classId >= ItemConstants.itemSubclasses.length) {
      return FoxyTexts.chinese.modules.itemTemplate.unknown;
    }
    final subclasses = ItemConstants.itemSubclasses[classId];
    if (subclass < 0 || subclass >= subclasses.length) {
      return FoxyTexts.chinese.modules.itemTemplate.unknown;
    }
    return subclasses[subclass];
  }
}
