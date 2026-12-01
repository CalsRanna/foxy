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
  final List<String> errors;
  final bool cancelled;

  const GameIconExtractResult({
    required this.extracted,
    required this.skipped,
    required this.failed,
    required this.errors,
    required this.cancelled,
  });

  bool get success => !cancelled && failed == 0;
}

/// Phase status (scanning / preparing).
final class GameIconExtractStatus extends GameIconExtractProgress {
  final String message;

  const GameIconExtractStatus(this.message);
}
