import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingSection {
  appearance(FoxyMetadataAppMessages.settingSectionAppearance),
  environment(FoxyMetadataAppMessages.settingSectionEnvironment),
  data(FoxyMetadataAppMessages.settingSectionData),
  preferences(FoxyMetadataAppMessages.settingSectionPreferences),
  about(FoxyMetadataAppMessages.settingSectionAbout);

  final FoxyMessage label;

  const SettingSection(this.label);
}
