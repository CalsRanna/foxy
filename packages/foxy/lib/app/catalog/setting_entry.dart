import 'package:foxy/app/catalog/setting_section.dart';

enum SettingEntry {
  combinedExport(SettingSection.data, '一键导出 DBC 与 MPQ', '一键导出'),
  dbcImport(SettingSection.data, '导入 DBC 文件', '导入 DBC'),
  dbcExport(SettingSection.data, '导出 DBC 文件', '导出 DBC'),
  mpqExport(SettingSection.data, '导出 MPQ 补丁', '导出 MPQ'),
  iconExtract(SettingSection.data, '提取游戏图标', '提取'),
  dbcReminder(SettingSection.data, 'DBC 缺失启动提醒'),
  databaseConnection(SettingSection.environment, '数据库连接', '退出连接'),
  themeMode(SettingSection.appearance, '外观模式'),
  themePreset(SettingSection.appearance, '配色方案'),
  fontFamily(SettingSection.appearance, '界面字体'),
  localeTables(SettingSection.preferences, '使用独立本地化表'),
  aiModel(SettingSection.preferences, 'AI 模型', '配置'),
  appUpdates(SettingSection.about, 'Foxy', '检查更新'),
  updateChannel(SettingSection.about, '更新渠道'),
  autoUpdateCheck(SettingSection.about, '启动时自动检查更新'),
  feedback(SettingSection.about, '问题反馈', '反馈问题'),
  changelog(SettingSection.about, '更新日志', '查看'),
  projectPage(SettingSection.about, '项目主页', '打开');

  final SettingSection section;
  final String title;
  final String? _buttonLabel;

  const SettingEntry(this.section, this.title, [this._buttonLabel]);

  String get actionLabel => _buttonLabel ?? title;
}
