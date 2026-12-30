import 'package:foxy/feature/game_data/creature/entity/creature_template_locale_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_locale_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/trainer_locale_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_locale_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_text_locale_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/trainer_locale_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

/// Locale picker delegates for the `creature` game-data domain.
class CreatureLocalePickerDelegates {
  static final instance = CreatureLocalePickerDelegates._();

  static DatabaseLocaleEditorDelegate get creatureTemplateName =>
      instance._creatureTemplateName;

  static DatabaseLocaleEditorDelegate get creatureTemplateTitle =>
      instance._creatureTemplateTitle;

  static CompositeKeyLocaleEditorDelegate get creatureTextText =>
      instance._creatureTextText;

  static DatabaseLocaleEditorDelegate get trainerGreeting =>
      instance._trainerGreeting;

  late final _creatureTemplateName = _creatureTemplateField(
    'name',
    FoxyConstMessages.metadataCreaturePickerName,
  );

  late final _creatureTemplateTitle = _creatureTemplateField(
    'title',
    FoxyConstMessages.metadataCreaturePickerTitle,
  );

  late final _creatureTextText = CompositeKeyLocaleEditorDelegate(
    fields: ['locale', 'text'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataCreaturePickerLineText,
    ],
    onLoad: (key) => _loadCreatureTextLocaleRows(key as CreatureTextKey),
    onSave: (key, changes) =>
        _saveCreatureTextLocaleRows(key as CreatureTextKey, changes),
  );

