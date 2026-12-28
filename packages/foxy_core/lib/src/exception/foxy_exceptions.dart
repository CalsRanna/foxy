/// Foxy business-exception system.
///
/// Historical lesson: the project once carried every business error via
/// `StateError('Chinese message')`, with 151 distinct Chinese messages
/// scattered across 327 files and callers relying on string matching to
/// infer semantics. This file converges exceptions into sealed semantic
/// types plus English diagnostics; Chinese copy is mapped by type through
/// [FoxyExceptions.message] — Chinese is forbidden inside exceptions.
library;

import 'dart:io';

import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/asset.dart';
import 'package:laconic/laconic.dart';

final class ActivityConflictException extends FoxyException {
  const ActivityConflictException(super.message);
}

final class ActivityDatabaseException extends FoxyException {
  const ActivityDatabaseException(super.message);
}

/// The same operation is already in progress (mutually exclusive
/// operations such as commit/save/import/export).
final class BusyException extends FoxyException {
  const BusyException(super.message);
}

/// This table does not support automatic copy (one-to-one relations, no
/// auto-increment primary key, etc.).
final class CopyNotSupportedException extends FoxyException {
  const CopyNotSupportedException(super.message);
}

/// The database is not connected yet.
final class DatabaseNotConnectedException extends FoxyException {
  const DatabaseNotConnectedException(super.message);
}

final class DungeonAccessConflictException extends FoxyException {
  final int templateId;

  const DungeonAccessConflictException(this.templateId)
    : super('map and difficulty already have a dungeon access template');
}

/// Duplicate primary key: a MySQL duplicate entry, or a hand-written
/// uniqueness check.
final class DuplicateKeyException extends FoxyException {
  const DuplicateKeyException(super.message);
}

final class FormationMemberConflictException extends FoxyException {
  final int leaderGuid;

  const FormationMemberConflictException(this.leaderGuid)
    : super('creature is already in a formation');
}

/// Base class of Foxy business exceptions.
///
/// [message] is an English diagnostic for log tracing only; user-facing
/// Chinese copy always goes through [FoxyExceptions.message]. implements (not
/// extends) Exception so the `Exception: ` prefix never pollutes the UI.
sealed class FoxyException implements Exception {
  final String message;

