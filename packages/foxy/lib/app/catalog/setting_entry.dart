import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingEntry {
  combinedExport(
    SettingSection.data,
    FoxyMetadataAppMessages.settingEntryCombinedExport,
    FoxyMetadataAppMessages.settingEntryCombinedExportAction,
  ),
  dbcImport(
    SettingSection.data,
    FoxyMetadataAppMessages.settingEntryDbcImport,
    FoxyMetadataAppMessages.settingEntryDbcImportAction,
  ),
  dbcExport(
    SettingSection.data,
    FoxyMetadataAppMessages.settingEntryDbcExport,
    FoxyMetadataAppMessages.settingEntryDbcExportAction,
  ),
  mpqExport(
    SettingSection.data,
    FoxyMetadataAppMessages.settingEntryMpqExport,
    FoxyMetadataAppMessages.settingEntryMpqExportAction,
  ),
  iconExtract(
    SettingSection.data,
    FoxyMetadataAppMessages.settingEntryIconExtract,
    FoxyMetadataAppMessages.settingEntryIconExtractAction,
  ),
  dbcReminder(
    SettingSection.data,
    FoxyMetadataAppMessages.settingEntryDbcReminder,
  ),
  databaseConnection(
    SettingSection.environment,
    FoxyMetadataAppMessages.settingEntryDatabaseConnection,
    FoxyMetadataAppMessages.settingEntryDatabaseConnectionAction,
  ),
  themeMode(
    SettingSection.appearance,
    FoxyMetadataAppMessages.settingEntryThemeMode,
  ),
  themePreset(
    SettingSection.appearance,
    FoxyMetadataAppMessages.settingEntryThemePreset,
  ),
  fontFamily(
    SettingSection.appearance,
    FoxyMetadataAppMessages.settingEntryFontFamily,
  ),
  interfaceLanguage(SettingSection.appearance, FoxyLanguageMessages.title),
  localeTables(
    SettingSection.preferences,
    FoxyMetadataAppMessages.settingEntryLocaleTables,
  ),
  aiModel(
    SettingSection.preferences,
    FoxyMetadataAppMessages.settingEntryAiModel,
    FoxyMetadataAppMessages.settingEntryAiModelAction,
  ),
  appUpdates(
    SettingSection.about,
    FoxyMessage.literal('Foxy'),
    FoxyMetadataAppMessages.settingEntryAppUpdates,
  ),
  updateChannel(
    SettingSection.about,
    FoxyMetadataAppMessages.settingEntryUpdateChannel,
  ),
  autoUpdateCheck(
    SettingSection.about,
    FoxyMetadataAppMessages.settingEntryAutoUpdateCheck,
  ),
  feedback(
    SettingSection.about,
    FoxyMetadataAppMessages.settingEntryFeedback,
    FoxyMetadataAppMessages.settingEntryFeedbackAction,
  ),
  changelog(
    SettingSection.about,
    FoxyMetadataAppMessages.settingEntryChangelog,
    FoxyMetadataAppMessages.settingEntryChangelogAction,
  ),
  projectPage(
    SettingSection.about,
    FoxyMetadataAppMessages.settingEntryProjectPage,
    FoxyMetadataAppMessages.settingEntryProjectPageAction,
  );

  final SettingSection section;
  final FoxyMessage title;
  final FoxyMessage? _buttonLabel;

  const SettingEntry(this.section, this.title, [this._buttonLabel]);

  FoxyMessage get actionLabel => _buttonLabel ?? title;
}
