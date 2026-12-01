import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/repository/dbc_item_repository.dart';
import 'package:foxy/repository/item_template_repository.dart';
import 'package:foxy/use_case/activity_log/activity_log_service.dart';
import 'package:foxy/use_case/item_template/item_template_dbc_synchronizer.dart';

final class DestroyItemTemplateUseCase {
  final ItemTemplateRepository _itemTemplateRepository;
  final ItemTemplateDbcSynchronizer _dbcSynchronizer;
  final ActivityLogService _activityLogService;

  DestroyItemTemplateUseCase({
    required this._itemTemplateRepository,
    required DbcItemRepository dbcItemRepository,
    required this._activityLogService,
  }) : _dbcSynchronizer = ItemTemplateDbcSynchronizer(dbcItemRepository);

  Future<void> execute(int key) => EntityWrittenEvent.capture(() async {
    final record = await _itemTemplateRepository.getItemTemplate(key);
    await _itemTemplateRepository.destroyItemTemplate(key);
    await _dbcSynchronizer.destroyBestEffort(key);

    final entityName = record != null && record.name.isNotEmpty
        ? record.name
        : key.toString();
    _activityLogService.publishBestEffort(
      ActivityLogEntity(
        module: 'item_template',
        actionType: ActivityActionType.delete,
        entityName: entityName,
        createdAt: DateTime.now(),
      ),
    );
  });
}
