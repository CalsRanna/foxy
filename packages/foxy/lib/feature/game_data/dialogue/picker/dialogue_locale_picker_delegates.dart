import 'package:foxy/feature/game_data/dialogue/entity/broadcast_text_locale_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_locale_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/npc_text_locale_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/page_text_locale_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/broadcast_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_data_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/page_text_locale_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

/// Locale picker delegates for the `dialogue` game-data domain.
class DialogueLocalePickerDelegates {
  static final instance = DialogueLocalePickerDelegates._();

  static DatabaseLocaleEditorDelegate get broadcastTextFemaleText =>
      instance._broadcastTextFemaleText;

  static DatabaseLocaleEditorDelegate get broadcastTextMaleText =>
      instance._broadcastTextMaleText;

  static DbcLocaleFieldEditorDelegate get dbcEmotesTextDataText =>
      instance._dbcEmotesTextDataText;

  static CompositeKeyLocaleEditorDelegate get gossipMenuOptionBoxText =>
      instance._gossipMenuOptionBoxText;

  static CompositeKeyLocaleEditorDelegate get gossipMenuOptionOptionText =>
      instance._gossipMenuOptionOptionText;

  static DatabaseLocaleEditorDelegate get npcTextText00 =>
      instance._npcTextText00;

  static DatabaseLocaleEditorDelegate get npcTextText01 =>
      instance._npcTextText01;

  static DatabaseLocaleEditorDelegate get npcTextText10 =>
      instance._npcTextText10;

  static DatabaseLocaleEditorDelegate get npcTextText11 =>
      instance._npcTextText11;

  static DatabaseLocaleEditorDelegate get npcTextText20 =>
      instance._npcTextText20;

  static DatabaseLocaleEditorDelegate get npcTextText21 =>
      instance._npcTextText21;

  static DatabaseLocaleEditorDelegate get npcTextText30 =>
      instance._npcTextText30;

  static DatabaseLocaleEditorDelegate get npcTextText31 =>
      instance._npcTextText31;

  static DatabaseLocaleEditorDelegate get npcTextText40 =>
      instance._npcTextText40;

  static DatabaseLocaleEditorDelegate get npcTextText41 =>
      instance._npcTextText41;

  static DatabaseLocaleEditorDelegate get npcTextText50 =>
      instance._npcTextText50;

  static DatabaseLocaleEditorDelegate get npcTextText51 =>
      instance._npcTextText51;

  static DatabaseLocaleEditorDelegate get npcTextText60 =>
      instance._npcTextText60;

  static DatabaseLocaleEditorDelegate get npcTextText61 =>
      instance._npcTextText61;

  static DatabaseLocaleEditorDelegate get npcTextText70 =>
      instance._npcTextText70;

  static DatabaseLocaleEditorDelegate get npcTextText71 =>
      instance._npcTextText71;

  static DatabaseLocaleEditorDelegate get pageTextText =>
      instance._pageTextText;

  late final _broadcastTextFemaleText = _broadcastTextField(
    'femaleText',
    FoxyConstMessages.metadataBroadcastTextFemaleText,
  );

  late final _broadcastTextMaleText = _broadcastTextField(
    'maleText',
    FoxyConstMessages.metadataBroadcastTextMaleText,
  );

