/// Foxy business-exception system.
///
/// Historical lesson: the project once carried every business error via
/// `StateError('Chinese message')`, with 151 distinct Chinese messages
/// scattered across 327 files and callers relying on string matching to
/// infer semantics. This file converges exceptions into sealed semantic
/// types plus English diagnostics; localized copy is mapped by type through
/// [FoxyExceptions.describe].
library;

import 'dart:async';
import 'dart:io';

import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/src/l10n/foxy_texts.dart';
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

/// Exception to localized message. The single entry point for UI
/// error display.
///
/// Adding a [FoxyException] subclass requires a matching mapping entry;
/// unknown/driver exceptions display `$error` verbatim (matching legacy
/// behavior). Diagnostic info destined only for logs should use
/// `error.toString()` (English) directly, not this function.
abstract final class FoxyExceptions {
  static final _errors = FoxyTexts.msg.errors;

  static FoxyMessage describe(Object error) => switch (error) {
    // List refreshes await (rows, count). Report the first failed query
    // in that order, even if the count completed first.
    ParallelWaitError(
      errors: (AsyncError(error: final cause), _) ||
          (_, AsyncError(error: final cause)),
    ) =>
      describe(cause),
    ActivityConflictException() => _errors.activityConflict,
    ActivityDatabaseException() => _errors.activityDatabase,
    RecordNotFoundException() => _errors.recordNotFound,
    DuplicateKeyException() => _errors.duplicateKey,
    DungeonAccessConflictException(:final templateId) =>
      _errors.dungeonConflict(templateId),
    FormationMemberConflictException(:final leaderGuid) =>
      _errors.formationConflict(leaderGuid),
    InvalidPrimaryKeyException() => _errors.invalidKey,
    BusyException() => _errors.busy,
    LinkNotLoadedException() => _errors.linkMissing,
    IdExhaustedException() => _errors.noIds,
    ValidationException() => _errors.validation,
    CopyNotSupportedException() => _errors.copyUnsupported,
    DatabaseNotConnectedException() => _errors.disconnected,
    UpdateException(:final code) => switch (code) {
      UpdateErrorKind.network => _errors.updateNetwork,
      UpdateErrorKind.invalidManifest => _errors.updateManifest,
      UpdateErrorKind.verification => _errors.updateVerification,
      UpdateErrorKind.fileSystem => _errors.updateFile,
      UpdateErrorKind.canceled => _errors.updateCanceled,
    },
    AgentHttpException(:final statusCode) => switch (statusCode) {
      401 || 403 => _errors.agentAuth,
      404 => _errors.agentEndpoint,
      429 => _errors.agentLimit,
      >= 500 => _errors.agentUnavailable(statusCode),
      _ => _errors.agentRequest(statusCode),
    },
    AgentException() => _errors.agentFailed,
    DbcFileException() => _errors.dbcInvalid,
    LaconicException(:final driver, :final code) when driver == 'mysql' =>
      switch (code) {
        '1062' => _errors.duplicateKey,
        '1205' => _errors.lockTimeout,
        '1213' => _errors.lockConflict,
        '1264' => _errors.outOfRange,
        '1366' => _errors.encoding,
        '1406' => _errors.tooLong,
        '1451' => _errors.referenced,
        '1452' => _errors.missingReference,
        '1044' || '1045' || '1142' => _errors.permission,
        '1054' => _errors.columnMissing,
        '1146' => _errors.tableMissing,
        '2002' || '2003' || '2006' || '2013' => _errors.connectionLost,
        _ => _errors.detail('$error'),
      },
    // Internal encode/decode or argument errors and invariant violations:
    // semantically correct Dart core types.
    ArgumentError() => _errors.argument,
    StateError() => _errors.state,
    FormatException() => _errors.format,
    FileSystemException() => _errors.file,
    _ => _errors.detail('$error'),
  };

  /// Compatibility for callers that still consume Chinese strings.
  static String message(Object error) =>
      FoxyTexts.chinese.resolve(describe(error));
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
