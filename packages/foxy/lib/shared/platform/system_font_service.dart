import 'package:flutter/services.dart';
import 'package:foxy/shared/platform/system_font.dart';

/// Queries installed desktop font families from the host platform via a
/// lightweight [MethodChannel] and caches the normalized list in memory.
class SystemFontService {
  static const channelName = 'foxy/system_fonts';
  static const listMethod = 'listFontFamilies';

  final MethodChannel _channel;
  Future<List<SystemFont>>? _cached;

  SystemFontService({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(channelName);

  /// Returns installed system fonts sorted by display name, deduplicated by
  /// family name.
  Future<List<SystemFont>> listFonts({bool forceRefresh = false}) {
    if (forceRefresh) {
      _cached = null;
    }
    return _cached ??= _fetchFonts().onError<Object>((error, stack) {
      _cached = null;
      Error.throwWithStackTrace(error, stack);
    });
  }

  Future<List<SystemFont>> _fetchFonts() async {
    final List<Object?>? raw;
    try {
      raw = await _channel.invokeListMethod<Object?>(listMethod);
    } on MissingPluginException {
      return const [];
    }
    if (raw == null) return const [];

    final byFamily = <String, SystemFont>{};
    for (final item in raw) {
      final font = _parseItem(item);
      if (font == null) continue;
      byFamily.putIfAbsent(font.family, () => font);
    }

    final sorted = byFamily.values.toList()
      ..sort((a, b) {
        final byDisplay = a.displayName.toLowerCase().compareTo(
          b.displayName.toLowerCase(),
        );
        if (byDisplay != 0) return byDisplay;
        return a.family.toLowerCase().compareTo(b.family.toLowerCase());
      });
    return List.unmodifiable(sorted);
  }

  SystemFont? _parseItem(Object? item) {
    if (item is String) {
      final family = item.trim();
      if (family.isEmpty) return null;
      return SystemFont(family: family);
    }
    if (item is Map) {
      final rawFamily = item['family'];
      if (rawFamily is! String) return null;
      final family = rawFamily.trim();
      if (family.isEmpty) return null;
      final rawDisplay = item['displayName'];
      final displayName = rawDisplay is String ? rawDisplay.trim() : null;
      return SystemFont(family: family, displayName: displayName);
    }
    return null;
  }
}
