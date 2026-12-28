import 'package:foxy_core/foxy_defaults.dart';

/// Directory-config targets: client directory / server directory.
///
/// Shared metadata used by both the settings/setup UI and the agent feature
/// discovery tool, keeping `router/` independent of `widget/`.
enum DirectoryConfigTarget {
  clientDir(
    title: FoxyDefaults.metadataSetupStatusViewModelClientDirectory,
    description: FoxyDefaults.metadataDirectoryConfigTargetClientDirDescription,
  ),
  serverDir(
    title: FoxyDefaults.metadataSetupStatusViewModelServerDirectory,
    description: FoxyDefaults.metadataDirectoryConfigTargetServerDirDescription,
  );

  static const groupLabel =
      FoxyDefaults.metadataDirectoryConfigTargetGroupLabel;

  final String title;
  final String description;

  const DirectoryConfigTarget({required this.title, required this.description});
}
