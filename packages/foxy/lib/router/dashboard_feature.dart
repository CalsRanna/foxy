/// Non-table workspace features surfaced on the Dashboard, kept in sync
/// between UI documentation and the agent feature-discovery tool via
/// exhaustive switches.
enum DashboardFeature {
  frequentModules('常用功能'),
  activityLog('动态'),
  activityLogRollback('撤销变更'),
  activityLogSqlExport('导出 SQL'),
  versionInfo('版本信息'),
  shortcutGuide('快捷操作');

  final String label;

  const DashboardFeature(this.label);
}
