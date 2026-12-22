import 'package:package_info_plus/package_info_plus.dart';

abstract final class FoxyBuild {
  static const isNightly = String.fromEnvironment('FOXY_CHANNEL') == 'nightly';
  static const _label = String.fromEnvironment('FOXY_NIGHTLY_LABEL');

  static String versionLabel(PackageInfo info) {
    if (!isNightly) return '${info.version}+${info.buildNumber}';
    return 'Nightly ${info.version} · $_label (#${info.buildNumber})';
  }
}
