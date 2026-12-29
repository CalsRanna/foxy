import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingEntry {
  combinedExport(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryCombinedExport,
    FoxyMsg.metadataSettingEntryCombinedExport2,
  ),
  dbcImport(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryDbcImport,
    FoxyMsg.metadataSettingEntryDbcImport2,
  ),
  dbcExport(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryDbcExport,
    FoxyMsg.metadataSettingEntryDbcExport2,
  ),
  mpqExport(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryMpqExport,
    FoxyMsg.metadataSettingEntryMpqExport2,
  ),
  iconExtract(
    SettingSection.data,
    FoxyMsg.metadataSettingEntryIconExtract,
    FoxyMsg.metadataSettingEntryIconExtract2,
  ),
  dbcReminder(SettingSection.data, FoxyMsg.metadataSettingEntryDbcReminder),
  databaseConnection(
    SettingSection.environment,
    FoxyMsg.metadataSettingEntryDatabaseConnection,
    FoxyMsg.metadataSettingEntryDatabaseConnection2,
  ),
  themeMode(SettingSection.appearance, FoxyMsg.metadataSettingEntryThemeMode),
  themePreset(
    SettingSection.appearance,
    FoxyMsg.metadataSettingEntryThemePreset,
  ),
  fontFamily(SettingSection.appearance, FoxyMsg.metadataSettingEntryFontFamily),
  localeTables(
    SettingSection.preferences,
    FoxyMsg.metadataSettingEntryLocaleTables,
  ),
  aiModel(
    SettingSection.preferences,
    FoxyMsg.metadataSettingEntryAiModel,
    FoxyMsg.metadataSettingEntryAiModel2,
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
    FoxyMsg.metadataSettingEntryFeedback2,
  ),
  changelog(
    SettingSection.about,
    FoxyMsg.metadataSettingEntryChangelog,
    FoxyMsg.metadataSettingEntryChangelog2,
  ),
  projectPage(
    SettingSection.about,
    FoxyMsg.metadataSettingEntryProjectPage,
    FoxyMsg.metadataSettingEntryProjectPage2,
  );

  final SettingSection section;
  final FoxyMessage title;
  final FoxyMessage? _buttonLabel;

  const SettingEntry(this.section, this.title, [this._buttonLabel]);

  FoxyMessage get actionLabel => _buttonLabel ?? title;
}
