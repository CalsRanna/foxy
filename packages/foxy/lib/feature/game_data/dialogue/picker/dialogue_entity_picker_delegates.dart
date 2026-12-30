import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/entity/broadcast_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/dbc_emote_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_data_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/npc_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/page_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/broadcast_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/dbc_emote_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_data_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/page_text_repository.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

/// Entity picker delegates for the `dialogue` game-data domain.
class DialogueEntityPickerDelegates {
  static final instance = DialogueEntityPickerDelegates._();

  static FoxyEntityPickerDelegate<BriefBroadcastTextEntity> get broadcastText =>
      instance._broadcastText;

  static FoxyEntityPickerDelegate<BriefDbcEmoteEntity> get dbcEmote =>
      instance._dbcEmote;

  static FoxyEntityPickerDelegate<BriefEmoteTextEntity> get emote =>
      instance._emote;

  static FoxyEntityPickerDelegate<BriefEmoteTextDataEntity> get emoteTextData =>
      instance._emoteTextData;

  static FoxyEntityPickerDelegate<BriefGossipMenuEntity> get gossipMenu =>
      instance._gossipMenu;

  static FoxyEntityPickerDelegate<BriefNpcTextEntity> get npcText =>
      instance._npcText;

  static FoxyEntityPickerDelegate<BriefPageTextEntity> get pageText =>
      instance._pageText;

