import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/data_sync_state_view_model.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/feature/shell/use_case/bootstrap_application_use_case.dart';
import 'package:foxy/feature/shell/use_case/global_entity_search_use_case.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:signals/signals.dart';

/// Coordinates state tied to the active database connection.
final class DatabaseSessionViewModel {
  final _appState = GetIt.instance.get<FoxyStateViewModel>();
  final _dataSync = GetIt.instance.get<DataSyncStateViewModel>();

  /// Name of the connected world database, shown in the top bar.
  final worldDatabase = signal<String?>(null);

  bool get canDisconnect => !_dataSync.isRunning;

  MysqlConfig? get config => Database.instance.config;

  void applyBootstrap(BootstrapApplicationResult result) {
    worldDatabase.value = Database.instance.config?.database;
    _appState.setLocaleSettings(
      hasLocaleTables: result.hasLocaleTables,
      localeEnabled: result.localeEnabled,
    );
    GetIt.instance.get<FeatureStateViewModel>().replaceFeatures(
      result.features,
    );
  }

  /// A workflow may have started while the confirmation dialog was open.
  Future<bool> disconnect() async {
    if (!canDisconnect) return false;

    final getIt = GetIt.instance;
    if (getIt.checkLazySingletonInstanceExists<IntegrityCheckViewModel>()) {
      getIt.get<IntegrityCheckViewModel>().cancelScan();
    }
    await Database.instance.close();
    worldDatabase.value = null;

    // Drop connection-specific state without constructing unused services.
    await getIt.resetLazySingleton<IntegrityCheckViewModel>();
    if (getIt.isRegistered<GlobalEntitySearchUseCase>() &&
        getIt.checkLazySingletonInstanceExists<GlobalEntitySearchUseCase>()) {
      getIt.get<GlobalEntitySearchUseCase>().resetCache();
    }
    _appState.resetSession();
    if (getIt.isRegistered<FeatureStateViewModel>()) {
      getIt.get<FeatureStateViewModel>().resetSession();
    }
    return true;
  }
}
