import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingSection {
  appearance(FoxyMetadataMessages.settingSectionAppearance),
  environment(FoxyMetadataMessages.settingSectionEnvironment),
  data(FoxyMetadataMessages.settingSectionData),
  preferences(FoxyMetadataMessages.settingSectionPreferences),
  about(FoxyMetadataMessages.settingSectionAbout);

  final FoxyMessage label;

  const SettingSection(this.label);
}
