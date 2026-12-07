/// Directory-config targets: client directory / server directory.
///
/// Shared metadata used by both the settings/setup UI and the agent feature
/// discovery tool, keeping `router/` independent of `widget/`.
enum DirectoryConfigTarget {
  clientDir(
    title: '客户端目录',
    description:
        '魔兽客户端根目录（含 Data 目录及其语言归档），用于从 MPQ 归档提取游戏图标。'
        '保存时自动检测 MPQ 归档所在位置。',
  ),
  serverDir(
    title: '服务端目录',
    description:
        '服务端根目录（如 AzerothCore）。保存时自动在其中搜索 DBC 文件所在目录，'
        '用于导入/导出 DBC 数据到 foxy 库。',
  );

  static const groupLabel = '目录设置';

  final String title;
  final String description;

  const DirectoryConfigTarget({required this.title, required this.description});
}
