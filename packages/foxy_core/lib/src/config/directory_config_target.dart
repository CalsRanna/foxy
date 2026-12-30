import 'package:foxy_i18n/message.dart';

/// Directory-config targets: client directory / server directory.
///
/// Shared metadata used by both the settings/setup UI and the agent feature
/// discovery tool, keeping `router/` independent of `widget/`.
enum DirectoryConfigTarget {
  clientDir(
    title: FoxyMetadataMessages.setupStatusViewModelClientDirectory,
    description: FoxyMetadataMessages.directoryConfigTargetClientDirDescription,
  ),
  serverDir(
    title: FoxyMetadataMessages.setupStatusViewModelServerDirectory,
    description: FoxyMetadataMessages.directoryConfigTargetServerDirDescription,
  );

  static const groupLabel =
      FoxyMetadataMessages.directoryConfigTargetGroupLabel;

  final FoxyMessage title;
  final FoxyMessage description;

  const DirectoryConfigTarget({required this.title, required this.description});
}
