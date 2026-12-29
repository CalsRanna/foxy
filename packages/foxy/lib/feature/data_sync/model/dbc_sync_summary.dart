import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy_game/asset.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Keep summaries translatable while the result dialog is open or queued.
abstract final class DbcSyncSummary {
  static const _msg = FoxyTexts.msg;
  static final _terms = _msg.sync.dbcSyncSummary;

  static FoxyMessage dbcSyncFailureSummary(
    DbcSyncResult result,
    String operation,
  ) {
    return _terms.dbcSyncFailureSummary(
      operation: FoxyTexts.metadataMessage(operation),
      completed: '${result.completed}',
      skipped: '${result.skipped}',
      result: _errorDetails(result),
    );
  }

  static FoxyMessage iconExtractionFailureSummary(
    GameIconExtractResult result,
  ) {
    return _terms.iconExtractionFailureSummary(
      extracted: '${result.extracted}',
      skipped: '${result.skipped}',
      top: _lines(result.issues.take(5).map(FoxyTexts.assetMessage)),
      suffix: _suffix(result.issues.length),
    );
  }

  /// Only combined exports leave successful DBC copies on disk.
  static FoxyMessage mpqExportFailureSummary(
    DbcSyncResult result, {
    required bool combined,
  }) {
    return _lines([
      FoxyTexts.metadataMessage(
        FoxyDefaults.metadataDbcSyncSummaryNoMpqPatchesWereGeneratedThis,
      ),
      if (combined && result.completed > 0)
        _terms.mpqExportFailureSummary('${result.completed}'),
      if (result.skipped > 0) _terms.skipAnEmptyTable('${result.skipped}'),
      _errorDetails(result),
    ]);
  }

  static FoxyMessage _errorDetails(DbcSyncResult result) => _terms.label(
    top: _lines(
      result.errors.take(5).map((error) {
        final source = error.fileName ?? error.tableName;
        final failure = error.failure ?? _msg.errors.detail(error.message);
        return source == null
            ? failure
            : _terms.sourceError(source: source, failure: failure);
      }),
    ),
    value: _suffix(result.errors.length),
  );

  static FoxyMessage _lines(Iterable<FoxyMessage> lines) => lines.isEmpty
      ? _msg.errors.detail('')
      : lines.reduce(
          (first, second) => _terms.join(first: first, second: second),
        );

  static FoxyMessage _suffix(int count) =>
      count > 5 ? _terms.errorCount('$count') : _msg.errors.detail('');
}
