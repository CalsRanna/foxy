import 'package:foxy_i18n/message.dart';

/// Per-file count progress.
final class GameIconExtractCount extends GameIconExtractProgress {
  final String fileName;
  final int completed;
  final int total;

  const GameIconExtractCount({
    required this.fileName,
    required this.completed,
    required this.total,
  });
}

/// Extraction progress event.
sealed class GameIconExtractProgress {
  const GameIconExtractProgress();
}

/// Extraction result.
final class GameIconExtractResult extends GameIconExtractProgress {
  final int extracted;
  final int skipped;
  final int failed;
  final List<FoxyMessage> issues;
  final bool cancelled;

  const GameIconExtractResult({
    required this.extracted,
    required this.skipped,
    required this.failed,
    required List<FoxyMessage> errors,
    required this.cancelled,
  }) : issues = errors;

  bool get success => !cancelled && failed == 0;
}

/// Phase status (scanning / preparing).
final class GameIconExtractStatus extends GameIconExtractProgress {
  final FoxyMessage status;

  const GameIconExtractStatus(this.status);
}
