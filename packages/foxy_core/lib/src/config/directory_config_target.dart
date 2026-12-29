import 'package:foxy_i18n/foxy_i18n.dart';

/// Directory-config targets: client directory / server directory.
///
/// Shared metadata used by both the settings/setup UI and the agent feature
/// discovery tool, keeping `router/` independent of `widget/`.
enum DirectoryConfigTarget {
  clientDir(
    title: FoxyMsg.metadataSetupStatusViewModelClientDirectory,
    description: FoxyMsg.metadataDirectoryConfigTargetClientDirDescription,
  ),
  serverDir(
    title: FoxyMsg.metadataSetupStatusViewModelServerDirectory,
    description: FoxyMsg.metadataDirectoryConfigTargetServerDirDescription,
  );

  static const groupLabel = FoxyMsg.metadataDirectoryConfigTargetGroupLabel;

  final FoxyMessage title;
  final FoxyMessage description;

  const DirectoryConfigTarget({required this.title, required this.description});
}
