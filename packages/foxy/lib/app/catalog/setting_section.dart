import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingSection {
  appearance(FoxyMsg.metadataSettingSectionAppearance),
  environment(FoxyMsg.metadataSettingSectionEnvironment),
  data(FoxyMsg.metadataSettingSectionData),
  preferences(FoxyMsg.metadataSettingSectionPreferences),
  about(FoxyMsg.metadataSettingSectionAbout);

  final FoxyMessage label;

  const SettingSection(this.label);
}
