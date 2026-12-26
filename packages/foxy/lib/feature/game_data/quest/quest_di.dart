import 'package:foxy/feature/game_data/quest/repository/creature_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_details_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_faction_reward_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_info_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_offer_reward_locale_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_offer_reward_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_request_items_locale_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_request_items_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_sort_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_template_addon_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_template_locale_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_template_repository.dart';
import 'package:foxy/feature/game_data/quest/use_case/write_entity_quest_relation_use_case.dart';
import 'package:foxy/feature/game_data/quest/view_model/creature_quest_ender_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/creature_quest_starter_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/entity_quest_relation_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/game_object_quest_ender_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/game_object_quest_starter_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_details_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_faction_reward_detail_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_faction_reward_list_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_info_detail_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_info_list_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_offer_reward_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_request_items_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_sort_detail_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_sort_list_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_template_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_template_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

abstract final class QuestDi {
  static void register(GetIt getIt) {
    getIt.registerFactory(() => QuestTemplateListViewModel());
    getIt.registerFactory(() => QuestTemplateDetailViewModel());
    getIt.registerFactory(() => QuestTemplateAddonLinkedDetailViewModel());
    getIt.registerFactory(() => QuestDetailsLinkedDetailViewModel());
    getIt.registerFactory(() => QuestRequestItemsLinkedDetailViewModel());
    getIt.registerFactory(() => QuestOfferRewardLinkedDetailViewModel());
    getIt.registerFactory(() => CreatureQuestStarterLinkedListViewModel());
    getIt.registerFactory(() => CreatureQuestEnderLinkedListViewModel());
    getIt.registerFactory(() => GameObjectQuestStarterLinkedListViewModel());
    getIt.registerFactory(() => GameObjectQuestEnderLinkedListViewModel());
    getIt.registerLazySingleton(
      () => WriteEntityQuestRelationUseCase(
        transaction: getIt.get<DatabaseTransaction>(),
        activityLogService: getIt.get<ActivityLogService>(),
        creatureStarter: getIt.get<CreatureQuestStarterRepository>(),
        creatureEnder: getIt.get<CreatureQuestEnderRepository>(),
        goStarter: getIt.get<GameObjectQuestStarterRepository>(),
        goEnder: getIt.get<GameObjectQuestEnderRepository>(),
      ),
    );
    getIt.registerFactory(() => EntityQuestRelationViewModel());
    getIt.registerFactory(() => QuestFactionRewardListViewModel());
    getIt.registerFactory(() => QuestFactionRewardDetailViewModel());
    getIt.registerFactory(() => QuestSortListViewModel());
    getIt.registerFactory(() => QuestSortDetailViewModel());
    getIt.registerFactory(() => QuestInfoListViewModel());
    getIt.registerFactory(() => QuestInfoDetailViewModel());
    getIt.registerLazySingleton(() => CreatureQuestEnderRepository());
    getIt.registerLazySingleton(() => CreatureQuestStarterRepository());
    getIt.registerLazySingleton(() => GameObjectQuestEnderRepository());
    getIt.registerLazySingleton(() => GameObjectQuestStarterRepository());
    getIt.registerLazySingleton(() => QuestDetailsRepository());
    getIt.registerLazySingleton(() => QuestFactionRewardRepository());
    getIt.registerLazySingleton(() => QuestInfoRepository());
    getIt.registerLazySingleton(() => QuestOfferRewardLocaleRepository());
    getIt.registerLazySingleton(() => QuestOfferRewardRepository());
    getIt.registerLazySingleton(() => QuestRequestItemsLocaleRepository());
    getIt.registerLazySingleton(() => QuestRequestItemsRepository());
    getIt.registerLazySingleton(() => QuestSortRepository());
    getIt.registerLazySingleton(() => QuestTemplateAddonRepository());
    getIt.registerLazySingleton(() => QuestTemplateLocaleRepository());
    getIt.registerLazySingleton(() => QuestTemplateRepository());
  }
}
