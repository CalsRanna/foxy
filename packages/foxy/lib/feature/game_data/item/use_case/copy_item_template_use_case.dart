import 'package:foxy/feature/game_data/item/repository/dbc_item_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/feature/game_data/item/use_case/item_template_dbc_synchronizer.dart';
import 'package:foxy_core/foxy_core.dart';

final class CopyItemTemplateUseCase {
  final ItemTemplateRepository _itemTemplateRepository;
  final ItemTemplateDbcSynchronizer _dbcSynchronizer;
  final ActivityLogService _activityLogService;

  CopyItemTemplateUseCase({
    required this._itemTemplateRepository,
    required DbcItemRepository dbcItemRepository,
    required this._activityLogService,
  }) : _dbcSynchronizer = ItemTemplateDbcSynchronizer(dbcItemRepository);

  Future<int> execute(int key) => EntityWrittenEvent.capture(() async {
    final copiedKey = await _itemTemplateRepository.copyItemTemplate(key);
    final copied = await _itemTemplateRepository.getItemTemplate(copiedKey);
    if (copied != null) {
      await _dbcSynchronizer.syncBestEffort(copied, id: copiedKey);
    }

    final source = await _itemTemplateRepository.getItemTemplate(key);
    final entityName = source != null && source.name.isNotEmpty
        ? source.name
        : key.toString();
    _activityLogService.publishBestEffort(
      ActivityLogEntity(
        module: 'item_template',
        actionType: ActivityActionType.copy,
        entityName: entityName,
        createdAt: DateTime.now(),
      ),
    );
    return copiedKey;
  }, sourceKey: _itemTemplateRepository.activityKey(key));
}
