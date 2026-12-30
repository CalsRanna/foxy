import 'package:foxy/feature/game_data/world/entity/achievement_reward_locale_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_locale_entity.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_category_repository.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_criteria_repository.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_repository.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_reward_locale_repository.dart';
import 'package:foxy/feature/game_data/world/repository/area_table_repository.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_template_locale_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

/// Locale picker delegates for the `world` game-data domain.
class WorldLocalePickerDelegates {
  static final instance = WorldLocalePickerDelegates._();

  static DatabaseLocaleEditorDelegate get achievementRewardBody =>
      instance._achievementRewardBody;

  static DatabaseLocaleEditorDelegate get achievementRewardSubject =>
      instance._achievementRewardSubject;

  static DbcLocaleFieldEditorDelegate get dbcAchievementCategoryName =>
      instance._dbcAchievementCategoryName;

  static DbcLocaleFieldEditorDelegate get dbcAchievementCriteriaDescription =>
      instance._dbcAchievementCriteriaDescription;

  static DbcLocaleFieldEditorDelegate get dbcAchievementDescription =>
      instance._dbcAchievementDescription;

  static DbcLocaleFieldEditorDelegate get dbcAchievementReward =>
      instance._dbcAchievementReward;

  static DbcLocaleFieldEditorDelegate get dbcAchievementTitle =>
      instance._dbcAchievementTitle;

  static DbcLocaleFieldEditorDelegate get dbcAreaTableAreaName =>
      instance._dbcAreaTableAreaName;

  static DbcLocaleFieldEditorDelegate get dbcFactionDescription =>
      instance._dbcFactionDescription;

  static DbcLocaleFieldEditorDelegate get dbcFactionName =>
      instance._dbcFactionName;

  static DatabaseLocaleEditorDelegate get gameObjectCaption =>
      instance._gameObjectCaption;

  static DatabaseLocaleEditorDelegate get gameObjectName =>
      instance._gameObjectName;

  late final _achievementRewardBody = _achievementRewardField(
    'text',
    FoxyConstMessages.metadataWorldPickerMailBody,
  );

  late final _achievementRewardSubject = _achievementRewardField(
    'subject',
    FoxyConstMessages.metadataReferencePickerMailTheme,
  );

