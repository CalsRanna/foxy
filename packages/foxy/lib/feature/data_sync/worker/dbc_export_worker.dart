import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/asset.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

/// Isolate entry point for DBC export: connects to MySQL, reads each table
/// and writes `.dbc` files into [DbcExportWorkerArgs.outputDirectory].
///
/// Message protocol matches the import worker:
/// `('control', SendPort)` / `('status', stage, msg, fileName?)` /
/// `('count', fileName, completed, total, processed, totalRows?)` /
/// `('result', completed, skipped, errors, cancelled)`.
Future<void> runDbcExportWorker(DbcExportWorkerArgs args) async {
  final (
    :sendPort,
    :tableNames,
    :outputDirectory,
    :host,
    :port,
    :database,
    :username,
    :password,
    :useSsl,
  ) = args;
  final cancelPort = ReceivePort();
  var cancelled = false;
  final cancelSubscription = cancelPort.listen((message) {
    if (message == 'cancel') cancelled = true;
  });
  sendPort.send(('control', cancelPort.sendPort));

  Laconic? laconic;
  var workerStage = 'preparing';

  try {
    workerStage = 'scanning';
    DbcExportWorker._sendStatus(
      sendPort,
      workerStage,
      FoxyConstMessages.metadataDbcExportWorkerPreparingForExport,
    );

    final definitions = <DbcDefinition>[
      for (final table in tableNames)
        DbcDefinitions.byTable[table] ??
            (throw ValidationException('unknown DBC table: $table')),
    ];
    if (definitions.isEmpty) {
      DbcExportWorker._sendResult(sendPort, 0, 0, const [], false);
      return;
    }

    laconic = Database.open(
      MysqlConfig(
        host: host,
        port: port,
        database: database,
        username: username,
        password: password,
        useSsl: useSsl,
        allowPublicKeyRetrieval: !useSsl,
      ),
    );

    final reader = DbcExportWorker(laconic);
    final summary = await DbcExportWorker.writeFiles(
      definitions: definitions,
      loadRows: reader.loadRows,
      outputDirectory: outputDirectory,
      isCancelled: () => cancelled,
      onProgress: (fileName, completedFiles, totalFiles, processed, total) {
        DbcExportWorker._sendCount(
          sendPort,
          fileName,
          completedFiles,
          totalFiles,
          processed,
          total,
        );
      },
    );

    if (reader.missingRowOrder.isNotEmpty) {
      sendPort.send(('warning', reader.missingRowOrder));
    }

    DbcExportWorker._sendResult(
      sendPort,
      summary.completed,
      summary.skipped,
      summary.errors,
      cancelled,
    );
  } catch (error) {
    DbcExportWorker._sendResult(sendPort, 0, 0, [
      DbcExportWorker._workerError(
        stage: workerStage,
        message: FoxyTexts.msg.sync.dbcExportWorker.error('$error'),
      ),
    ], false);
  } finally {
    await laconic?.close();
    await cancelSubscription.cancel();
    cancelPort.close();
  }
}

/// Loads the rows of one DBC table (table name → rows). Kept injectable so
/// the export core can be unit-tested without a database.
typedef DbcExportRowLoader = Future<List<Map<String, dynamic>>> Function(
  String tableName,
);

typedef DbcExportWorkerArgs = ({
  SendPort sendPort,
  List<String> tableNames,
  String outputDirectory,
  String host,
  int port,
  String database,
  String username,
  String password,
  bool useSsl,
});

/// Isolate entry signature, injectable for tests (a fake entry replaces the
/// real worker without touching MySQL).
typedef DbcExportWorkerEntry = Future<void> Function(DbcExportWorkerArgs args);

/// Aggregated result of [DbcExportWorker.writeFiles]; `errors` uses the worker wire
/// format (map list) so it can travel back through the SendPort as-is.
final class DbcExportSummary {
  final int completed;
  final int skipped;
  final List<Map<String, Object?>> errors;

  const DbcExportSummary({
    required this.completed,
    required this.skipped,
    required this.errors,
  });
}

/// One reader per export, shared by both DBC and MPQ pipelines.
final class DbcExportWorker {
  final Laconic _laconic;
  final missingRowOrder = <String>[];

  DbcExportWorker(this._laconic);

