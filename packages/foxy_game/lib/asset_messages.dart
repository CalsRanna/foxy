part 'asset_message.g.dart';

/// Locale-independent worker output. Standalone callers can read the default.
final class AssetMessage {
  final String path;
  final String fallback;
  final List<String> arguments;

  AssetMessage._(this.path, this.fallback, List<String> arguments)
    : arguments = List.unmodifiable(arguments);
}
