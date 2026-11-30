import 'package:laconic/laconic.dart';

/// MySQL driver error classification utilities.
///
/// laconic fills [LaconicException.driver] and [LaconicException.code] with
/// structured values at the driver boundary, so classification is a plain
/// field comparison — no message parsing.
///
/// Kept as a dedicated symbol because the repository code generator emits
/// [isDuplicateEntry] across all generated repositories.
abstract final class MysqlErrorUtil {
  /// MySQL server error code for a duplicate entry (ER_DUP_ENTRY).
  static const duplicateEntryCode = '1062';

  /// MySQL server error code for a deadlock (ER_LOCK_DEADLOCK).
  static const deadlockCode = '1213';

  /// MySQL server error code for a lock wait timeout (ER_LOCK_WAIT_TIMEOUT).
  static const lockWaitTimeoutCode = '1205';

  /// Whether [error] is a duplicate-entry error reported by the MySQL
  /// driver. Errors from other drivers or without structured fields never
  /// match, even if their message mentions `1062`.
  static bool isDuplicateEntry(Object error) =>
      error is LaconicException &&
      error.driver == 'mysql' &&
      error.code == duplicateEntryCode;

  /// Whether [error] is a MySQL lock contention error (deadlock or lock wait
  /// timeout) that must propagate instead of being swallowed.
  static bool isRetryableLockError(Object error) =>
      error is LaconicException &&
      error.driver == 'mysql' &&
      (error.code == deadlockCode || error.code == lockWaitTimeoutCode);
}
