import 'package:foxy/feature/game_data/item/repository/dbc_item_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/feature/game_data/item/use_case/item_template_dbc_synchronizer.dart';
import 'package:foxy_core/foxy_core.dart';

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
