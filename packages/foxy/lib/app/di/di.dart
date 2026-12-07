import 'package:foxy/app/di/feature_di.dart';
import 'package:foxy/app/di/game_data_di.dart';
import 'package:foxy/app/di/shared_di.dart';
import 'package:get_it/get_it.dart';

// ignore: foxy_lint/class_file_name_match
class DI {
  static final _instance = GetIt.instance;

  static void ensureInitialized() {
    SharedDi.register(_instance);
    GameDataDi.register(_instance);
    FeatureDi.register(_instance);
  }
}
