import 'package:foxy/feature/game_data/dialogue/entity/npc_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/npc_text_locale_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_repository.dart';
import 'package:foxy_core/foxy_core.dart';

final class SaveNpcTextInput {
  final int? originalKey;

  final NpcTextEntity candidate;
  final NpcTextLocaleKey? originalLocaleKey;
  final NpcTextLocaleEntity? localeCandidate;
  const SaveNpcTextInput({
    required this.originalKey,
    required this.candidate,
    required this.originalLocaleKey,
    required this.localeCandidate,
  });
}

final class SaveNpcTextResult {
  final int persistedKey;

  final NpcTextLocaleKey? localeKey;
  const SaveNpcTextResult({
    required this.persistedKey,
    required this.localeKey,
  });
}

final class SaveNpcTextUseCase {
  final DatabaseTransaction _transaction;

  final NpcTextRepository _npcTextRepository;
  final NpcTextLocaleRepository _localeRepository;
  final ActivityLogService _activityLogService;
  SaveNpcTextUseCase({
    required this._transaction,
    required this._npcTextRepository,
    required this._localeRepository,
    required this._activityLogService,
  });

  Future<SaveNpcTextResult> execute(SaveNpcTextInput input) =>
      EntityWrittenEvent.capture(() async {
        final candidate = input.candidate;
        final localeCandidate = input.localeCandidate;
        final result = await _transaction.execute(() async {
          final originalKey = input.originalKey;
          final int storedKey;
          if (originalKey == null) {
            storedKey = await _npcTextRepository.storeNpcText(candidate);
          } else {
            await _npcTextRepository.updateNpcText(originalKey, candidate);
            storedKey = candidate.id;
          }

          final effectiveLocale = localeCandidate?.copyWith(id: storedKey);
          final originalLocaleKey = input.originalLocaleKey;
          if (effectiveLocale != null) {
            if (originalLocaleKey == null) {
              await _localeRepository.storeNpcTextLocale(effectiveLocale);
            } else {
              await _localeRepository.updateNpcTextLocale(
                originalLocaleKey,
                effectiveLocale,
              );
            }
          } else if (originalLocaleKey != null) {
            await _localeRepository.destroyNpcTextLocale(originalLocaleKey);
          }
          return SaveNpcTextResult(
            persistedKey: storedKey,
            localeKey: effectiveLocale == null
                ? null
                : NpcTextLocaleKey.fromEntity(effectiveLocale),
          );
        });

        _activityLogService.publishBestEffort(
          ActivityLogEntity(
            module: 'npc_text',
            actionType: input.originalKey == null
                ? ActivityActionType.create
                : ActivityActionType.update,
            entityName: 'NpcText ${result.persistedKey}',
            createdAt: DateTime.now(),
          ),
        );
        return result;
      });
}
