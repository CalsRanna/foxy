import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/npc_text_locale_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/infrastructure/database/database_transaction.dart';
import 'package:foxy/repository/npc_text_locale_repository.dart';
import 'package:foxy/repository/npc_text_repository.dart';
import 'package:foxy/use_case/activity_log/activity_log_service.dart';

final class DestroyNpcTextUseCase {
  final DatabaseTransaction _transaction;

  final NpcTextRepository _npcTextRepository;
  final NpcTextLocaleRepository _localeRepository;
  final ActivityLogService _activityLogService;
  DestroyNpcTextUseCase({
    required this._transaction,
    required this._npcTextRepository,
    required this._localeRepository,
    required this._activityLogService,
  });

  Future<void> execute(int key) => EntityWrittenEvent.capture(() async {
    await _transaction.execute(() async {
      final locales = await _localeRepository.getNpcTextLocales(key);
      for (final locale in locales) {
        await _localeRepository.destroyNpcTextLocale(
          NpcTextLocaleKey.fromEntity(locale),
        );
      }
      await _npcTextRepository.destroyNpcText(key);
    });
    _activityLogService.publishBestEffort(
      ActivityLogEntity(
        module: 'npc_text',
        actionType: ActivityActionType.delete,
        entityName: 'NpcText $key',
        createdAt: DateTime.now(),
      ),
    );
  });
}
