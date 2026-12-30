import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingEntry {
  combinedExport(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryCombinedExport,
    FoxyMsg.metadataSettingEntryCombinedExportAction,
  ),
  dbcImport(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryDbcImport,
    FoxyMsg.metadataSettingEntryDbcImportAction,
  ),
  dbcExport(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryDbcExport,
    FoxyMsg.metadataSettingEntryDbcExportAction,
  ),
  mpqExport(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryMpqExport,
    FoxyMsg.metadataSettingEntryMpqExportAction,
  ),
  iconExtract(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryIconExtract,
    FoxyMsg.metadataSettingEntryIconExtractAction,
  ),
  dbcReminder(SettingSection.data, FoxyMsg.metadataSettingEntryDbcReminder),
  databaseConnection(
    SettingSection.environment,
    FoxyMsg.metadataSettingEntryDatabaseConnection,
    FoxyMsg.metadataSettingEntryDatabaseConnectionAction,
  ),
  themeMode(SettingSection.appearance, FoxyMsg.metadataSettingEntryThemeMode),
  themePreset(
    SettingSection.appearance,
    FoxyMsg.metadataSettingEntryThemePreset,
  ),
  fontFamily(SettingSection.appearance, FoxyMsg.metadataSettingEntryFontFamily),
  interfaceLanguage(SettingSection.appearance, FoxyMsg.languageTitle),
  localeTables(
    SettingSection.preferences,
    FoxyMsg.metadataSettingEntryLocaleTables,
  ),
  aiModel(
    SettingSection.preferences,
    FoxyMsg.metadataSettingEntryAiModel,
    FoxyMsg.metadataSettingEntryAiModelAction,
  ),
  appUpdates(
    SettingSection.about,
    FoxyMessage.literal('Foxy'),
    FoxyMsg.metadataSettingEntryAppUpdates,
  ),
  updateChannel(
    SettingSection.about,
    FoxyMsg.metadataSettingEntryUpdateChannel,
  ),
  autoUpdateCheck(
    SettingSection.about,
    FoxyMsg.metadataSettingEntryAutoUpdateCheck,
  ),
  feedback(
    SettingSection.about,
    FoxyMsg.metadataSettingEntryFeedback,
    FoxyMsg.metadataSettingEntryFeedbackAction,
  ),
  changelog(
    SettingSection.about,
    FoxyMsg.metadataSettingEntryChangelog,
    FoxyMsg.metadataSettingEntryChangelogAction,
  ),
  projectPage(
    SettingSection.about,
    FoxyMsg.metadataSettingEntryProjectPage,
    FoxyMsg.metadataSettingEntryProjectPageAction,
  );

  final SettingSection section;
  final FoxyMessage title;
  final FoxyMessage? _buttonLabel;

  const SettingEntry(this.section, this.title, [this._buttonLabel]);

  FoxyMessage get actionLabel => _buttonLabel ?? title;
}
