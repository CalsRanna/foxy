import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingEntry {
  combinedExport(
    SettingSection.data,
    FoxyConstMessages.metadataSettingEntryCombinedExport,
    FoxyConstMessages.metadataSettingEntryCombinedExportAction,
  ),
  dbcImport(
    SettingSection.data,
    FoxyConstMessages.metadataSettingEntryDbcImport,
    FoxyConstMessages.metadataSettingEntryDbcImportAction,
  ),
  dbcExport(
    SettingSection.data,
    FoxyConstMessages.metadataSettingEntryDbcExport,
    FoxyConstMessages.metadataSettingEntryDbcExportAction,
  ),
  mpqExport(
    SettingSection.data,
    FoxyConstMessages.metadataSettingEntryMpqExport,
    FoxyConstMessages.metadataSettingEntryMpqExportAction,
  ),
  iconExtract(
    SettingSection.data,
    FoxyConstMessages.metadataSettingEntryIconExtract,
    FoxyConstMessages.metadataSettingEntryIconExtractAction,
  ),
  dbcReminder(
    SettingSection.data,
    FoxyConstMessages.metadataSettingEntryDbcReminder,
  ),
  databaseConnection(
    SettingSection.environment,
    FoxyConstMessages.metadataSettingEntryDatabaseConnection,
    FoxyConstMessages.metadataSettingEntryDatabaseConnectionAction,
  ),
  themeMode(
    SettingSection.appearance,
    FoxyConstMessages.metadataSettingEntryThemeMode,
  ),
  themePreset(
    SettingSection.appearance,
    FoxyConstMessages.metadataSettingEntryThemePreset,
  ),
  fontFamily(
    SettingSection.appearance,
    FoxyConstMessages.metadataSettingEntryFontFamily,
  ),
  interfaceLanguage(SettingSection.appearance, FoxyConstMessages.languageTitle),
  localeTables(
    SettingSection.preferences,
    FoxyConstMessages.metadataSettingEntryLocaleTables,
  ),
  aiModel(
    SettingSection.preferences,
    FoxyConstMessages.metadataSettingEntryAiModel,
    FoxyConstMessages.metadataSettingEntryAiModelAction,
  ),
  appUpdates(
    SettingSection.about,
    FoxyMessage.literal('Foxy'),
    FoxyConstMessages.metadataSettingEntryAppUpdates,
  ),
  updateChannel(
    SettingSection.about,
    FoxyConstMessages.metadataSettingEntryUpdateChannel,
  ),
  autoUpdateCheck(
    SettingSection.about,
    FoxyConstMessages.metadataSettingEntryAutoUpdateCheck,
  ),
  feedback(
    SettingSection.about,
    FoxyConstMessages.metadataSettingEntryFeedback,
    FoxyConstMessages.metadataSettingEntryFeedbackAction,
  ),
  changelog(
    SettingSection.about,
    FoxyConstMessages.metadataSettingEntryChangelog,
    FoxyConstMessages.metadataSettingEntryChangelogAction,
  ),
  projectPage(
    SettingSection.about,
    FoxyConstMessages.metadataSettingEntryProjectPage,
    FoxyConstMessages.metadataSettingEntryProjectPageAction,
  );

  final SettingSection section;
  final FoxyMessage title;
  final FoxyMessage? _buttonLabel;

  const SettingEntry(this.section, this.title, [this._buttonLabel]);

  FoxyMessage get actionLabel => _buttonLabel ?? title;
}
