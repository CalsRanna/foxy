import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy_core/foxy_core.dart';

enum SettingEntry {
  combinedExport(
    SettingSection.data,
    FoxyDefaults.metadataSettingEntryCombinedExport,
    FoxyDefaults.metadataSettingEntryCombinedExport2,
  ),
  dbcImport(
    SettingSection.data,
    FoxyDefaults.metadataSettingEntryDbcImport,
    FoxyDefaults.metadataSettingEntryDbcImport2,
  ),
  dbcExport(
    SettingSection.data,
    FoxyDefaults.metadataSettingEntryDbcExport,
    FoxyDefaults.metadataSettingEntryDbcExport2,
  ),
  mpqExport(
    SettingSection.data,
    FoxyDefaults.metadataSettingEntryMpqExport,
    FoxyDefaults.metadataSettingEntryMpqExport2,
  ),
  iconExtract(
    SettingSection.data,
    FoxyDefaults.metadataSettingEntryIconExtract,
    FoxyDefaults.metadataSettingEntryIconExtract2,
  ),
  dbcReminder(
    SettingSection.data,
    FoxyDefaults.metadataSettingEntryDbcReminder,
  ),
  databaseConnection(
    SettingSection.environment,
    FoxyDefaults.metadataSettingEntryDatabaseConnection,
    FoxyDefaults.metadataSettingEntryDatabaseConnection2,
  ),
  themeMode(
    SettingSection.appearance,
    FoxyDefaults.metadataSettingEntryThemeMode,
  ),
  themePreset(
    SettingSection.appearance,
    FoxyDefaults.metadataSettingEntryThemePreset,
  ),
  fontFamily(
    SettingSection.appearance,
    FoxyDefaults.metadataSettingEntryFontFamily,
  ),
  localeTables(
    SettingSection.preferences,
    FoxyDefaults.metadataSettingEntryLocaleTables,
  ),
  aiModel(
    SettingSection.preferences,
    FoxyDefaults.metadataSettingEntryAiModel,
    FoxyDefaults.metadataSettingEntryAiModel2,
  ),
  appUpdates(
    SettingSection.about,
    'Foxy',
    FoxyDefaults.metadataSettingEntryAppUpdates,
  ),
  updateChannel(
    SettingSection.about,
    FoxyDefaults.metadataSettingEntryUpdateChannel,
  ),
  autoUpdateCheck(
    SettingSection.about,
    FoxyDefaults.metadataSettingEntryAutoUpdateCheck,
  ),
  feedback(
    SettingSection.about,
    FoxyDefaults.metadataSettingEntryFeedback,
    FoxyDefaults.metadataSettingEntryFeedback2,
  ),
  changelog(
    SettingSection.about,
    FoxyDefaults.metadataSettingEntryChangelog,
    FoxyDefaults.metadataSettingEntryChangelog2,
  ),
  projectPage(
    SettingSection.about,
    FoxyDefaults.metadataSettingEntryProjectPage,
    FoxyDefaults.metadataSettingEntryProjectPage2,
  );

  final SettingSection section;
  final String title;
  final String? _buttonLabel;

  const SettingEntry(this.section, this.title, [this._buttonLabel]);

  String get actionLabel => _buttonLabel ?? title;
}
