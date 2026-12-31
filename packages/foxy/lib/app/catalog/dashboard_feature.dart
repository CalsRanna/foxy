import 'package:foxy_i18n/foxy_i18n.dart';

/// Non-table workspace features surfaced on the Dashboard, kept in sync
/// between UI documentation and the agent feature-discovery tool via
/// exhaustive switches.
enum DashboardFeature {
  frequentModules(FoxyMetadataAppMessages.dashboardFeatureFrequentModules),
  activityLog(FoxyMetadataAppMessages.dashboardFeatureActivityLog),
  activityLogRollback(
    FoxyMetadataAppMessages.dashboardFeatureActivityLogRollback,
  ),
  activityLogSqlExport(
    FoxyMetadataAppMessages.dashboardFeatureActivityLogSqlExport,
  ),
  versionInfo(FoxyMetadataAppMessages.dashboardFeatureVersionInfo),
  shortcutGuide(FoxyMetadataAppMessages.dashboardFeatureShortcutGuide);

  final FoxyMessage label;

  const DashboardFeature(this.label);
}
