import 'package:foxy/feature/game_data/creature/repository/creature_addon_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_default_trainer_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_display_info_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_equip_template_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_formation_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_immunity_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_model_data_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_model_info_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_movement_info_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_movement_override_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_on_kill_reputation_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_quest_item_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_spell_data_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_addon_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_locale_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_model_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_movement_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_resistance_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_spell_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_text_locale_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_text_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_trainer_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/trainer_locale_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/trainer_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/waypoint_data_point_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/waypoint_data_repository.dart';
import 'package:foxy/feature/game_data/creature/use_case/edit_creature_formation_use_case.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_default_trainer_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_equip_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_formation_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_movement_override_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_on_kill_reputation_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_quest_item_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_model_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_movement_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_resistance_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_spell_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_text_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_text_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_text_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_trainer_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_global_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/npc_vendor_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/trainer_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/trainer_list_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

abstract final class CreatureDi {
  static void register(GetIt getIt) {
    getIt.registerFactory(() => CreatureTemplateListViewModel());
    getIt.registerFactory(() => CreatureTemplateDetailViewModel());
    getIt.registerFactory(() => CreatureListViewModel());
    getIt.registerFactory(() => CreatureDetailViewModel());
    getIt.registerFactory(() => CreatureAddonLinkedDetailViewModel());
    getIt.registerFactory(
      () => CreatureMovementOverrideLinkedDetailViewModel(),
    );
    getIt.registerFactory(() => CreatureFormationLinkedListViewModel());
    getIt.registerLazySingleton(
      () => EditCreatureFormationUseCase(
        getIt.get<CreatureFormationRepository>(),
        getIt.get<DatabaseTransaction>(),
      ),
    );
    getIt.registerFactory(() => CreatureTemplateAddonLinkedDetailViewModel());
    getIt.registerFactory(() => CreatureTemplateModelLinkedListViewModel());
    getIt.registerFactory(
      () => CreatureTemplateMovementLinkedDetailViewModel(),
    );
    getIt.registerFactory(
      () => CreatureOnKillReputationLinkedDetailViewModel(),
    );
    getIt.registerFactory(() => CreatureEquipTemplateLinkedListViewModel());
    getIt.registerFactory(() => CreatureQuestItemLinkedListViewModel());
    getIt.registerFactory(
      () => CreatureTemplateResistanceLinkedListViewModel(),
    );
    getIt.registerFactory(() => CreatureTemplateSpellLinkedListViewModel());
    getIt.registerFactory(() => CreatureTextLinkedListViewModel());
    getIt.registerFactory(() => CreatureTextListViewModel());
    getIt.registerFactory(() => CreatureTextDetailViewModel());
    getIt.registerFactory(() => CreatureDefaultTrainerLinkedDetailViewModel());
    getIt.registerFactory(() => TrainerListViewModel());
    getIt.registerFactory(() => TrainerDetailViewModel());
    getIt.registerFactory(() => NpcTrainerLinkedListViewModel());
    getIt.registerFactory(() => NpcVendorLinkedListViewModel());
    getIt.registerFactory(() => NpcVendorGlobalListViewModel());
    getIt.registerFactory(() => NpcVendorDetailViewModel());
    getIt.registerFactory(() => WaypointDataPointListViewModel());
    getIt.registerFactory(() => WaypointDataPointDetailViewModel());
    getIt.registerLazySingleton(() => CreatureDisplayInfoRepository());
    getIt.registerLazySingleton(() => CreatureModelDataRepository());
    getIt.registerLazySingleton(() => CreatureEquipTemplateRepository());
    getIt.registerLazySingleton(() => CreatureModelInfoRepository());
    getIt.registerLazySingleton(() => CreatureMovementInfoRepository());
    getIt.registerLazySingleton(() => CreatureImmunityRepository());
    getIt.registerLazySingleton(() => CreatureOnKillReputationRepository());
    getIt.registerLazySingleton(() => CreatureQuestItemRepository());
    getIt.registerLazySingleton(() => CreatureSpellDataRepository());
    getIt.registerLazySingleton(() => CreatureTemplateAddonRepository());
    getIt.registerLazySingleton(() => CreatureTemplateLocaleRepository());
    getIt.registerLazySingleton(() => CreatureTemplateModelRepository());
    getIt.registerLazySingleton(() => CreatureTemplateMovementRepository());
    getIt.registerLazySingleton(() => CreatureTemplateRepository());
    getIt.registerLazySingleton(() => CreatureRepository());
    getIt.registerLazySingleton(() => CreatureAddonRepository());
    getIt.registerLazySingleton(() => CreatureMovementOverrideRepository());
    getIt.registerLazySingleton(() => CreatureFormationRepository());
    getIt.registerLazySingleton(() => CreatureTemplateResistanceRepository());
    getIt.registerLazySingleton(() => CreatureTemplateSpellRepository());
    getIt.registerLazySingleton(() => CreatureTextLocaleRepository());
    getIt.registerLazySingleton(() => CreatureTextRepository());
    getIt.registerLazySingleton(() => CreatureDefaultTrainerRepository());
    getIt.registerLazySingleton(() => NpcTrainerRepository());
    getIt.registerLazySingleton(() => NpcVendorRepository());
    getIt.registerLazySingleton(() => TrainerRepository());
    getIt.registerLazySingleton(() => TrainerLocaleRepository());
    getIt.registerLazySingleton(() => WaypointDataPointRepository());
    getIt.registerLazySingleton(() => WaypointDataRepository());
  }
}