  late final _broadcastText =
      FoxyEntityPickerDelegate<BriefBroadcastTextEntity>(
        title: FoxyMetadataMessages.menuBroadcastTextTitle,
        errorLabel:
            FoxyMetadataMessages.dialoguePickerBroadcastTextSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataMessages.dialoguePickerBroadcastingTextId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataMessages.dialoguePickerText),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creaturePickerId,
            width: 120,
            text: (BriefBroadcastTextEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.dialoguePickerDisplayText,
            text: (BriefBroadcastTextEntity t) => t.displayText,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creatureTextLanguage,
            width: 140,
            cell: (BriefBroadcastTextEntity t) => Builder(
              builder: (context) => Text(
                context.t.resolveOr(
                  GossipMenuOptionConstants.npcTextLanguages[t.languageId],
                  t.languageId.toString(),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
        idOf: (BriefBroadcastTextEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<BroadcastTextRepository>()
            .getBriefBroadcastTexts(
              filter: BroadcastTextFilter(id: v.integer(0), text: v.text(1)),
              page: page,
            ),
        count: (v) =>
            GetIt.instance.get<BroadcastTextRepository>().countBroadcastTexts(
              filter: BroadcastTextFilter(id: v.integer(0), text: v.text(1)),
            ),
      );

  late final _dbcEmote = FoxyEntityPickerDelegate<BriefDbcEmoteEntity>(
    title: FoxyMetadataMessages.dialoguePickerCreatureEmote,
    errorLabel: FoxyMetadataMessages.dialoguePickerCreatureEmotesSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataMessages.dialoguePickerEmoticonsId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataMessages.dialoguePickerSlashCommand),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefDbcEmoteEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.dialoguePickerCommand,
        text: (BriefDbcEmoteEntity t) => t.slashCommand,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.dialoguePickerAnimationId,
        width: 120,
        text: (BriefDbcEmoteEntity t) => t.animId.toString(),
      ),
    ],
    idOf: (BriefDbcEmoteEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<DbcEmoteRepository>().getBriefDbcEmotes(
          page: page,
          filter: DbcEmoteFilter(id: v.integer(0), command: v.text(1)),
        ),
    count: (v) => GetIt.instance.get<DbcEmoteRepository>().countDbcEmotes(
      filter: DbcEmoteFilter(id: v.integer(0), command: v.text(1)),
    ),
  );

  late final _emote = FoxyEntityPickerDelegate<BriefEmoteTextEntity>(
    title: FoxyMetadataMessages.creatureAddonEmote,
    errorLabel: FoxyMetadataMessages.dialoguePickerEmotesSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataMessages.dialoguePickerEmoticonId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataMessages.dialoguePickerEmoticonName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefEmoteTextEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerName,
        text: (BriefEmoteTextEntity t) => t.name,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.dialoguePickerEmoticons,
        width: 120,
        text: (BriefEmoteTextEntity t) => t.emoteId.toString(),
      ),
    ],
    idOf: (BriefEmoteTextEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<EmoteTextRepository>().getBriefEmoteTexts(
          filter: EmoteTextFilter(id: v.integer(0), name: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<EmoteTextRepository>().countEmoteTexts(
      filter: EmoteTextFilter(id: v.integer(0), name: v.text(1)),
    ),
  );

  late final _emoteTextData =
      FoxyEntityPickerDelegate<BriefEmoteTextDataEntity>(
        title: FoxyMetadataMessages.dialoguePickerEmoticonTextContents,
        errorLabel: FoxyMetadataMessages.dialoguePickerEmoteTextSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataMessages.dialoguePickerTextId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataMessages.dialoguePickerText),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creaturePickerId,
            width: 120,
            text: (BriefEmoteTextDataEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.dialoguePickerDisplayText,
            text: (BriefEmoteTextDataEntity t) => t.textLangZhCN,
          ),
        ],
        idOf: (BriefEmoteTextDataEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<EmoteTextDataRepository>()
            .getBriefEmoteTextDatas(
              page: page,
              filter: EmoteTextDataFilter(id: v.integer(0), text: v.text(1)),
            ),
        count: (v) =>
            GetIt.instance.get<EmoteTextDataRepository>().countEmoteTextDatas(
              filter: EmoteTextDataFilter(id: v.integer(0), text: v.text(1)),
            ),
      );

  late final _gossipMenu = FoxyEntityPickerDelegate<BriefGossipMenuEntity>(
    title: FoxyMetadataMessages.menuGossipMenuTitle,
    errorLabel: FoxyMetadataMessages.dialoguePickerGossipMenuSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataMessages.dialoguePickerMenuId),
      FoxyEntityPickerFilter(FoxyMetadataMessages.dialoguePickerText),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.dialoguePickerMenuId,
        width: 120,
        text: (BriefGossipMenuEntity t) => t.menuId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.dialoguePickerMenuTextId,
        width: 120,
        text: (BriefGossipMenuEntity t) => t.textId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.dialoguePickerText,
        text: (BriefGossipMenuEntity t) => t.text,
      ),
    ],
    idOf: (BriefGossipMenuEntity t) => t.menuId,
    fetch: (page, v) =>
        GetIt.instance.get<GossipMenuRepository>().getBriefGossipMenus(
          filter: GossipMenuFilter(menuId: v.integer(0), text: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<GossipMenuRepository>().countGossipMenus(
      filter: GossipMenuFilter(menuId: v.integer(0), text: v.text(1)),
    ),
  );

  late final _npcText = FoxyEntityPickerDelegate<BriefNpcTextEntity>(
    title: FoxyMetadataMessages.menuNpcTextTitle,
    errorLabel: FoxyMetadataMessages.dialoguePickerNpcTextSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMessage.literal('ID')),
      FoxyEntityPickerFilter(FoxyMetadataMessages.dialoguePickerText),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMessage.literal('ID'),
        width: 120,
        text: (BriefNpcTextEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyFilterMessages.gossipMenuText,
        text: (BriefNpcTextEntity t) => t.displayText,
      ),
    ],
    idOf: (BriefNpcTextEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<NpcTextRepository>().getBriefNpcTexts(
          filter: NpcTextFilter(id: v.integer(0), text: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<NpcTextRepository>().countNpcTexts(
      filter: NpcTextFilter(id: v.integer(0), text: v.text(1)),
    ),
  );

  late final _pageText = FoxyEntityPickerDelegate<BriefPageTextEntity>(
    title: FoxyMetadataMessages.menuPageTextTitle,
    errorLabel: FoxyMetadataMessages.dialoguePickerPageTextSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataMessages.creaturePickerId),
      FoxyEntityPickerFilter(FoxyMetadataMessages.dialoguePickerDisplayText),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefPageTextEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.dialoguePickerDisplayText,
        text: (BriefPageTextEntity t) => t.displayText,
      ),
    ],
    idOf: (BriefPageTextEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<PageTextRepository>().getBriefPageTexts(
          filter: PageTextFilter(id: v.integer(0), text: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<PageTextRepository>().countPageTexts(
      filter: PageTextFilter(id: v.integer(0), text: v.text(1)),
    ),
  );

  DialogueEntityPickerDelegates._();
}
