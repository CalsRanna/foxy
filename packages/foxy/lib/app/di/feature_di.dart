import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/feature/activity_log/use_case/activity_sql_exporter.dart';
import 'package:foxy/feature/activity_log/use_case/rollback_activity_log_use_case.dart';
import 'package:foxy/feature/agent/storage/agent_session_store.dart';
import 'package:foxy/feature/agent/tool/find_foxy_feature_tool.dart';
import 'package:foxy/feature/agent/tool/list_activity_changes_tool.dart';
import 'package:foxy/feature/agent/tool/list_foxy_table_coverage_tool.dart';
import 'package:foxy/feature/agent/tool/search_game_entities_tool.dart';
import 'package:foxy/feature/agent/use_case/agent_chat_use_case.dart';
import 'package:foxy/feature/agent/use_case/agent_provider_config_use_case.dart';
import 'package:foxy/feature/agent/use_case/agent_read_only_data_source.dart';
import 'package:foxy/feature/agent/use_case/load_record_context_summary_use_case.dart';
import 'package:foxy/feature/agent/view_model/agent_provider_state_view_model.dart';
import 'package:foxy/feature/agent/view_model/agent_view_model.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_repository.dart';
import 'package:foxy/feature/data_sync/use_case/check_dbc_reminder_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/extract_game_icons_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/import_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/use_case/mpq_export_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/data_sync_state_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/icon_extract_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/feature/integrity/use_case/where_used_query_use_case.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/feature/shell/repository/setting_repository.dart';
import 'package:foxy/feature/shell/repository/version_repository.dart';
import 'package:foxy/feature/shell/use_case/bootstrap_application_use_case.dart';
import 'package:foxy/feature/shell/use_case/collect_feedback_diagnostics_use_case.dart';
import 'package:foxy/feature/shell/use_case/global_entity_search_use_case.dart';
import 'package:foxy/feature/shell/view_model/bootstrap_workflow_view_model.dart';
import 'package:foxy/feature/shell/view_model/dashboard_read_view_model.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/feature/shell/view_model/more_read_view_model.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/feature/shell/view_model/update_view_model.dart';
import 'package:foxy/shared/platform/foxy_build.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:package_info_plus/package_info_plus.dart';

