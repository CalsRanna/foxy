import 'package:foxy/entity/dbc_item_entity.dart';
import 'package:foxy/entity/item_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/dbc_item_repository.dart';

/// Mirrors the `Item.dbc` columns from `item_template` into `foxy.dbc_item`.
///
/// `item_template` is the source of truth. All writes are best-effort: the
/// `foxy` schema may not exist before the first DBC import, and a sync
/// failure must never fail the primary `item_template` operation.
final class ItemTemplateDbcSynchronizer {
  final DbcItemRepository _dbcItemRepository;

  const ItemTemplateDbcSynchronizer(this._dbcItemRepository);

  /// Removes the DBC row for [key]; a missing row is fine. Never throws.
  Future<void> destroyBestEffort(int key) async {
    try {
      await _dbcItemRepository.destroyDbcItem(key);
    } on RecordNotFoundException {
      // The DBC row never existed (e.g. legacy item); nothing to remove.
    } catch (error, stackTrace) {
      LoggerUtil.instance.e(
        'Failed to delete Item.dbc entry (entry=$key)',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// Upserts the `Item.dbc` columns for [item] into `foxy.dbc_item`.
  ///
  /// Existence is checked first: `storeDbcItem`'s generated duplicate retry
  /// would silently re-key to the next free ID instead of updating.
  Future<void> syncBestEffort(ItemTemplateEntity item, {int? id}) async {
    try {
      final dbcItem = _toDbcItem(item, id: id ?? item.entry);
      if (await _dbcItemRepository.getDbcItem(dbcItem.id) == null) {
        await _dbcItemRepository.storeDbcItem(dbcItem);
      } else {
        await _dbcItemRepository.updateDbcItem(dbcItem.id, dbcItem);
      }
    } catch (error, stackTrace) {
      LoggerUtil.instance.e(
        'Failed to sync Item.dbc (entry=${id ?? item.entry})',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  DbcItemEntity _toDbcItem(ItemTemplateEntity item, {required int id}) {
    return DbcItemEntity(
      id: id,
      classId: item.className,
      subclassId: item.subclass,
      soundOverrideSubclassId: item.soundOverrideSubclass,
      material: item.material,
      displayInfoId: item.displayId,
      inventoryType: item.inventoryType,
      sheatheType: item.sheath,
    );
  }
}
