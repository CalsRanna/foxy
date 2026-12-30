import 'package:foxy/feature/game_data/quest/entity/quest_offer_reward_locale_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_request_items_locale_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_template_locale_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_info_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_offer_reward_locale_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_request_items_locale_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_sort_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_template_locale_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

/// Locale picker delegates for the `quest` game-data domain.
class QuestLocalePickerDelegates {
  static final instance = QuestLocalePickerDelegates._();

  static DbcLocaleFieldEditorDelegate get dbcQuestInfoInfoName =>
      instance._dbcQuestInfoInfoName;

  static DbcLocaleFieldEditorDelegate get dbcQuestSortSortName =>
      instance._dbcQuestSortSortName;

  static DatabaseLocaleEditorDelegate get questOfferReward =>
      instance._questOfferReward;

  static DatabaseLocaleEditorDelegate get questRequestItems =>
      instance._questRequestItems;

  static DatabaseLocaleEditorDelegate get questTemplateCompletedText =>
      instance._questTemplateCompletedText;

  static DatabaseLocaleEditorDelegate get questTemplateDetails =>
      instance._questTemplateDetails;

  static DatabaseLocaleEditorDelegate get questTemplateEndText =>
      instance._questTemplateEndText;

  static DatabaseLocaleEditorDelegate get questTemplateObjectives =>
      instance._questTemplateObjectives;

  static DatabaseLocaleEditorDelegate get questTemplateObjectiveText1 =>
      instance._questTemplateObjectiveText1;

  static DatabaseLocaleEditorDelegate get questTemplateObjectiveText2 =>
      instance._questTemplateObjectiveText2;

  static DatabaseLocaleEditorDelegate get questTemplateObjectiveText3 =>
      instance._questTemplateObjectiveText3;

  static DatabaseLocaleEditorDelegate get questTemplateObjectiveText4 =>
      instance._questTemplateObjectiveText4;

  static DatabaseLocaleEditorDelegate get questTemplateTitle =>
      instance._questTemplateTitle;