abstract final class FeatureDi {
  static void register(GetIt getIt) {
    // Stores, workers, and repositories.
    getIt.registerLazySingleton(() => AgentSessionStore());
    getIt.registerLazySingleton(() => DbcSyncUtil());
    getIt.registerLazySingleton(() => DbcExportRepository());
    getIt.registerLazySingleton(() => FeatureRepository());
    getIt.registerLazySingleton(() => SettingRepository());
    getIt.registerLazySingleton(() => VersionRepository());

    // Use cases.
    getIt.registerLazySingleton(
      () => AgentProviderConfigUseCase(getIt.get<ConfigUtil>()),
    );
    getIt.registerLazySingleton(
      () => AgentReadOnlyDataSource(getIt.get<ConfigUtil>()),
    );
    getIt.registerLazySingleton(
      () => LoadRecordContextSummaryUseCase(
        dataSource: getIt.get<AgentReadOnlyDataSource>(),
      ),
    );
    getIt.registerLazySingleton(
      () => ImportDbcUseCase(
        configUtil: getIt.get<ConfigUtil>(),
        dbcSyncUtil: getIt.get<DbcSyncUtil>(),
        onTablesChanged: () =>
            getIt.get<GlobalEntitySearchUseCase>().resetCache(),
      ),
    );
    getIt.registerLazySingleton(
      () => ExtractGameIconsUseCase(configUtil: getIt.get<ConfigUtil>()),
    );
    getIt.registerLazySingleton(
      () => ExportDbcUseCase(
        repository: getIt.get<DbcExportRepository>(),
        dbcSyncUtil: getIt.get<DbcSyncUtil>(),
      ),
    );
    getIt.registerLazySingleton(
      () => MpqExportUseCase(
        repository: getIt.get<DbcExportRepository>(),
        dbcSyncUtil: getIt.get<DbcSyncUtil>(),
      ),
    );
    getIt.registerLazySingleton(
      () => CombinedExportUseCase(
        repository: getIt.get<DbcExportRepository>(),
        dbcSyncUtil: getIt.get<DbcSyncUtil>(),
      ),
    );
    getIt.registerLazySingleton(
      () => BootstrapApplicationUseCase(
        configUtil: getIt.get<ConfigUtil>(),
        featureRepository: getIt.get<FeatureRepository>(),
        settingRepository: getIt.get<SettingRepository>(),
        versionRepository: getIt.get<VersionRepository>(),
      ),
    );
    getIt.registerLazySingleton(
      () => CollectFeedbackDiagnosticsUseCase(
        configUtil: getIt.get<ConfigUtil>(),
        versionRepository: getIt.get<VersionRepository>(),
        loadAppVersion: () async {
          final info = await PackageInfo.fromPlatform();
          return FoxyBuild.versionLabel(info);
        },
        loadDbcSummary: () async {
          if (Database.instance.config == null) return null;
          final checks = await getIt.get<DbcSyncUtil>().checkTables();
          final imported = checks
              .where((item) => item.state == DbcTableState.ready)
              .length;
          return (imported, checks.length);
        },
      ),
    );
    getIt.registerLazySingleton(
      () => GlobalEntitySearchUseCase(
        dataSource: getIt.get<AgentReadOnlyDataSource>(),
      ),
    );
    getIt.registerLazySingleton(
      () => CheckDbcReminderUseCase(
        checkTables: () => getIt.get<DbcSyncUtil>().checkTables(),
        configUtil: getIt.get<ConfigUtil>(),
      ),
    );
    getIt.registerLazySingleton(() => const ExportActivitySqlUseCase());
    getIt.registerLazySingleton(() => const RollbackActivityLogUseCase());
    getIt.registerLazySingleton(
      () => WhereUsedQueryUseCase(
        graph: getIt.get<ReferenceGraph>(),
        routeKeyColumnsFor: getIt.get<RouteResolver>().routeKeyColumns,
      ),
    );
    getIt.registerLazySingleton(
      () => IntegrityCheckUseCase(
        graph: getIt.get<ReferenceGraph>(),
        routeKeyColumnsFor: getIt.get<RouteResolver>().routeKeyColumns,
      ),
    );

    // Keep the scan and its filters until the database disconnects.
    getIt.registerLazySingleton(
      () => IntegrityCheckViewModel(),
      dispose: (vm) => vm.dispose(),
    );

    // Global state and workflow view models (eager singletons).
    getIt.registerSingleton(FeatureStateViewModel());
    getIt.registerSingleton(AgentProviderStateViewModel());
    getIt.registerSingleton(DbcImportWorkflowViewModel());
    getIt.registerSingleton(DbcExportWorkflowViewModel());
    getIt.registerSingleton(MpqExportWorkflowViewModel());
    getIt.registerSingleton(CombinedExportWorkflowViewModel());
    getIt.registerSingleton(IconExtractWorkflowViewModel());
    getIt.registerSingleton(DataSyncStateViewModel());
    getIt.registerSingleton(DatabaseSessionViewModel());
    getIt.registerSingleton(SetupStatusViewModel());
    getIt.registerSingleton(
      UpdateViewModel(
        updateChannel: () =>
            getIt.get<FoxyStateViewModel>().updateChannel.value,
        autoCheckEnabled: () =>
            getIt.get<FoxyStateViewModel>().autoUpdateCheckEnabled.value,
      ),
    );

    // Page-level interaction view models (factories).
    getIt.registerFactory(
      () => AgentViewModel(
        recordSummaryLoader: getIt.get<LoadRecordContextSummaryUseCase>(),
        chatFactory:
            ({required provider, required catalog, required dataSource}) {
              final features = getIt
                  .get<FeatureStateViewModel>()
                  .allFeatures
                  .value;
              final query = dataSource is AgentReadOnlyDataSource
                  ? dataSource.queryParameterized
                  : null;
              return AgentChatUseCase(
                provider: provider,
                catalog: catalog,
                dataSource: dataSource,
                featureTool: FindFoxyFeatureTool(features),
                coverageTool: ListFoxyTableCoverageTool(
                  modules: features,
                  catalog: catalog,
                ),
                searchEntitiesTool: query == null
                    ? null
                    : SearchGameEntitiesTool(catalog: catalog, query: query),
                activityChangesTool: query == null
                    ? null
                    : ListActivityChangesTool(catalog: catalog, query: query),
              );
            },
      ),
    );
    getIt.registerFactory(() => BootstrapWorkflowViewModel());
    getIt.registerFactory(() => DashboardReadViewModel());
    getIt.registerFactory(
      () => MoreReadViewModel(getIt.get<FeatureStateViewModel>().allFeatures),
    );
  }
}
