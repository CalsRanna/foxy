import 'package:foxy_i18n/foxy_i18n.dart';

/// Non-table workspace features surfaced on the Dashboard, kept in sync
/// between UI documentation and the agent feature-discovery tool via
/// exhaustive switches.
enum DashboardFeature {
  frequentModules(FoxyMsg.metadataDashboardFeatureFrequentModules),
  activityLog(FoxyMsg.metadataDashboardFeatureActivityLog),
  activityLogRollback(FoxyMsg.metadataDashboardFeatureActivityLogRollback),
  activityLogSqlExport(FoxyMsg.metadataDashboardFeatureActivityLogSqlExport),
  versionInfo(FoxyMsg.metadataDashboardFeatureVersionInfo),
  shortcutGuide(FoxyMsg.metadataDashboardFeatureShortcutGuide);

  final FoxyMessage label;

  const DashboardFeature(this.label);
}
