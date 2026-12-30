import 'package:foxy_i18n/foxy_i18n.dart';

enum SettingSection {
  appearance(FoxyConstMessages.metadataSettingSectionAppearance),
  environment(FoxyConstMessages.metadataSettingSectionEnvironment),
  data(FoxyConstMessages.metadataSettingSectionData),
  preferences(FoxyConstMessages.metadataSettingSectionPreferences),
  about(FoxyConstMessages.metadataSettingSectionAbout);

  final FoxyMessage label;

  const SettingSection(this.label);
}
