// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'asset_messages.dart';

abstract final class AssetMessages {
  static AssetMessage diagnostic(String detail) =>
      AssetMessage._("assets.diagnostic", detail, [detail]);
  static AssetMessage emptyData(String clientDir) => AssetMessage._(
    "assets.emptyData",
    ["未在客户端目录中找到 Data/<locale> 归档目录：", clientDir, "（Data 目录下没有子目录）"].join(),
    [clientDir],
  );
  static AssetMessage emptyFile(String path) =>
      AssetMessage._("assets.emptyFile", [path, ": 提取结果为空"].join(), [path]);
  static AssetMessage extracting() =>
      AssetMessage._("assets.extracting", "正在提取图标", []);
  static AssetMessage missingData(String clientDir) => AssetMessage._(
    "assets.missingData",
    [
      "未在客户端目录中找到 Data/<locale> 归档目录：",
      clientDir,
      "（没有 Data 目录，请确认选择的是客户端根目录（含 Data 目录））",
    ].join(),
    [clientDir],
  );
  static AssetMessage noArchives(String path) => AssetMessage._(
    "assets.noArchives",
    [path, " 中没有找到 MPQ 归档"].join(),
    [path],
  );
  static AssetMessage noLocaleArchives({
    required String clientDir,
    required String folders,
  }) => AssetMessage._(
    "assets.noLocaleArchives",
    [
      "未在客户端目录中找到 Data/<locale> 归档目录：",
      clientDir,
      "（Data 下没有含 MPQ 归档的子目录，现有子目录：",
      folders,
      "）",
    ].join(),
    [clientDir, folders],
  );
  static AssetMessage omitted() =>
      AssetMessage._("assets.omitted", "其余错误已省略", []);
  static AssetMessage packing() =>
      AssetMessage._("assets.packing", "正在打包 MPQ 补丁", []);
  static AssetMessage scanning(String locale) => AssetMessage._(
    "assets.scanning",
    ["正在扫描 ", locale, " 客户端归档"].join(),
    [locale],
  );
  static AssetMessage unreadableData({
    required String clientDir,
    required String error,
  }) => AssetMessage._(
    "assets.unreadableData",
    [
      "未在客户端目录中找到 Data/<locale> 归档目录：",
      clientDir,
      "（读取 Data 目录失败：",
      error,
      "）",
    ].join(),
    [clientDir, error],
  );
  static AssetMessage workerFailed(String error) => AssetMessage._(
    "assets.workerFailed",
    ["提取进程异常: ", error].join(),
    [error],
  );
}
