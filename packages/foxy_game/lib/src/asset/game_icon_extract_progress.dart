import 'package:foxy_game/asset_messages.dart';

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
  final List<AssetMessage> issues;
  final bool cancelled;
  const GameIconExtractResult({
    required this.extracted,
    required this.skipped,
    required this.failed,
    required List<AssetMessage> errors,
    required this.cancelled,
  }) : issues = errors;

  List<String> get errors => [for (final issue in issues) issue.fallback];

  bool get success => !cancelled && failed == 0;
}

/// Phase status (scanning / preparing).
final class GameIconExtractStatus extends GameIconExtractProgress {
  final AssetMessage status;
  const GameIconExtractStatus(this.status);

  String get message => status.fallback;
}