  /// Inspect the hidden column before removing it. Legacy tables also
  /// need a warning when empty, since they lack the column altogether.
  Future<List<Map<String, dynamic>>> loadRows(String tableName) async {
    final hasRowOrder = await tableHasRowOrderColumn(_laconic, tableName);
    final rows = await _laconic.select(
      selectSql(tableName, hasRowOrder: hasRowOrder),
    );
    var missing = !hasRowOrder;
    final result = <Map<String, dynamic>>[];
    for (final row in rows) {
      final fields = Map<String, dynamic>.from(row.toMap());
      if (fields.remove(DbcRowOrder.column) == null) missing = true;
      result.add(fields);
    }
    if (missing) {
      missingRowOrder.add(DbcDefinitions.byTable[tableName]!.fileName);
    }
    return result;
  }

  /// SELECT used to load one DBC table for export, in the original DBC file
  /// order when [hasRowOrder]: imported rows by their stored file position,
  /// app-created rows (NULL) appended last in ID order. Order-sensitive DBCs
  /// such as Talent.dbc rely on this — the 3.3.5 client derives the
  /// talent-tree layout from the file row order. Legacy tables fall back to
  /// the historical unordered scan (InnoDB primary-key order).
  static String selectSql(String tableName, {required bool hasRowOrder}) {
    final orderBy = hasRowOrder
        ? ' order by (${DbcRowOrder.column} is null) asc, '
              '${DbcRowOrder.column} asc, `ID` asc'
        : '';
    return 'select * from foxy.$tableName$orderBy';
  }

  /// Whether [tableName] carries the hidden row-order column (see
  /// [DbcRowOrder.column]); tables imported before the column existed do not
  /// have it.
  static Future<bool> tableHasRowOrderColumn(
    Laconic laconic,
    String tableName,
  ) async {
    final rows = await laconic
        .table('information_schema.columns')
        .select(['column_name'])
        .where('table_schema', Database.foxySchema)
        .where('table_name', tableName)
        .where('column_name', DbcRowOrder.column)
        .get();
    return rows.isNotEmpty;
  }

  /// Writes DBC files for [definitions] into [outputDirectory].
  ///
  /// Shared by the plain DBC-export worker and the MPQ-patch worker (which
  /// writes into a staging directory first). Per-table isolation mirrors the
  /// import worker: one failing table records an error and the others
  /// continue. Empty tables are skipped without producing a file.
  static Future<DbcExportSummary> writeFiles({
    required List<DbcDefinition> definitions,
    required DbcExportRowLoader loadRows,
    required String outputDirectory,
    required bool Function() isCancelled,
    void Function(
      String fileName,
      int completedFiles,
      int totalFiles,
      int processedRows,
      int? totalRows,
    )?
    onProgress,
  }) async {
    final directory = Directory(outputDirectory);
    if (!await directory.exists()) {
      throw FileSystemException(
        'output directory does not exist',
        outputDirectory,
      );
    }

    var completed = 0;
    var skipped = 0;
    final errors = <Map<String, Object?>>[];

    for (var index = 0; index < definitions.length; index++) {
      if (isCancelled()) break;
      final definition = definitions[index];
      var processedRows = 0;

      try {
        final rows = await loadRows(definition.tableName);
        if (isCancelled()) break;
        processedRows = rows.length;
        if (rows.isEmpty) {
          skipped++;
        } else {
          await DbcFileWriter().write(
            schema: definition.schema,
            rows: rows,
            outputDirectory: outputDirectory,
          );
          completed++;
        }
      } catch (error) {
        errors.add(
          _workerError(
            tableName: definition.tableName,
            fileName: definition.fileName,
            stage: 'writing',
            message: error.toString(),
          ),
        );
      }

      onProgress?.call(
        definition.fileName,
        index + 1,
        definitions.length,
        processedRows,
        processedRows,
      );
    }
    return DbcExportSummary(
      completed: completed,
      skipped: skipped,
      errors: errors,
    );
  }

  static void _sendCount(
    SendPort sendPort,
    String fileName,
    int completedFiles,
    int totalFiles,
    int processedRows,
    int? totalRows,
  ) {
    sendPort.send((
      'count',
      fileName,
      completedFiles,
      totalFiles,
      processedRows,
      totalRows,
    ));
  }

  static void _sendResult(
    SendPort sendPort,
    int completed,
    int skipped,
    List<Map<String, Object?>> errors,
    bool cancelled,
  ) {
    sendPort.send(('result', completed, skipped, errors, cancelled));
  }

  static void _sendStatus(
    SendPort sendPort,
    String stage,
    Object message, [
    String? fileName,
  ]) {
    sendPort.send(('status', stage, message, fileName));
  }

  static Map<String, Object?> _workerError({
    String? tableName,
    String? fileName,
    required String stage,
    required Object message,
  }) {
    return {
      'tableName': tableName,
      'fileName': fileName,
      'stage': stage,
      'message': message,
    };
  }
}
