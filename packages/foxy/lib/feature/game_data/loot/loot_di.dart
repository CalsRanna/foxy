import 'package:foxy/feature/game_data/loot/model/shared_loot_kind.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/disenchant_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/fishing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/item_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/mail_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/milling_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/prospecting_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/reference_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/spell_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/creature_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/disenchant_loot_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/disenchant_loot_template_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/fishing_loot_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/fishing_loot_template_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/game_object_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/item_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/mail_loot_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/mail_loot_template_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/milling_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/pickpocketing_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/prospecting_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/reference_loot_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/reference_loot_template_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/shared_loot_detail_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/shared_loot_global_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/skinning_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/spell_loot_template_linked_list_view_model.dart';
import 'package:get_it/get_it.dart';

abstract final class LootDi {
  static void register(GetIt getIt) {
    getIt.registerFactory(() => CreatureLootTemplateLinkedListViewModel());
    getIt.registerFactory(() => PickpocketingLootTemplateLinkedListViewModel());
    getIt.registerFactory(() => SkinningLootTemplateLinkedListViewModel());
    getIt.registerFactory(() => GameObjectLootTemplateLinkedListViewModel());
    getIt.registerFactory(() => ItemLootTemplateLinkedListViewModel());
    getIt.registerFactory(() => DisenchantLootTemplateListViewModel());
    getIt.registerFactory(() => DisenchantLootTemplateDetailViewModel());
    getIt.registerFactory(() => FishingLootTemplateListViewModel());
    getIt.registerFactory(() => FishingLootTemplateDetailViewModel());
    getIt.registerFactory(() => MailLootTemplateListViewModel());
    getIt.registerFactory(() => MailLootTemplateDetailViewModel());
    getIt.registerFactory(() => ProspectingLootTemplateLinkedListViewModel());
    getIt.registerFactory(() => MillingLootTemplateLinkedListViewModel());
    getIt.registerFactory(() => SpellLootTemplateLinkedListViewModel());
    getIt.registerFactory(() => ReferenceLootTemplateListViewModel());
    getIt.registerFactory(() => ReferenceLootTemplateDetailViewModel());
    getIt.registerFactoryParam<
      SharedLootGlobalListViewModel,
      SharedLootKind,
      void
    >((kind, _) => SharedLootGlobalListViewModel(kind: kind));
    getIt.registerFactoryParam<SharedLootDetailViewModel, SharedLootKind, void>(
      (kind, _) => SharedLootDetailViewModel(kind: kind),
    );
    getIt.registerLazySingleton(() => SpellLootTemplateRepository());
    getIt.registerLazySingleton(() => CreatureLootTemplateRepository());
    getIt.registerLazySingleton(() => PickpocketingLootTemplateRepository());
    getIt.registerLazySingleton(() => SkinningLootTemplateRepository());
    getIt.registerLazySingleton(() => ItemLootTemplateRepository());
    getIt.registerLazySingleton(() => DisenchantLootTemplateRepository());
    getIt.registerLazySingleton(() => FishingLootTemplateRepository());
    getIt.registerLazySingleton(() => MailLootTemplateRepository());
    getIt.registerLazySingleton(() => ProspectingLootTemplateRepository());
    getIt.registerLazySingleton(() => MillingLootTemplateRepository());
    getIt.registerLazySingleton(() => ReferenceLootTemplateRepository());
    getIt.registerLazySingleton(() => GameObjectLootTemplateRepository());
  }
}