  late final _dbcQuestInfoInfoName = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.questInfoInfoName,
    () => GetIt.instance.get<QuestInfoRepository>(),
    (repo, id, field) => repo.getQuestInfoLocales(id, field),
    (repo, id, field, values) => repo.updateQuestInfoLocales(id, field, values),
  );

  late final _dbcQuestSortSortName = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.questSortSortName,
    () => GetIt.instance.get<QuestSortRepository>(),
    (repo, id, field) => repo.getQuestSortLocales(id, field),
    (repo, id, field, values) => repo.updateQuestSortLocales(id, field, values),
  );

  late final _questOfferReward = DatabaseLocaleEditorDelegate(
    fields: ['locale', 'rewardText'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataQuestPickerIncentiveText,
    ],
    onLoad: _loadQuestOfferRewardLocaleRows,
    onSave: (entry, changes) async {
      final repo = GetIt.instance.get<QuestOfferRewardLocaleRepository>();
      final creations = <QuestOfferRewardLocaleEntity>[];
      final updates =
          <QuestOfferRewardLocaleKey, QuestOfferRewardLocaleEntity>{};
      for (final row in changes.rows) {
        final d = row.values;
        final originalLocale = row.originalLocale;
        if (originalLocale == null) {
          creations.add(
            QuestOfferRewardLocaleEntity(
              id: entry,
              locale: d['locale'] ?? '',
              rewardText: d['rewardText'] ?? '',
            ),
          );
          continue;
        }
        final originalKey = QuestOfferRewardLocaleKey(
          id: entry,
          locale: originalLocale,
        );
        final existing = await repo.getQuestOfferRewardLocale(originalKey);
        if (existing == null) {
          throw RecordNotFoundException('record not found');
        }
        updates[originalKey] = existing.copyWith(
          locale: d['locale'] ?? '',
          rewardText: d['rewardText'] ?? '',
        );
      }
      await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
        destroy: repo.destroyQuestOfferRewardLocale,
        update: repo.updateQuestOfferRewardLocale,
        store: repo.storeQuestOfferRewardLocale,
        creations: creations,
        deletions: changes.deletedLocales
            .map(
              (locale) => QuestOfferRewardLocaleKey(id: entry, locale: locale),
            )
            .toList(),
        updates: updates,
      );
    },
  );

  late final _questRequestItems = DatabaseLocaleEditorDelegate(
    fields: ['locale', 'completionText'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataQuestPickerFinishText,
    ],
    onLoad: _loadQuestRequestItemsLocaleRows,
    onSave: (entry, changes) async {
      final repo = GetIt.instance.get<QuestRequestItemsLocaleRepository>();
      final creations = <QuestRequestItemsLocaleEntity>[];
      final updates =
          <QuestRequestItemsLocaleKey, QuestRequestItemsLocaleEntity>{};
      for (final row in changes.rows) {
        final d = row.values;
        final originalLocale = row.originalLocale;
        if (originalLocale == null) {
          creations.add(
            QuestRequestItemsLocaleEntity(
              id: entry,
              locale: d['locale'] ?? '',
              completionText: d['completionText'] ?? '',
            ),
          );
          continue;
        }
        final originalKey = QuestRequestItemsLocaleKey(
          id: entry,
          locale: originalLocale,
        );
        final existing = await repo.getQuestRequestItemsLocale(originalKey);
        if (existing == null) {
          throw RecordNotFoundException('record not found');
        }
        updates[originalKey] = existing.copyWith(
          locale: d['locale'] ?? '',
          completionText: d['completionText'] ?? '',
        );
      }
      await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
        destroy: repo.destroyQuestRequestItemsLocale,
        update: repo.updateQuestRequestItemsLocale,
        store: repo.storeQuestRequestItemsLocale,
        creations: creations,
        deletions: changes.deletedLocales
            .map(
              (locale) => QuestRequestItemsLocaleKey(id: entry, locale: locale),
            )
            .toList(),
        updates: updates,
      );
    },
  );

  late final _questTemplateCompletedText = _questTemplateField(
    'completedText',
    FoxyConstMessages.metadataQuestPickerFinishText,
  );

  late final _questTemplateDetails = _questTemplateField(
    'details',
    FoxyConstMessages.metadataQuestPickerDetails,
  );

  late final _questTemplateEndText = _questTemplateField(
    'endText',
    FoxyConstMessages.metadataQuestPickerEndText,
  );

  late final _questTemplateObjectives = _questTemplateField(
    'objectives',
    FoxyConstMessages.metadataQuestPickerObjective,
  );

  late final _questTemplateObjectiveText1 = _questTemplateField(
    'objectiveText1',
    FoxyConstMessages.metadataQuestPickerObjectiveText1,
  );

  late final _questTemplateObjectiveText2 = _questTemplateField(
    'objectiveText2',
    FoxyConstMessages.metadataQuestPickerObjectiveText2,
  );

  late final _questTemplateObjectiveText3 = _questTemplateField(
    'objectiveText3',
    FoxyConstMessages.metadataQuestPickerObjectiveText3,
  );

  late final _questTemplateObjectiveText4 = _questTemplateField(
    'objectiveText4',
    FoxyConstMessages.metadataQuestPickerObjectiveText4,
  );

  late final _questTemplateTitle = _questTemplateField(
    'title',
    FoxyConstMessages.metadataQuestPickerTitle,
  );

  QuestLocalePickerDelegates._();

  static Future<List<DatabaseLocaleRow>> _loadQuestOfferRewardLocaleRows(
    int entry,
  ) async {
    final repo = GetIt.instance.get<QuestOfferRewardLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefQuestOfferRewardLocales(id: entry),
      repo.countQuestOfferRewardLocales(id: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getQuestOfferRewardLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted({
          'locale': locale.locale,
          'rewardText': locale.rewardText,
        });
      }),
    );
  }

  static Future<List<DatabaseLocaleRow>> _loadQuestRequestItemsLocaleRows(
    int entry,
  ) async {
    final repo = GetIt.instance.get<QuestRequestItemsLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefQuestRequestItemsLocales(id: entry),
      repo.countQuestRequestItemsLocales(id: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getQuestRequestItemsLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted({
          'locale': locale.locale,
          'completionText': locale.completionText,
        });
      }),
    );
  }

  static Future<List<DatabaseLocaleRow>> _loadQuestTemplateLocaleRows(
    int entry,
  ) async {
    final repo = GetIt.instance.get<QuestTemplateLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefQuestTemplateLocales(id: entry),
      repo.countQuestTemplateLocales(id: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getQuestTemplateLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted({
          'locale': locale.locale,
          'title': locale.title,
          'details': locale.details,
          'objectives': locale.objectives,
          'endText': locale.endText,
          'completedText': locale.completedText,
          'objectiveText1': locale.objectiveText1,
          'objectiveText2': locale.objectiveText2,
          'objectiveText3': locale.objectiveText3,
          'objectiveText4': locale.objectiveText4,
        });
      }),
    );
  }

  /// quest_template_locale single-field delegate: the editor only reads
  /// and writes the [field] column.
  ///
  /// The update branch must pass only the target column to copyWith
  /// (omitted columns keep their values); the old all-column onSave must
  /// not be reused — it fills missing columns with '' and would wipe other
  /// fields.
  static DatabaseLocaleEditorDelegate _questTemplateField(
    String field,
    FoxyMessage label,
  ) {
    return DatabaseLocaleEditorDelegate(
      fields: ['locale', field],
      fieldLabels: [FoxyConstMessages.metadataCreatureTextLanguage, label],
      onLoad: _loadQuestTemplateLocaleRows,
      onSave: (entry, changes) async {
        final repo = GetIt.instance.get<QuestTemplateLocaleRepository>();
        final creations = <QuestTemplateLocaleEntity>[];
        final updates = <QuestTemplateLocaleKey, QuestTemplateLocaleEntity>{};
        for (final row in changes.rows) {
          final d = row.values;
          final originalLocale = row.originalLocale;
          if (originalLocale == null) {
            creations.add(_questTemplateLocaleFromValues(entry, d));
            continue;
          }
          final originalKey = QuestTemplateLocaleKey(
            id: entry,
            locale: originalLocale,
          );
          final existing = await repo.getQuestTemplateLocale(originalKey);
          if (existing == null) {
            throw RecordNotFoundException('record not found');
          }
          updates[originalKey] = _questTemplateLocaleCopyWith(
            existing,
            field,
            d[field] ?? '',
            d['locale'] ?? '',
          );
        }
        await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
          destroy: repo.destroyQuestTemplateLocale,
          update: repo.updateQuestTemplateLocale,
          store: repo.storeQuestTemplateLocale,
          creations: creations,
          deletions: changes.deletedLocales
              .map(
                (locale) => QuestTemplateLocaleKey(id: entry, locale: locale),
              )
              .toList(),
          updates: updates,
        );
      },
    );
  }

  static QuestTemplateLocaleEntity _questTemplateLocaleCopyWith(
    QuestTemplateLocaleEntity entity,
    String field,
    String value,
    String locale,
  ) {
    return switch (field) {
      'title' => entity.copyWith(locale: locale, title: value),
      'details' => entity.copyWith(locale: locale, details: value),
      'objectives' => entity.copyWith(locale: locale, objectives: value),
      'endText' => entity.copyWith(locale: locale, endText: value),
      'completedText' => entity.copyWith(locale: locale, completedText: value),
      'objectiveText1' => entity.copyWith(
        locale: locale,
        objectiveText1: value,
      ),
      'objectiveText2' => entity.copyWith(
        locale: locale,
        objectiveText2: value,
      ),
      'objectiveText3' => entity.copyWith(
        locale: locale,
        objectiveText3: value,
      ),
      'objectiveText4' => entity.copyWith(
        locale: locale,
        objectiveText4: value,
      ),
      _ => throw ArgumentError('unknown quest locale field: $field'),
    };
  }

  static QuestTemplateLocaleEntity _questTemplateLocaleFromValues(
    int entry,
    Map<String, String> values,
  ) {
    return QuestTemplateLocaleEntity(
      id: entry,
      locale: values['locale'] ?? '',
      title: values['title'] ?? '',
      details: values['details'] ?? '',
      objectives: values['objectives'] ?? '',
      endText: values['endText'] ?? '',
      completedText: values['completedText'] ?? '',
      objectiveText1: values['objectiveText1'] ?? '',
      objectiveText2: values['objectiveText2'] ?? '',
      objectiveText3: values['objectiveText3'] ?? '',
      objectiveText4: values['objectiveText4'] ?? '',
    );
  }
}
