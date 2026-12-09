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
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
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
        title: '广播文本',
        errorLabel: '搜索广播文本失败',
        filters: const [
          FoxyEntityPickerFilter('广播文本ID'),
          FoxyEntityPickerFilter('文本内容'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefBroadcastTextEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '文本',
            text: (BriefBroadcastTextEntity t) => t.displayText,
          ),
          FoxyEntityPickerColumn(
            header: '语言',
            width: 140,
            text: (BriefBroadcastTextEntity t) =>
                GossipMenuOptionConstants.npcTextLanguages[t.languageId] ??
                t.languageId.toString(),
          ),
        ],
        idOf: (BriefBroadcastTextEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<BroadcastTextRepository>()
            .getBriefBroadcastTexts(
              filter: BroadcastTextFilter(
                id: int.tryParse(v[0]) ?? 0,
                text: v[1],
              ),
              page: page,
            ),
        count: (v) =>
            GetIt.instance.get<BroadcastTextRepository>().countBroadcastTexts(
              filter: BroadcastTextFilter(
                id: int.tryParse(v[0]) ?? 0,
                text: v[1],
              ),
            ),
      );

  late final _dbcEmote = FoxyEntityPickerDelegate<BriefDbcEmoteEntity>(
    title: '生物表情',
    errorLabel: '搜索生物表情失败',
    filters: const [
      FoxyEntityPickerFilter('表情 ID'),
      FoxyEntityPickerFilter('斜杠命令'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefDbcEmoteEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '命令',
        text: (BriefDbcEmoteEntity t) => t.slashCommand,
      ),
      FoxyEntityPickerColumn(
        header: '动画 ID',
        width: 120,
        text: (BriefDbcEmoteEntity t) => t.animId.toString(),
      ),
    ],
    idOf: (BriefDbcEmoteEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<DbcEmoteRepository>().getBriefDbcEmotes(
          page: page,
          filter: DbcEmoteFilter(id: int.tryParse(v[0]) ?? 0, command: v[1]),
        ),
    count: (v) => GetIt.instance.get<DbcEmoteRepository>().countDbcEmotes(
      filter: DbcEmoteFilter(id: int.tryParse(v[0]) ?? 0, command: v[1]),
    ),
  );

  late final _emote = FoxyEntityPickerDelegate<BriefEmoteTextEntity>(
    title: '表情',
    errorLabel: '搜索表情失败',
    filters: const [
      FoxyEntityPickerFilter('表情ID'),
      FoxyEntityPickerFilter('表情名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefEmoteTextEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        text: (BriefEmoteTextEntity t) => t.name,
      ),
      FoxyEntityPickerColumn(
        header: '表情编号',
        width: 120,
        text: (BriefEmoteTextEntity t) => t.emoteId.toString(),
      ),
    ],
    idOf: (BriefEmoteTextEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<EmoteTextRepository>().getBriefEmoteTexts(
          filter: EmoteTextFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
          page: page,
        ),
    count: (v) => GetIt.instance.get<EmoteTextRepository>().countEmoteTexts(
      filter: EmoteTextFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
    ),
  );

  late final _emoteTextData =
      FoxyEntityPickerDelegate<BriefEmoteTextDataEntity>(
        title: '表情文本内容',
        errorLabel: '搜索表情文本内容失败',
        filters: const [
          FoxyEntityPickerFilter('文本 ID'),
          FoxyEntityPickerFilter('文本内容'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefEmoteTextDataEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '文本',
            text: (BriefEmoteTextDataEntity t) => t.textLangZhCN,
          ),
        ],
        idOf: (BriefEmoteTextDataEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<EmoteTextDataRepository>()
            .getBriefEmoteTextDatas(
              page: page,
              filter: EmoteTextDataFilter(
                id: int.tryParse(v[0]) ?? 0,
                text: v[1],
              ),
            ),
        count: (v) =>
            GetIt.instance.get<EmoteTextDataRepository>().countEmoteTextDatas(
              filter: EmoteTextDataFilter(
                id: int.tryParse(v[0]) ?? 0,
                text: v[1],
              ),
            ),
      );

  late final _gossipMenu = FoxyEntityPickerDelegate<BriefGossipMenuEntity>(
    title: '对话菜单',
    errorLabel: '搜索对话菜单失败',
    filters: const [
      FoxyEntityPickerFilter('菜单ID'),
      FoxyEntityPickerFilter('文本内容'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '菜单ID',
        width: 120,
        text: (BriefGossipMenuEntity t) => t.menuId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '文本ID',
        width: 120,
        text: (BriefGossipMenuEntity t) => t.textId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '文本内容',
        text: (BriefGossipMenuEntity t) => t.text,
      ),
    ],
    idOf: (BriefGossipMenuEntity t) => t.menuId,
    fetch: (page, v) =>
        GetIt.instance.get<GossipMenuRepository>().getBriefGossipMenus(
          filter: GossipMenuFilter(menuId: int.tryParse(v[0]) ?? 0, text: v[1]),
          page: page,
        ),
    count: (v) => GetIt.instance.get<GossipMenuRepository>().countGossipMenus(
      filter: GossipMenuFilter(menuId: int.tryParse(v[0]) ?? 0, text: v[1]),
    ),
  );

  late final _npcText = FoxyEntityPickerDelegate<BriefNpcTextEntity>(
    title: 'NPC 文本',
    errorLabel: '搜索NPC文本失败',
    filters: const [
      FoxyEntityPickerFilter('ID'),
      FoxyEntityPickerFilter('文本内容'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: 'ID',
        width: 120,
        text: (BriefNpcTextEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '文本（text0_0 / text0_1）',
        text: (BriefNpcTextEntity t) => t.displayText,
      ),
    ],
    idOf: (BriefNpcTextEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<NpcTextRepository>().getBriefNpcTexts(
          filter: NpcTextFilter(id: int.tryParse(v[0]) ?? 0, text: v[1]),
          page: page,
        ),
    count: (v) => GetIt.instance.get<NpcTextRepository>().countNpcTexts(
      filter: NpcTextFilter(id: int.tryParse(v[0]) ?? 0, text: v[1]),
    ),
  );

  late final _pageText = FoxyEntityPickerDelegate<BriefPageTextEntity>(
    title: '页面文本',
    errorLabel: '搜索页面文本失败',
    filters: const [FoxyEntityPickerFilter('编号'), FoxyEntityPickerFilter('文本')],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefPageTextEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '文本',
        text: (BriefPageTextEntity t) => t.displayText,
      ),
    ],
    idOf: (BriefPageTextEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<PageTextRepository>().getBriefPageTexts(
          filter: PageTextFilter(id: int.tryParse(v[0]) ?? 0, text: v[1]),
          page: page,
        ),
    count: (v) => GetIt.instance.get<PageTextRepository>().countPageTexts(
      filter: PageTextFilter(id: int.tryParse(v[0]) ?? 0, text: v[1]),
    ),
  );

  DialogueEntityPickerDelegates._();
}
