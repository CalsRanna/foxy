import 'package:foxy_i18n/foxy_i18n.dart';

/// Non-table workspace features surfaced on the Dashboard, kept in sync
/// between UI documentation and the agent feature-discovery tool via
/// exhaustive switches.
enum DashboardFeature {
  frequentModules(FoxyMetadataMessages.dashboardFeatureFrequentModules),
  activityLog(FoxyMetadataMessages.dashboardFeatureActivityLog),
  activityLogRollback(FoxyMetadataMessages.dashboardFeatureActivityLogRollback),
  activityLogSqlExport(
    FoxyMetadataMessages.dashboardFeatureActivityLogSqlExport,
  ),
  versionInfo(FoxyMetadataMessages.dashboardFeatureVersionInfo),
  shortcutGuide(FoxyMetadataMessages.dashboardFeatureShortcutGuide);

  final FoxyMessage label;

  const DashboardFeature(this.label);
}
