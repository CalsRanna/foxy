import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/item_template_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/repository/dbc_item_repository.dart';
import 'package:foxy/repository/item_template_repository.dart';
import 'package:foxy/use_case/activity_log/activity_log_service.dart';
import 'package:foxy/use_case/item_template/item_template_dbc_synchronizer.dart';

final class SaveItemTemplateInput {
  final int? originalKey;
  final ItemTemplateEntity candidate;

  const SaveItemTemplateInput({
    required this.originalKey,
    required this.candidate,
  });
}

final class SaveItemTemplateUseCase {
  final ItemTemplateRepository _itemTemplateRepository;
  final ItemTemplateDbcSynchronizer _dbcSynchronizer;
  final ActivityLogService _activityLogService;

  SaveItemTemplateUseCase({
    required this._itemTemplateRepository,
    required DbcItemRepository dbcItemRepository,
    required this._activityLogService,
  }) : _dbcSynchronizer = ItemTemplateDbcSynchronizer(dbcItemRepository);

  Future<int> execute(
    SaveItemTemplateInput input,
  ) => EntityWrittenEvent.capture(() async {
    final originalKey = input.originalKey;
    final candidate = input.candidate;
    final int persistedKey;
    if (originalKey == null) {
      persistedKey = await _itemTemplateRepository.storeItemTemplate(candidate);
      // Use the returned key: generated duplicate retry may re-key.
      await _dbcSynchronizer.syncBestEffort(candidate, id: persistedKey);
    } else {
      await _itemTemplateRepository.updateItemTemplate(originalKey, candidate);
      persistedKey = candidate.entry;
      if (originalKey != persistedKey) {
        // The entry was renumbered: the DBC row under the old key is now
        // orphaned and must follow the item to its new ID.
        await _dbcSynchronizer.destroyBestEffort(originalKey);
      }
      await _dbcSynchronizer.syncBestEffort(candidate, id: persistedKey);
    }

    _activityLogService.publishBestEffort(
      ActivityLogEntity(
        module: 'item_template',
        actionType: originalKey == null
            ? ActivityActionType.create
            : ActivityActionType.update,
        entityName: candidate.name.isNotEmpty
            ? candidate.name
            : persistedKey.toString(),
        createdAt: DateTime.now(),
      ),
    );
    return persistedKey;
  });
}
