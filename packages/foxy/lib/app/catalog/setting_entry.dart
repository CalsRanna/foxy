import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingEntry {
  combinedExport(
    SettingSection.data,
    FoxyMetadataMessages.settingEntryCombinedExport,
    FoxyMetadataMessages.settingEntryCombinedExportAction,
  ),
  dbcImport(
    SettingSection.data,
    FoxyMetadataMessages.settingEntryDbcImport,
    FoxyMetadataMessages.settingEntryDbcImportAction,
  ),
  dbcExport(
    SettingSection.data,
    FoxyMetadataMessages.settingEntryDbcExport,
    FoxyMetadataMessages.settingEntryDbcExportAction,
  ),
  mpqExport(
    SettingSection.data,
    FoxyMetadataMessages.settingEntryMpqExport,
    FoxyMetadataMessages.settingEntryMpqExportAction,
  ),
  iconExtract(
    SettingSection.data,
    FoxyMetadataMessages.settingEntryIconExtract,
    FoxyMetadataMessages.settingEntryIconExtractAction,
  ),
  dbcReminder(
    SettingSection.data,
    FoxyMetadataMessages.settingEntryDbcReminder,
  ),
  databaseConnection(
    SettingSection.environment,
    FoxyMetadataMessages.settingEntryDatabaseConnection,
    FoxyMetadataMessages.settingEntryDatabaseConnectionAction,
  ),
  themeMode(
    SettingSection.appearance,
    FoxyMetadataMessages.settingEntryThemeMode,
  ),
  themePreset(
    SettingSection.appearance,
    FoxyMetadataMessages.settingEntryThemePreset,
  ),
  fontFamily(
    SettingSection.appearance,
    FoxyMetadataMessages.settingEntryFontFamily,
  ),
  interfaceLanguage(SettingSection.appearance, FoxyLanguageMessages.title),
  localeTables(
    SettingSection.preferences,
    FoxyMetadataMessages.settingEntryLocaleTables,
  ),
  aiModel(
    SettingSection.preferences,
    FoxyMetadataMessages.settingEntryAiModel,
    FoxyMetadataMessages.settingEntryAiModelAction,
  ),
  appUpdates(
    SettingSection.about,
    FoxyMessage.literal('Foxy'),
    FoxyMetadataMessages.settingEntryAppUpdates,
  ),
  updateChannel(
    SettingSection.about,
    FoxyMetadataMessages.settingEntryUpdateChannel,
  ),
  autoUpdateCheck(
    SettingSection.about,
    FoxyMetadataMessages.settingEntryAutoUpdateCheck,
  ),
  feedback(
    SettingSection.about,
    FoxyMetadataMessages.settingEntryFeedback,
    FoxyMetadataMessages.settingEntryFeedbackAction,
  ),
  changelog(
    SettingSection.about,
    FoxyMetadataMessages.settingEntryChangelog,
    FoxyMetadataMessages.settingEntryChangelogAction,
  ),
  projectPage(
    SettingSection.about,
    FoxyMetadataMessages.settingEntryProjectPage,
    FoxyMetadataMessages.settingEntryProjectPageAction,
  );

  final SettingSection section;
  final FoxyMessage title;
  final FoxyMessage? _buttonLabel;

  const SettingEntry(this.section, this.title, [this._buttonLabel]);

  FoxyMessage get actionLabel => _buttonLabel ?? title;
}
