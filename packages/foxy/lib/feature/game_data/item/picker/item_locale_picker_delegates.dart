import 'package:foxy/feature/game_data/item/entity/item_template_locale_entity.dart';
import 'package:foxy/feature/game_data/item/repository/currency_category_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_random_properties_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_random_suffix_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_set_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_locale_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

/// Locale picker delegates for the `item` game-data domain.
class ItemLocalePickerDelegates {
  static final instance = ItemLocalePickerDelegates._();

  static DbcLocaleFieldEditorDelegate get dbcCurrencyCategoryName =>
      instance._dbcCurrencyCategoryName;

  static DbcLocaleFieldEditorDelegate get dbcItemRandomPropertiesName =>
      instance._dbcItemRandomPropertiesName;

  static DbcLocaleFieldEditorDelegate get dbcItemRandomSuffixName =>
      instance._dbcItemRandomSuffixName;

  static DbcLocaleFieldEditorDelegate get dbcItemSetName =>
      instance._dbcItemSetName;

  static DatabaseLocaleEditorDelegate get itemDescription =>
      instance._itemDescription;

  static DatabaseLocaleEditorDelegate get itemName => instance._itemName;

  late final _dbcCurrencyCategoryName =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.currencyCategoryName,
        () => GetIt.instance.get<CurrencyCategoryRepository>(),
        (repo, id, field) => repo.getCurrencyCategoryLocales(id, field),
        (repo, id, field, values) =>
            repo.updateCurrencyCategoryLocales(id, field, values),
      );

  late final _dbcItemRandomPropertiesName =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.itemRandomPropertiesName,
        () => GetIt.instance.get<ItemRandomPropertiesRepository>(),
        (repo, id, field) => repo.getItemRandomPropertiesLocales(id, field),
        (repo, id, field, values) =>
            repo.updateItemRandomPropertiesLocales(id, field, values),
      );

  late final _dbcItemRandomSuffixName =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.itemRandomSuffixName,
        () => GetIt.instance.get<ItemRandomSuffixRepository>(),
        (repo, id, field) => repo.getItemRandomSuffixLocales(id, field),
        (repo, id, field, values) =>
            repo.updateItemRandomSuffixLocales(id, field, values),
      );

  late final _dbcItemSetName = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.itemSetName,
    () => GetIt.instance.get<ItemSetRepository>(),
    (repo, id, field) => repo.getItemSetLocales(id, field),
    (repo, id, field, values) => repo.updateItemSetLocales(id, field, values),
  );

  late final _itemDescription = DatabaseLocaleEditorDelegate(
    fields: ['locale', 'description'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataItemPickerDescription,
    ],
    onLoad: (entry) => _loadItemTemplateLocaleRows(
      entry,
      (locale) => {'locale': locale.locale, 'description': locale.description},
    ),
    onSave: (entry, changes) async {
      final repo = GetIt.instance.get<ItemTemplateLocaleRepository>();
      final creations = <ItemTemplateLocaleEntity>[];
      final updates = <ItemTemplateLocaleKey, ItemTemplateLocaleEntity>{};
      for (final row in changes.rows) {
        final d = row.values;
        final originalLocale = row.originalLocale;
        if (originalLocale == null) {
          creations.add(
            ItemTemplateLocaleEntity(
              id: entry,
              locale: d['locale'] ?? '',
              description: d['description'] ?? '',
            ),
          );
          continue;
        }
        final originalKey = ItemTemplateLocaleKey(
          id: entry,
          locale: originalLocale,
        );
        final existing = await repo.getItemTemplateLocale(originalKey);
        if (existing == null) {
          throw RecordNotFoundException('record not found');
        }
        updates[originalKey] = existing.copyWith(
          locale: d['locale'] ?? '',
          description: d['description'] ?? '',
        );
      }
      await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
        destroy: repo.destroyItemTemplateLocale,
        update: repo.updateItemTemplateLocale,
        store: repo.storeItemTemplateLocale,
        creations: creations,
        deletions: changes.deletedLocales
            .map((locale) => ItemTemplateLocaleKey(id: entry, locale: locale))
            .toList(),
        updates: updates,
      );
    },
  );

  late final _itemName = DatabaseLocaleEditorDelegate(
    fields: ['locale', 'name'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataCreaturePickerName,
    ],
    onLoad: (entry) => _loadItemTemplateLocaleRows(
      entry,
      (locale) => {'locale': locale.locale, 'name': locale.name},
    ),
    onSave: (entry, changes) async {
      final repo = GetIt.instance.get<ItemTemplateLocaleRepository>();
      final creations = <ItemTemplateLocaleEntity>[];
      final updates = <ItemTemplateLocaleKey, ItemTemplateLocaleEntity>{};
      for (final row in changes.rows) {
        final d = row.values;
        final originalLocale = row.originalLocale;
        if (originalLocale == null) {
          creations.add(
            ItemTemplateLocaleEntity(
              id: entry,
              locale: d['locale'] ?? '',
              name: d['name'] ?? '',
            ),
          );
          continue;
        }
        final originalKey = ItemTemplateLocaleKey(
          id: entry,
          locale: originalLocale,
        );
        final existing = await repo.getItemTemplateLocale(originalKey);
        if (existing == null) {
          throw RecordNotFoundException('record not found');
        }
        updates[originalKey] = existing.copyWith(
          locale: d['locale'] ?? '',
          name: d['name'] ?? '',
        );
      }
      await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
        destroy: repo.destroyItemTemplateLocale,
        update: repo.updateItemTemplateLocale,
        store: repo.storeItemTemplateLocale,
        creations: creations,
        deletions: changes.deletedLocales
            .map((locale) => ItemTemplateLocaleKey(id: entry, locale: locale))
            .toList(),
        updates: updates,
      );
    },
  );

  ItemLocalePickerDelegates._();

  static Future<List<DatabaseLocaleRow>> _loadItemTemplateLocaleRows(
    int entry,
    Map<String, String> Function(ItemTemplateLocaleEntity locale) valuesOf,
  ) async {
    final repo = GetIt.instance.get<ItemTemplateLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefItemTemplateLocales(id: entry),
      repo.countItemTemplateLocales(id: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getItemTemplateLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted(valuesOf(locale));
      }),
    );
  }
}
