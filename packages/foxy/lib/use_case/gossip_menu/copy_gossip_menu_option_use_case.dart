import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/gossip_menu_option_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/infrastructure/database/database_transaction.dart';
import 'package:foxy/repository/gossip_menu_option_locale_repository.dart';
import 'package:foxy/repository/gossip_menu_option_repository.dart';
import 'package:foxy/use_case/activity_log/activity_log_service.dart';

final class CopyGossipMenuOptionUseCase {
  final DatabaseTransaction _transaction;
  final GossipMenuOptionRepository _optionRepository;
  final GossipMenuOptionLocaleRepository _localeRepository;
  final ActivityLogService _activityLogService;

  CopyGossipMenuOptionUseCase({
    required this._transaction,
    required this._optionRepository,
    required this._localeRepository,
    required this._activityLogService,
  });

  Future<GossipMenuOptionKey> execute(GossipMenuOptionKey key) =>
      EntityWrittenEvent.capture(() async {
        final copiedKey = await _transaction.execute(() async {
          final nextKey = await _optionRepository.copyGossipMenuOption(key);
          await _localeRepository.copyGossipMenuOptionLocales(key, nextKey);
          return nextKey;
        });
        _activityLogService.publishBestEffort(
          ActivityLogEntity(
            module: 'gossip_menu_option',
            actionType: ActivityActionType.copy,
            entityName: 'GossipMenuOption ${key.menuId}/${key.optionId}',
            createdAt: DateTime.now(),
          ),
        );
        return copiedKey;
      }, sourceKey: _optionRepository.activityKey(key));
}
