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
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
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
        title: FoxyDefaults.metadataMenuBroadcastTextTitle,
        errorLabel:
            FoxyDefaults.metadataDialoguePickerCouldNotSearchBroadcastText,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyDefaults.metadataDialoguePickerBroadcastingTextId,
          ),
          FoxyEntityPickerFilter(FoxyDefaults.metadataDialoguePickerText),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerId,
            width: 120,
            text: (BriefBroadcastTextEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataDialoguePickerText2,
            text: (BriefBroadcastTextEntity t) => t.displayText,
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreatureTextLanguage,
            width: 140,
            cell: (BriefBroadcastTextEntity t) => Builder(
              builder: (context) => Text(
                context.t.definition(
                  GossipMenuOptionConstants.npcTextLanguages[t.languageId] ??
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
    title: FoxyDefaults.metadataDialoguePickerBiologicalExpression,
    errorLabel:
        FoxyDefaults.metadataDialoguePickerCouldNotSearchBiologicalExpression,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyDefaults.metadataDialoguePickerEmoticonsId,
      ),
      FoxyEntityPickerFilter(FoxyDefaults.metadataDialoguePickerSlashCommand),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerId,
        width: 120,
        text: (BriefDbcEmoteEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataDialoguePickerCommand,
        text: (BriefDbcEmoteEntity t) => t.slashCommand,
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataDialoguePickerAnimationId,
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
    title: FoxyDefaults.metadataCreatureAddonEmote,
    errorLabel: FoxyDefaults.metadataDialoguePickerCouldNotSearchEmote,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyDefaults.metadataDialoguePickerEmoticonId,
      ),
      FoxyEntityPickerFilter(FoxyDefaults.metadataDialoguePickerEmoticonName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerId,
        width: 120,
        text: (BriefEmoteTextEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerName,
        text: (BriefEmoteTextEntity t) => t.name,
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataDialoguePickerEmoticons,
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
        title: FoxyDefaults.metadataDialoguePickerEmoticonTextContents,
        errorLabel: FoxyDefaults
            .metadataDialoguePickerCouldNotSearchEmoticonTextContents,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyDefaults.metadataDialoguePickerTextId,
          ),
          FoxyEntityPickerFilter(FoxyDefaults.metadataDialoguePickerText),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerId,
            width: 120,
            text: (BriefEmoteTextDataEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataDialoguePickerText2,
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
    title: FoxyDefaults.metadataMenuGossipMenuTitle,
    errorLabel: FoxyDefaults.metadataDialoguePickerCouldNotSearchGossipMenu,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyDefaults.metadataDialoguePickerMenuId),
      FoxyEntityPickerFilter(FoxyDefaults.metadataDialoguePickerText),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataDialoguePickerMenuId,
        width: 120,
        text: (BriefGossipMenuEntity t) => t.menuId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataDialoguePickerTextId2,
        width: 120,
        text: (BriefGossipMenuEntity t) => t.textId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataDialoguePickerText,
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
    title: FoxyDefaults.metadataMenuNpcTextTitle,
    errorLabel: FoxyDefaults.metadataDialoguePickerCouldNotSearchValue,
    filters: const [
      FoxyEntityPickerFilter.integer('ID'),
      FoxyEntityPickerFilter(FoxyDefaults.metadataDialoguePickerText),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: 'ID',
        width: 120,
        text: (BriefNpcTextEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.filtersGossipMenuText00Text01,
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
    title: FoxyDefaults.metadataMenuPageTextTitle,
    errorLabel: FoxyDefaults.metadataDialoguePickerCouldNotSearchPageText,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyDefaults.metadataCreaturePickerId),
      FoxyEntityPickerFilter(FoxyDefaults.metadataDialoguePickerText2),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerId,
        width: 120,
        text: (BriefPageTextEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataDialoguePickerText2,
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