  const FoxyException(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

/// Exception → user-facing Chinese copy. The single entry point for UI
/// error display.
///
/// Adding a [FoxyException] subclass requires a matching mapping entry;
/// unknown/driver exceptions display `$error` verbatim (matching legacy
/// behavior). Diagnostic info destined only for logs should use
/// `error.toString()` (English) directly, not this function.
abstract final class FoxyExceptions {
  static String message(Object error) => switch (error) {
    ActivityConflictException() => '记录已被修改，本次撤销未写入任何更改，请刷新后核对',
    ActivityDatabaseException() => '无法确认该动态属于当前世界数据库，操作已停止',
    RecordNotFoundException() => '记录不存在，可能已被其他操作修改或删除',
    DuplicateKeyException() => '相同主键的记录已存在',
    DungeonAccessConflictException(:final templateId) =>
      '该地图在此难度下已有准入模板 #$templateId',
    FormationMemberConflictException(:final leaderGuid) =>
      '该生物实例已在队长 #$leaderGuid 的编队中，请先移出原编队',
    InvalidPrimaryKeyException() => '主键无效，请检查后重试',
    BusyException() => '操作正在执行，请稍候',
    LinkNotLoadedException() => '关联记录尚未加载',
    IdExhaustedException() => '记录 ID 已用尽，无法继续新增',
    ValidationException() => '输入不合法，请检查后重试',
    CopyNotSupportedException() => '该操作不支持自动复制，请新增记录',
    DatabaseNotConnectedException() => '数据库未连接，请先连接数据库',
    UpdateException(:final code) => switch (code) {
      UpdateErrorKind.network => '无法连接更新服务器，请检查网络后重试',
      UpdateErrorKind.invalidManifest => '更新信息无效，请稍后重试',
      UpdateErrorKind.verification => '更新文件校验失败，请重试',
      UpdateErrorKind.fileSystem => '更新文件写入失败，请检查磁盘空间后重试',
      UpdateErrorKind.canceled => '更新已取消',
    },
    AgentHttpException(:final statusCode) => switch (statusCode) {
      401 || 403 => 'AI 模型鉴权失败，请检查 API Key 和权限配置',
      404 => 'AI 模型接口或模型名称不存在，请检查服务商配置',
      429 => 'AI 模型请求过于频繁或额度不足，请稍后重试',
      >= 500 => 'AI 模型服务暂时不可用（HTTP $statusCode），请稍后重试',
      _ => 'AI 模型请求失败（HTTP $statusCode），请检查配置后重试',
    },
    AgentException() => 'AI 助手调用失败，请检查网络和模型配置后重试',
    DbcFileException() => 'DBC 文件格式或内容无效，请检查文件后重试',
    LaconicException(:final driver, :final code) when driver == 'mysql' =>
      switch (code) {
        '1062' => '相同主键的记录已存在',
        '1205' => '数据库等待锁超时，请稍后重试',
        '1213' => '数据库发生并发锁冲突，请重试',
        '1264' => '输入数值超出数据库字段允许范围，请检查后重试',
        '1366' => '字段包含数据库不支持的字符编码，请检查后重试',
        '1406' => '输入文本超过数据库字段最大长度，请缩短后重试',
        '1451' => '该记录正被其他数据引用，无法删除或修改',
        '1452' => '引用的关联记录不存在，请检查外键字段后重试',
        '1044' || '1045' || '1142' => '数据库账号权限不足，请检查连接配置',
        '1054' => '数据库表缺少所需字段，请确认服务端为受支持的 AzerothCore 版本',
        '1146' => '数据库缺少所需数据表，请确认所选数据库正确或先导入对应 DBC',
        '2002' || '2003' || '2006' || '2013' => '数据库连接已断开或不可达，请检查数据库状态',
        _ => '$error',
      },
    // Internal encode/decode or argument errors and invariant violations:
    // semantically correct Dart core types.
    ArgumentError() => '输入或参数不合法，请检查后重试',
    StateError() => '内部状态异常，请重试',
    FormatException() => '输入格式不正确，请检查后重试',
    FileSystemException() => '文件系统错误，请检查路径后重试',
    _ => '$error',
  };
}

/// DBC/auto-increment IDs exhausted or beyond the referenceable range.
final class IdExhaustedException extends FoxyException {
  const IdExhaustedException(super.message);
}

/// Primary key was not explicitly assigned on create.
final class InvalidPrimaryKeyException extends FoxyException {
  const InvalidPrimaryKeyException(super.message);
}

/// Linked record not loaded yet (a linked editor was invoked before its
/// link key was ready).
final class LinkNotLoadedException extends FoxyException {
  const LinkNotLoadedException(super.message);
}

/// Record not found: query missed, or modified/deleted concurrently by
/// another operation.
final class RecordNotFoundException extends FoxyException {
  const RecordNotFoundException(super.message);
}

/// Update failure categories.
enum UpdateErrorKind {
  /// Network request failed (timeout, connection failure, non-200
  /// response).
  network,

  /// Manifest content invalid (missing fields, malformed format,
  /// unparseable version).
  invalidManifest,

  /// Downloaded file failed verification (SHA-256 or size mismatch).
  verification,

  /// Extraction or disk write failed.
  fileSystem,

  /// Update cancelled by the user.
  canceled,
}

/// Update flow failed: any failure in the check, download, verify or
/// extract stage.
final class UpdateException extends FoxyException {
  /// Failure category, used for copy mapping and diagnostics.
  final UpdateErrorKind code;

  const UpdateException(this.code, super.message);
}

/// Rejected by input or business-rule validation.
final class ValidationException extends FoxyException {
  const ValidationException(super.message);
}