  late final _trainerGreeting = DatabaseLocaleEditorDelegate(
    fields: ['locale', 'greetingLang'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataCreaturePickerGreeting,
    ],
    onLoad: _loadTrainerLocaleRows,
    onSave: (entry, changes) async {
      final repo = GetIt.instance.get<TrainerLocaleRepository>();
      final creations = <TrainerLocaleEntity>[];
      final updates = <TrainerLocaleKey, TrainerLocaleEntity>{};
      for (final row in changes.rows) {
        final d = row.values;
        final originalLocale = row.originalLocale;
        if (originalLocale == null) {
          creations.add(
            TrainerLocaleEntity(
              id: entry,
              locale: d['locale'] ?? '',
              greetingLang: d['greetingLang'] ?? '',
            ),
          );
          continue;
        }
        final originalKey = TrainerLocaleKey(id: entry, locale: originalLocale);
        final existing = await repo.getTrainerLocale(originalKey);
        if (existing == null) {
          throw RecordNotFoundException('record not found');
        }
        updates[originalKey] = existing.copyWith(
          locale: d['locale'] ?? '',
          greetingLang: d['greetingLang'] ?? '',
        );
      }
      await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
        destroy: repo.destroyTrainerLocale,
        update: repo.updateTrainerLocale,
        store: repo.storeTrainerLocale,
        creations: creations,
        deletions: changes.deletedLocales
            .map((locale) => TrainerLocaleKey(id: entry, locale: locale))
            .toList(),
        updates: updates,
      );
    },
  );

  CreatureLocalePickerDelegates._();

  /// creature_template_locale single-field delegate: the editor only reads
  /// and writes the [field] column.
  static DatabaseLocaleEditorDelegate _creatureTemplateField(
    String field,
    FoxyMessage label,
  ) {
    return DatabaseLocaleEditorDelegate(
      fields: ['locale', field],
      fieldLabels: [FoxyConstMessages.metadataCreatureTextLanguage, label],
      onLoad: _loadCreatureTemplateLocaleRows,
      onSave: (entry, changes) async {
        final repo = GetIt.instance.get<CreatureTemplateLocaleRepository>();
        final creations = <CreatureTemplateLocaleEntity>[];
        final updates =
            <CreatureTemplateLocaleKey, CreatureTemplateLocaleEntity>{};
        for (final row in changes.rows) {
          final d = row.values;
          final originalLocale = row.originalLocale;
          if (originalLocale == null) {
            creations.add(
              CreatureTemplateLocaleEntity(
                entry: entry,
                locale: d['locale'] ?? '',
                name: field == 'name' ? (d['name'] ?? '') : '',
                title: field == 'title' ? (d['title'] ?? '') : '',
              ),
            );
            continue;
          }
          final originalKey = CreatureTemplateLocaleKey(
            entry: entry,
            locale: originalLocale,
          );
          final existing = await repo.getCreatureTemplateLocale(originalKey);
          if (existing == null) {
            throw RecordNotFoundException('record not found');
          }
          updates[originalKey] = _creatureTemplateLocaleCopyWith(
            existing,
            field,
            d[field] ?? '',
            d['locale'] ?? '',
          );
        }
        await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
          destroy: repo.destroyCreatureTemplateLocale,
          update: repo.updateCreatureTemplateLocale,
          store: repo.storeCreatureTemplateLocale,
          creations: creations,
          deletions: changes.deletedLocales
              .map(
                (locale) =>
                    CreatureTemplateLocaleKey(entry: entry, locale: locale),
              )
              .toList(),
          updates: updates,
        );
      },
    );
  }

  static CreatureTemplateLocaleEntity _creatureTemplateLocaleCopyWith(
    CreatureTemplateLocaleEntity entity,
    String field,
    String value,
    String locale,
  ) {
    return switch (field) {
      'name' => entity.copyWith(locale: locale, name: value),
      'title' => entity.copyWith(locale: locale, title: value),
      _ => throw ArgumentError('unknown creature locale field: $field'),
    };
  }

  static Future<List<DatabaseLocaleRow>> _loadCreatureTemplateLocaleRows(
    int entry,
  ) async {
    final repo = GetIt.instance.get<CreatureTemplateLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefCreatureTemplateLocales(entry: entry),
      repo.countCreatureTemplateLocales(entry: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getCreatureTemplateLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted({
          'locale': locale.locale,
          'name': locale.name,
          'title': locale.title,
        });
      }),
    );
  }

  static Future<List<DatabaseLocaleRow>> _loadCreatureTextLocaleRows(
    CreatureTextKey key,
  ) async {
    final repo = GetIt.instance.get<CreatureTextLocaleRepository>();
    final locales = await repo.getCreatureTextLocalesForText(key);
    return locales
        .map(
          (locale) => DatabaseLocaleRow.persisted({
            'locale': locale.locale,
            'text': locale.text,
          }),
        )
        .toList();
  }

  static Future<List<DatabaseLocaleRow>> _loadTrainerLocaleRows(
    int entry,
  ) async {
    final repo = GetIt.instance.get<TrainerLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefTrainerLocales(id: entry),
      repo.countTrainerLocales(id: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getTrainerLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted({
          'locale': locale.locale,
          'greetingLang': locale.greetingLang,
        });
      }),
    );
  }

  static Future<void> _saveCreatureTextLocaleRows(
    CreatureTextKey key,
    DatabaseLocaleChanges changes,
  ) async {
    final repo = GetIt.instance.get<CreatureTextLocaleRepository>();
    final creations = <CreatureTextLocaleEntity>[];
    final updates = <CreatureTextLocaleKey, CreatureTextLocaleEntity>{};
    for (final row in changes.rows) {
      final d = row.values;
      final originalLocale = row.originalLocale;
      if (originalLocale == null) {
        creations.add(
          CreatureTextLocaleEntity(
            creatureId: key.creatureId,
            groupId: key.groupId,
            id: key.id,
            locale: d['locale'] ?? '',
            text: d['text'] ?? '',
          ),
        );
        continue;
      }
      final originalKey = CreatureTextLocaleKey(
        creatureId: key.creatureId,
        groupId: key.groupId,
        id: key.id,
        locale: originalLocale,
      );
      final existing = await repo.getCreatureTextLocale(originalKey);
      if (existing == null) {
        throw RecordNotFoundException('record not found');
      }
      updates[originalKey] = existing.copyWith(
        locale: d['locale'] ?? '',
        text: d['text'] ?? '',
      );
    }
    await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
      destroy: repo.destroyCreatureTextLocale,
      update: repo.updateCreatureTextLocale,
      store: repo.storeCreatureTextLocale,
      creations: creations,
      deletions: changes.deletedLocales
          .map(
            (locale) => CreatureTextLocaleKey(
              creatureId: key.creatureId,
              groupId: key.groupId,
              id: key.id,
              locale: locale,
            ),
          )
          .toList(),
      updates: updates,
    );
  }
}
