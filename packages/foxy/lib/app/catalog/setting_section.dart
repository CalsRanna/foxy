import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingSection {
  appearance(FoxyDefaults.metadataSettingSectionAppearance),
  environment(FoxyDefaults.metadataSettingSectionEnvironment),
  data(FoxyDefaults.metadataSettingSectionData),
  preferences(FoxyDefaults.metadataSettingSectionPreferences),
  about(FoxyDefaults.metadataSettingSectionAbout);

  final String label;

  const SettingSection(this.label);
}
