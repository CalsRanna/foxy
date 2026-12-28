import 'package:foxy_core/foxy_core.dart';

/// Non-table workspace features surfaced on the Dashboard, kept in sync
/// between UI documentation and the agent feature-discovery tool via
/// exhaustive switches.
enum DashboardFeature {
  frequentModules(FoxyDefaults.metadataDashboardFeatureFrequentModules),
  activityLog(FoxyDefaults.metadataDashboardFeatureActivityLog),
  activityLogRollback(FoxyDefaults.metadataDashboardFeatureActivityLogRollback),
  activityLogSqlExport(
    FoxyDefaults.metadataDashboardFeatureActivityLogSqlExport,
  ),
  versionInfo(FoxyDefaults.metadataDashboardFeatureVersionInfo),
  shortcutGuide(FoxyDefaults.metadataDashboardFeatureShortcutGuide);

  final String label;

  const DashboardFeature(this.label);
}