  late final _dbcEmotesTextDataText =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.emotesTextDataText,
        () => GetIt.instance.get<EmoteTextDataRepository>(),
        (repo, id, field) => repo.getEmoteTextDataLocales(id, field),
        (repo, id, field, values) =>
            repo.updateEmoteTextDataLocales(id, field, values),
      );

  late final _gossipMenuOptionBoxText = CompositeKeyLocaleEditorDelegate(
    fields: ['locale', 'boxText'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataDialoguePickerConfirmText,
    ],
    onLoad: (key) =>
        _loadGossipMenuOptionLocaleRows(key as GossipMenuOptionKey),
    onSave: (key, changes) => _saveGossipMenuOptionLocaleField(
      key as GossipMenuOptionKey,
      changes,
      'boxText',
    ),
  );

  late final _gossipMenuOptionOptionText = CompositeKeyLocaleEditorDelegate(
    fields: ['locale', 'optionText'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataGossipMenuOptionOptionText,
    ],
    onLoad: (key) =>
        _loadGossipMenuOptionLocaleRows(key as GossipMenuOptionKey),
    onSave: (key, changes) => _saveGossipMenuOptionLocaleField(
      key as GossipMenuOptionKey,
      changes,
      'optionText',
    ),
  );

  late final _npcTextText00 = _npcTextField(
    'text00',
    FoxyConstMessages.metadataDialoguePickerText00,
  );

  late final _npcTextText01 = _npcTextField(
    'text01',
    FoxyConstMessages.metadataDialoguePickerText01,
  );

  late final _npcTextText10 = _npcTextField(
    'text10',
    FoxyConstMessages.metadataDialoguePickerText10,
  );

  late final _npcTextText11 = _npcTextField(
    'text11',
    FoxyConstMessages.metadataDialoguePickerText11,
  );

  late final _npcTextText20 = _npcTextField(
    'text20',
    FoxyConstMessages.metadataDialoguePickerText20,
  );

  late final _npcTextText21 = _npcTextField(
    'text21',
    FoxyConstMessages.metadataDialoguePickerText21,
  );

  late final _npcTextText30 = _npcTextField(
    'text30',
    FoxyConstMessages.metadataDialoguePickerText30,
  );

  late final _npcTextText31 = _npcTextField(
    'text31',
    FoxyConstMessages.metadataDialoguePickerText31,
  );

  late final _npcTextText40 = _npcTextField(
    'text40',
    FoxyConstMessages.metadataDialoguePickerText40,
  );

  late final _npcTextText41 = _npcTextField(
    'text41',
    FoxyConstMessages.metadataDialoguePickerText41,
  );

  late final _npcTextText50 = _npcTextField(
    'text50',
    FoxyConstMessages.metadataDialoguePickerText50,
  );

  late final _npcTextText51 = _npcTextField(
    'text51',
    FoxyConstMessages.metadataDialoguePickerText51,
  );

  late final _npcTextText60 = _npcTextField(
    'text60',
    FoxyConstMessages.metadataDialoguePickerText60,
  );

  late final _npcTextText61 = _npcTextField(
    'text61',
    FoxyConstMessages.metadataDialoguePickerText61,
  );

  late final _npcTextText70 = _npcTextField(
    'text70',
    FoxyConstMessages.metadataDialoguePickerText70,
  );

  late final _npcTextText71 = _npcTextField(
    'text71',
    FoxyConstMessages.metadataDialoguePickerText71,
  );

  late final _pageTextText = DatabaseLocaleEditorDelegate(
    fields: ['locale', 'text'],
    fieldLabels: [
      FoxyConstMessages.metadataCreatureTextLanguage,
      FoxyConstMessages.metadataDialoguePickerDisplayText,
    ],
    onLoad: _loadPageTextLocaleRows,
    onSave: (entry, changes) async {
      final repo = GetIt.instance.get<PageTextLocaleRepository>();
      final creations = <PageTextLocaleEntity>[];
      final updates = <PageTextLocaleKey, PageTextLocaleEntity>{};
      for (final row in changes.rows) {
        final d = row.values;
        final originalLocale = row.originalLocale;
        if (originalLocale == null) {
          creations.add(
            PageTextLocaleEntity(
              id: entry,
              locale: d['locale'] ?? '',
              text: d['text'] ?? '',
            ),
          );
          continue;
        }
        final originalKey = PageTextLocaleKey(
          id: entry,
          locale: originalLocale,
        );
        final existing = await repo.getPageTextLocale(originalKey);
        if (existing == null) {
          throw RecordNotFoundException('record not found');
        }
        updates[originalKey] = existing.copyWith(
          locale: d['locale'] ?? '',
          text: d['text'] ?? '',
        );
      }
      await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
        destroy: repo.destroyPageTextLocale,
        update: repo.updatePageTextLocale,
        store: repo.storePageTextLocale,
        creations: creations,
        deletions: changes.deletedLocales
            .map((locale) => PageTextLocaleKey(id: entry, locale: locale))
            .toList(),
        updates: updates,
      );
    },
  );

  DialogueLocalePickerDelegates._();

  static DatabaseLocaleEditorDelegate _broadcastTextField(
    String field,
    FoxyMessage label,
  ) {
    return DatabaseLocaleEditorDelegate(
      fields: ['locale', field],
      fieldLabels: [FoxyConstMessages.metadataCreatureTextLanguage, label],
      onLoad: _loadBroadcastTextLocaleRows,
      onSave: (entry, changes) async {
        final repo = GetIt.instance.get<BroadcastTextLocaleRepository>();
        final creations = <BroadcastTextLocaleEntity>[];
        final updates = <BroadcastTextLocaleKey, BroadcastTextLocaleEntity>{};
        for (final row in changes.rows) {
          final d = row.values;
          final originalLocale = row.originalLocale;
          if (originalLocale == null) {
            creations.add(
              BroadcastTextLocaleEntity(
                id: entry,
                locale: d['locale'] ?? '',
                maleText: field == 'maleText' ? (d['maleText'] ?? '') : '',
                femaleText: field == 'femaleText'
                    ? (d['femaleText'] ?? '')
                    : '',
              ),
            );
            continue;
          }
          final originalKey = BroadcastTextLocaleKey(
            id: entry,
            locale: originalLocale,
          );
          final existing = await repo.getBroadcastTextLocale(originalKey);
          if (existing == null) {
            throw RecordNotFoundException('record not found');
          }
          updates[originalKey] = switch (field) {
            'maleText' => existing.copyWith(
              locale: d['locale'] ?? '',
              maleText: d['maleText'] ?? '',
            ),
            'femaleText' => existing.copyWith(
              locale: d['locale'] ?? '',
              femaleText: d['femaleText'] ?? '',
            ),
            _ => throw ArgumentError(
              'unknown broadcast_text locale field: $field',
            ),
          };
        }
        await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
          destroy: repo.destroyBroadcastTextLocale,
          update: repo.updateBroadcastTextLocale,
          store: repo.storeBroadcastTextLocale,
          creations: creations,
          deletions: changes.deletedLocales
              .map(
                (locale) => BroadcastTextLocaleKey(id: entry, locale: locale),
              )
              .toList(),
          updates: updates,
        );
      },
    );
  }

  static GossipMenuOptionLocaleEntity _gossipMenuOptionLocaleCopyWith(
    GossipMenuOptionLocaleEntity entity,
    String field,
    String value,
    String locale,
  ) {
    return switch (field) {
      'optionText' => entity.copyWith(locale: locale, optionText: value),
      'boxText' => entity.copyWith(locale: locale, boxText: value),
      _ => throw ArgumentError(
        'unknown gossip_menu_option locale field: $field',
      ),
    };
  }

  static Future<List<DatabaseLocaleRow>> _loadBroadcastTextLocaleRows(
    int entry,
  ) async {
    final repo = GetIt.instance.get<BroadcastTextLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefBroadcastTextLocales(id: entry),
      repo.countBroadcastTextLocales(id: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getBroadcastTextLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted({
          'locale': locale.locale,
          'maleText': locale.maleText,
          'femaleText': locale.femaleText,
        });
      }),
    );
  }

  static Future<List<DatabaseLocaleRow>> _loadGossipMenuOptionLocaleRows(
    GossipMenuOptionKey key,
  ) async {
    final repo = GetIt.instance.get<GossipMenuOptionLocaleRepository>();
    final locales = await repo.getGossipMenuOptionLocalesForOption(key);
    return locales
        .map(
          (locale) => DatabaseLocaleRow.persisted({
            'locale': locale.locale,
            'optionText': locale.optionText,
            'boxText': locale.boxText,
          }),
        )
        .toList();
  }

  static Future<List<DatabaseLocaleRow>> _loadNpcTextLocaleRows(
    int entry,
  ) async {
    final repo = GetIt.instance.get<NpcTextLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefNpcTextLocales(id: entry),
      repo.countNpcTextLocales(id: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getNpcTextLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted({
          'locale': locale.locale,
          'text00': locale.text00,
          'text01': locale.text01,
          'text10': locale.text10,
          'text11': locale.text11,
          'text20': locale.text20,
          'text21': locale.text21,
          'text30': locale.text30,
          'text31': locale.text31,
          'text40': locale.text40,
          'text41': locale.text41,
          'text50': locale.text50,
          'text51': locale.text51,
          'text60': locale.text60,
          'text61': locale.text61,
          'text70': locale.text70,
          'text71': locale.text71,
        });
      }),
    );
  }

  static Future<List<DatabaseLocaleRow>> _loadPageTextLocaleRows(
    int entry,
  ) async {
    final repo = GetIt.instance.get<PageTextLocaleRepository>();
    final (briefs, count) = await (
      repo.getBriefPageTextLocales(id: entry),
      repo.countPageTextLocales(id: entry),
    ).wait;
    if (briefs.length != count) {
      throw ValidationException(
        'locale count exceeds the current editor page range',
      );
    }
    return Future.wait(
      briefs.map((brief) async {
        final locale = await repo.getPageTextLocale(brief.key);
        if (locale == null) {
          throw RecordNotFoundException('record not found');
        }
        return DatabaseLocaleRow.persisted({
          'locale': locale.locale,
          'text': locale.text,
        });
      }),
    );
  }

  /// npc_text_locale single-field delegate: the editor only reads and
  /// writes the [field] column.
  static DatabaseLocaleEditorDelegate _npcTextField(
    String field,
    FoxyMessage label,
  ) {
    return DatabaseLocaleEditorDelegate(
      fields: ['locale', field],
      fieldLabels: [FoxyConstMessages.metadataCreatureTextLanguage, label],
      onLoad: _loadNpcTextLocaleRows,
      onSave: (entry, changes) async {
        final repo = GetIt.instance.get<NpcTextLocaleRepository>();
        final creations = <NpcTextLocaleEntity>[];
        final updates = <NpcTextLocaleKey, NpcTextLocaleEntity>{};
        for (final row in changes.rows) {
          final d = row.values;
          final originalLocale = row.originalLocale;
          if (originalLocale == null) {
            creations.add(_npcTextLocaleFromValues(entry, d));
            continue;
          }
          final originalKey = NpcTextLocaleKey(
            id: entry,
            locale: originalLocale,
          );
          final existing = await repo.getNpcTextLocale(originalKey);
          if (existing == null) {
            throw RecordNotFoundException('record not found');
          }
          updates[originalKey] = _npcTextLocaleCopyWith(
            existing,
            field,
            d[field] ?? '',
            d['locale'] ?? '',
          );
        }
        await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
          destroy: repo.destroyNpcTextLocale,
          update: repo.updateNpcTextLocale,
          store: repo.storeNpcTextLocale,
          creations: creations,
          deletions: changes.deletedLocales
              .map((locale) => NpcTextLocaleKey(id: entry, locale: locale))
              .toList(),
          updates: updates,
        );
      },
    );
  }

  static NpcTextLocaleEntity _npcTextLocaleCopyWith(
    NpcTextLocaleEntity entity,
    String field,
    String value,
    String locale,
  ) {
    return switch (field) {
      'text00' => entity.copyWith(locale: locale, text00: value),
      'text01' => entity.copyWith(locale: locale, text01: value),
      'text10' => entity.copyWith(locale: locale, text10: value),
      'text11' => entity.copyWith(locale: locale, text11: value),
      'text20' => entity.copyWith(locale: locale, text20: value),
      'text21' => entity.copyWith(locale: locale, text21: value),
      'text30' => entity.copyWith(locale: locale, text30: value),
      'text31' => entity.copyWith(locale: locale, text31: value),
      'text40' => entity.copyWith(locale: locale, text40: value),
      'text41' => entity.copyWith(locale: locale, text41: value),
      'text50' => entity.copyWith(locale: locale, text50: value),
      'text51' => entity.copyWith(locale: locale, text51: value),
      'text60' => entity.copyWith(locale: locale, text60: value),
      'text61' => entity.copyWith(locale: locale, text61: value),
      'text70' => entity.copyWith(locale: locale, text70: value),
      'text71' => entity.copyWith(locale: locale, text71: value),
      _ => throw ArgumentError('unknown npc_text locale field: $field'),
    };
  }

  static NpcTextLocaleEntity _npcTextLocaleFromValues(
    int entry,
    Map<String, String> values,
  ) {
    return NpcTextLocaleEntity(
      id: entry,
      locale: values['locale'] ?? '',
      text00: values['text00'] ?? '',
      text01: values['text01'] ?? '',
      text10: values['text10'] ?? '',
      text11: values['text11'] ?? '',
      text20: values['text20'] ?? '',
      text21: values['text21'] ?? '',
      text30: values['text30'] ?? '',
      text31: values['text31'] ?? '',
      text40: values['text40'] ?? '',
      text41: values['text41'] ?? '',
      text50: values['text50'] ?? '',
      text51: values['text51'] ?? '',
      text60: values['text60'] ?? '',
      text61: values['text61'] ?? '',
      text70: values['text70'] ?? '',
      text71: values['text71'] ?? '',
    );
  }

  /// Saves a single locale [field] column of a gossip_menu_option_locale
  /// row, leaving other columns untouched.
  static Future<void> _saveGossipMenuOptionLocaleField(
    GossipMenuOptionKey key,
    DatabaseLocaleChanges changes,
    String field,
  ) async {
    final repo = GetIt.instance.get<GossipMenuOptionLocaleRepository>();
    final creations = <GossipMenuOptionLocaleEntity>[];
    final updates = <GossipMenuOptionLocaleKey, GossipMenuOptionLocaleEntity>{};
    for (final row in changes.rows) {
      final d = row.values;
      final originalLocale = row.originalLocale;
      if (originalLocale == null) {
        creations.add(
          GossipMenuOptionLocaleEntity(
            menuId: key.menuId,
            optionId: key.optionId,
            locale: d['locale'] ?? '',
            optionText: field == 'optionText' ? (d['optionText'] ?? '') : '',
            boxText: field == 'boxText' ? (d['boxText'] ?? '') : '',
          ),
        );
        continue;
      }
      final originalKey = GossipMenuOptionLocaleKey(
        menuId: key.menuId,
        optionId: key.optionId,
        locale: originalLocale,
      );
      final existing = await repo.getGossipMenuOptionLocale(originalKey);
      if (existing == null) {
        throw RecordNotFoundException('record not found');
      }
      updates[originalKey] = _gossipMenuOptionLocaleCopyWith(
        existing,
        field,
        d[field] ?? '',
        d['locale'] ?? '',
      );
    }
    await GetIt.instance.get<ApplyDatabaseLocaleChangesUseCase>().execute(
      destroy: repo.destroyGossipMenuOptionLocale,
      update: repo.updateGossipMenuOptionLocale,
      store: repo.storeGossipMenuOptionLocale,
      creations: creations,
      deletions: changes.deletedLocales
          .map(
            (locale) => GossipMenuOptionLocaleKey(
              menuId: key.menuId,
              optionId: key.optionId,
              locale: locale,
            ),
          )
          .toList(),
      updates: updates,
    );
  }
}
