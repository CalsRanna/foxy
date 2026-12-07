import 'package:foxy/feature/game_data/rule/repository/condition_repository.dart';
import 'package:foxy/feature/game_data/rule/repository/disable_repository.dart';
import 'package:foxy/feature/game_data/rule/repository/smart_script_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_list_view_model.dart';
import 'package:foxy/feature/game_data/rule/view_model/disable_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/view_model/disable_list_view_model.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_list_view_model.dart';
import 'package:get_it/get_it.dart';

abstract final class RuleDi {
  static void register(GetIt getIt) {
    getIt.registerFactory(() => DisableListViewModel());
    getIt.registerFactory(() => DisableDetailViewModel());
    getIt.registerFactory(() => SmartScriptListViewModel());
    getIt.registerFactory(() => SmartScriptDetailViewModel());
    getIt.registerFactory(() => ConditionListViewModel());
    getIt.registerFactory(() => ConditionDetailViewModel());
    getIt.registerLazySingleton(() => ConditionRepository());
    getIt.registerLazySingleton(() => SmartScriptRepository());
    getIt.registerLazySingleton(() => DisableRepository());
  }
}