  late final _dbcAchievementCategoryName =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.achievementCategoryName,
        () => GetIt.instance.get<AchievementCategoryRepository>(),
        (repo, id, field) => repo.getAchievementCategoryLocales(id, field),
        (repo, id, field, values) =>
            repo.updateAchievementCategoryLocales(id, field, values),
      );

  late final _dbcAchievementCriteriaDescription =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.achievementCriteriaDescription,
        () => GetIt.instance.get<AchievementCriteriaRepository>(),
        (repo, id, field) => repo.getAchievementCriteriaLocales(id, field),
        (repo, id, field, values) =>
            repo.updateAchievementCriteriaLocales(id, field, values),
      );

  late final _dbcAchievementDescription =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.achievementDescription,
        () => GetIt.instance.get<AchievementRepository>(),
        (repo, id, field) => repo.getAchievementLocales(id, field),
        (repo, id, field, values) =>
            repo.updateAchievementLocales(id, field, values),
      );

  late final _dbcAchievementReward = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.achievementReward,
    () => GetIt.instance.get<AchievementRepository>(),
    (repo, id, field) => repo.getAchievementLocales(id, field),
    (repo, id, field, values) =>
        repo.updateAchievementLocales(id, field, values),
  );

  // ---------------------------------------------------------------------------
  // DBC wide-table locale fields (one independent Delegate per field)
  // ---------------------------------------------------------------------------

  late final _dbcAchievementTitle = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.achievementTitle,
    () => GetIt.instance.get<AchievementRepository>(),
    (repo, id, field) => repo.getAchievementLocales(id, field),
    (repo, id, field, values) =>
        repo.updateAchievementLocales(id, field, values),
  );

  late final _dbcAreaTableAreaName = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.areaTableAreaName,
    () => GetIt.instance.get<AreaTableRepository>(),
    (repo, id, field) => repo.getAreaTableLocales(id, field),
    (repo, id, field, values) => repo.updateAreaTableLocales(id, field, values),
  );

  late final _dbcFactionDescription =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.factionDescription,
        () => GetIt.instance.get<DbcFactionRepository>(),
        (repo, id, field) => repo.getDbcFactionLocales(id, field),
        (repo, id, field, values) =>
            repo.updateDbcFactionLocales(id, field, values),
      );

  late final _dbcFactionName = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.factionName,
    () => GetIt.instance.get<DbcFactionRepository>(),
    (repo, id, field) => repo.getDbcFactionLocales(id, field),
    (repo, id, field, values) =>
        repo.updateDbcFactionLocales(id, field, values),
  );

  late final _gameObjectCaption = DatabaseLocaleEditorDelegate(
    fields: ['locale', 'castBarCaption'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataWorldPickerReadBarShowText,
    ],
    onLoad: (entry) => _loadGameObjectTemplateLocaleRows(
      entry,
      (locale) => {
        'locale': locale.locale,
        'castBarCaption': locale.castBarCaption,
      },
    ),
    onSave: (entry, changes) async {
      final repo = GetIt.instance.get<GameObjectTemplateLocaleRepository>();
      final creations = <GameObjectTemplateLocaleEntity>[];
      final updates =
          <GameObjectTemplateLocaleKey, GameObjectTemplateLocaleEntity>{};
      for (final row in changes.rows) {
        final d = row.values;
        final originalLocale = row.originalLocale;
        if (originalLocale == null) {
          creations.add(
            GameObjectTemplateLocaleEntity(
              entry: entry,
              locale: d['locale'] ?? '',
              castBarCaption: d['castBarCaption'] ?? '',
            ),
          );
          continue;
        }
        final originalKey = GameObjectTemplateLocaleKey(
          entry: entry,
          locale: originalLocale,
        );
        final existing = await repo.getGameObjectTemplateLocale(originalKey);
        if (existing == null) {
          throw RecordNotFoundException('record not found');
        }
        updates[originalKey] = existing.copyWith(
          locale: d['locale'] ?? '',
          castBarCaption: d['castBarCaption'] ?? '',
        );
      }
      await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
        destroy: repo.destroyGameObjectTemplateLocale,
        update: repo.updateGameObjectTemplateLocale,
        store: repo.storeGameObjectTemplateLocale,
        creations: creations,
        deletions: changes.deletedLocales
            .map(
              (locale) =>
                  GameObjectTemplateLocaleKey(entry: entry, locale: locale),
            )
            .toList(),
        updates: updates,
      );
    },
  );

  late final _gameObjectName = DatabaseLocaleEditorDelegate(
    fields: ['locale', 'name'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataCreaturePickerName,
    ],
    onLoad: (entry) => _loadGameObjectTemplateLocaleRows(
      entry,
      (locale) => {'locale': locale.locale, 'name': locale.name},
    ),
    onSave: (entry, changes) async {
      final repo = GetIt.instance.get<GameObjectTemplateLocaleRepository>();
      final creations = <GameObjectTemplateLocaleEntity>[];
      final updates =
          <GameObjectTemplateLocaleKey, GameObjectTemplateLocaleEntity>{};
      for (final row in changes.rows) {
        final d = row.values;
        final originalLocale = row.originalLocale;
        if (originalLocale == null) {
          creations.add(
            GameObjectTemplateLocaleEntity(
              entry: entry,
              locale: d['locale'] ?? '',
              name: d['name'] ?? '',
            ),
          );
          continue;
        }
        final originalKey = GameObjectTemplateLocaleKey(
          entry: entry,
          locale: originalLocale,
        );
        final existing = await repo.getGameObjectTemplateLocale(originalKey);
        if (existing == null) {
          throw RecordNotFoundException('record not found');
        }
        updates[originalKey] = existing.copyWith(
          locale: d['locale'] ?? '',
          name: d['name'] ?? '',
        );
      }
      await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
        destroy: repo.destroyGameObjectTemplateLocale,
        update: repo.updateGameObjectTemplateLocale,
        store: repo.storeGameObjectTemplateLocale,
        creations: creations,
        deletions: changes.deletedLocales
            .map(
              (locale) =>
                  GameObjectTemplateLocaleKey(entry: entry, locale: locale),
            )
            .toList(),
        updates: updates,
      );
    },
  );

  WorldLocalePickerDelegates._();

  static DatabaseLocaleEditorDelegate _achievementRewardField(
    String field,
    FoxyMessage label,
  ) {
    return DatabaseLocaleEditorDelegate(
      fields: ['locale', field],
      fieldLabels: [FoxyConstMessages.metadataCreatureTextLanguage, label],
      onLoad: _loadAchievementRewardLocaleRows,
      onSave: (entry, changes) async {
        final repo = GetIt.instance.get<AchievementRewardLocaleRepository>();
        final creations = <AchievementRewardLocaleEntity>[];
        final updates =
            <AchievementRewardLocaleKey, AchievementRewardLocaleEntity>{};
        for (final row in changes.rows) {
          final d = row.values;
          final originalLocale = row.originalLocale;
          if (originalLocale == null) {
            creations.add(
              AchievementRewardLocaleEntity(
                id: entry,
                locale: d['locale'] ?? '',
                subject: field == 'subject' ? (d['subject'] ?? '') : '',
                text: field == 'text' ? (d['text'] ?? '') : '',
              ),
            );
            continue;
          }
          final originalKey = AchievementRewardLocaleKey(
            id: entry,
            locale: originalLocale,
          );
          final existing = await repo.getAchievementRewardLocale(originalKey);
          if (existing == null) {
            throw RecordNotFoundException('record not found');
          }
          updates[originalKey] = existing.copyWith(
            locale: d['locale'] ?? '',
            subject: field == 'subject' ? (d['subject'] ?? '') : null,
            text: field == 'text' ? (d['text'] ?? '') : null,
          );
        }
        await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
          destroy: repo.destroyAchievementRewardLocale,
          update: repo.updateAchievementRewardLocale,
          store: repo.storeAchievementRewardLocale,
          creations: creations,
          deletions: changes.deletedLocales
              .map(
                (locale) =>
                    AchievementRewardLocaleKey(id: entry, locale: locale),
              )
              .toList(),
          updates: updates,
        );
      },
    );
  }

  static Future<List<DatabaseLocaleRow>> _loadAchievementRewardLocaleRows(
    int id,
  ) async {
    final rows = await GetIt.instance
        .get<AchievementRewardLocaleRepository>()
        .getAchievementRewardLocales(id);
    return rows
        .map(
          (row) => DatabaseLocaleRow.persisted({
            'locale': row.locale,
            'subject': row.subject,
            'text': row.text,
          }),
        )
        .toList();
  }

  static Future<List<DatabaseLocaleRow>> _loadGameObjectTemplateLocaleRows(
    int entry,
    Map<String, String> Function(GameObjectTemplateLocaleEntity locale)
    valuesOf,
  ) async {
    final repo = GetIt.instance.get<GameObjectTemplateLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefGameObjectTemplateLocales(entry: entry),
      repo.countGameObjectTemplateLocales(entry: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getGameObjectTemplateLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted(valuesOf(locale));
      }),
    );
  }
}
