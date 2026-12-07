import 'package:foxy/feature/game_data/dialogue/repository/broadcast_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/broadcast_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/dbc_emote_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_data_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/page_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/page_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/copy_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/create_gossip_menu_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/destroy_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/destroy_npc_text_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/save_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/save_npc_text_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/broadcast_text_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/broadcast_text_list_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_data_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_list_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_list_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_global_list_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/npc_text_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/npc_text_list_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/page_text_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/page_text_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

abstract final class DialogueDi {
  static void register(GetIt getIt) {
    getIt.registerFactory(() => BroadcastTextListViewModel());
    getIt.registerFactory(() => BroadcastTextDetailViewModel());
    getIt.registerFactory(() => GossipMenuListViewModel());
    getIt.registerFactory(() => GossipMenuDetailViewModel());
    getIt.registerFactory(() => NpcTextListViewModel());
    getIt.registerFactory(() => NpcTextDetailViewModel());
    getIt.registerFactory(() => GossipMenuOptionLinkedListViewModel());
    getIt.registerFactory(() => PageTextListViewModel());
    getIt.registerFactory(() => PageTextDetailViewModel());
    getIt.registerFactory(() => EmoteTextListViewModel());
    getIt.registerFactory(() => EmoteTextDetailViewModel());
    getIt.registerFactory(() => EmoteTextDataDetailViewModel());
    getIt.registerFactory(() => GossipMenuOptionGlobalListViewModel());
    getIt.registerFactory(() => GossipMenuOptionDetailViewModel());
    getIt.registerLazySingleton(() => BroadcastTextLocaleRepository());
    getIt.registerLazySingleton(() => BroadcastTextRepository());
    getIt.registerLazySingleton(() => DbcEmoteRepository());
    getIt.registerLazySingleton(
      () => CreateGossipMenuUseCase(
        transaction: getIt.get<DatabaseTransaction>(),
        gossipMenuRepository: getIt.get<GossipMenuRepository>(),
        npcTextRepository: getIt.get<NpcTextRepository>(),
        activityLogService: getIt.get<ActivityLogService>(),
      ),
    );
    getIt.registerLazySingleton(
      () => SaveGossipMenuOptionUseCase(
        transaction: getIt.get<DatabaseTransaction>(),
        optionRepository: getIt.get<GossipMenuOptionRepository>(),
        localeRepository: getIt.get<GossipMenuOptionLocaleRepository>(),
        activityLogService: getIt.get<ActivityLogService>(),
      ),
    );
    getIt.registerLazySingleton(
      () => DestroyGossipMenuOptionUseCase(
        transaction: getIt.get<DatabaseTransaction>(),
        optionRepository: getIt.get<GossipMenuOptionRepository>(),
        localeRepository: getIt.get<GossipMenuOptionLocaleRepository>(),
        activityLogService: getIt.get<ActivityLogService>(),
      ),
    );
    getIt.registerLazySingleton(
      () => CopyGossipMenuOptionUseCase(
        transaction: getIt.get<DatabaseTransaction>(),
        optionRepository: getIt.get<GossipMenuOptionRepository>(),
        localeRepository: getIt.get<GossipMenuOptionLocaleRepository>(),
        activityLogService: getIt.get<ActivityLogService>(),
      ),
    );
    getIt.registerLazySingleton(
      () => SaveNpcTextUseCase(
        transaction: getIt.get<DatabaseTransaction>(),
        npcTextRepository: getIt.get<NpcTextRepository>(),
        localeRepository: getIt.get<NpcTextLocaleRepository>(),
        activityLogService: getIt.get<ActivityLogService>(),
      ),
    );
    getIt.registerLazySingleton(
      () => DestroyNpcTextUseCase(
        transaction: getIt.get<DatabaseTransaction>(),
        npcTextRepository: getIt.get<NpcTextRepository>(),
        localeRepository: getIt.get<NpcTextLocaleRepository>(),
        activityLogService: getIt.get<ActivityLogService>(),
      ),
    );
    getIt.registerLazySingleton(() => EmoteTextDataRepository());
    getIt.registerLazySingleton(() => EmoteTextRepository());
    getIt.registerLazySingleton(() => GossipMenuOptionLocaleRepository());
    getIt.registerLazySingleton(() => GossipMenuOptionRepository());
    getIt.registerLazySingleton(() => GossipMenuRepository());
    getIt.registerLazySingleton(() => NpcTextLocaleRepository());
    getIt.registerLazySingleton(() => NpcTextRepository());
    getIt.registerLazySingleton(() => PageTextLocaleRepository());
    getIt.registerLazySingleton(() => PageTextRepository());
  }
}
