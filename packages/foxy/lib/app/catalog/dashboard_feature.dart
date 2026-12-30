import 'package:foxy_i18n/foxy_i18n.dart';

/// Non-table workspace features surfaced on the Dashboard, kept in sync
/// between UI documentation and the agent feature-discovery tool via
/// exhaustive switches.
enum DashboardFeature {
  frequentModules(FoxyConstMessages.metadataDashboardFeatureFrequentModules),
  activityLog(FoxyConstMessages.metadataDashboardFeatureActivityLog),
  activityLogRollback(
    FoxyConstMessages.metadataDashboardFeatureActivityLogRollback,
  ),
  activityLogSqlExport(
    FoxyConstMessages.metadataDashboardFeatureActivityLogSqlExport,
  ),
  versionInfo(FoxyConstMessages.metadataDashboardFeatureVersionInfo),
  shortcutGuide(FoxyConstMessages.metadataDashboardFeatureShortcutGuide);

  final FoxyMessage label;

  const DashboardFeature(this.label);
}
