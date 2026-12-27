import 'package:foxy_game/definition.dart';

/// Item class / inventory type / subclass display-name helpers.
abstract final class ItemHelpers {
  static String getItemClassName(int classId) =>
      ItemEnums.itemClassOptions[classId] ?? '未知';

  static String getItemInventoryTypeName(int inventoryType) =>
      ItemEnums.itemInventoryTypeOptions[inventoryType] ?? '未知';

  static String getItemSubclassName(int classId, int subclass) {
    if (classId < 0 || classId >= ItemConstants.itemSubclasses.length) {
      return '未知';
    }
    final subclasses = ItemConstants.itemSubclasses[classId];
    if (subclass < 0 || subclass >= subclasses.length) return '未知';
    return subclasses[subclass];
  }
}
