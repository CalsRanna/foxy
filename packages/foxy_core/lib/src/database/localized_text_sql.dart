/// SQL expressions for localized display text.
abstract final class LocalizedTextSql {
  /// Picks [localized] when it contains any non-whitespace character,
  /// otherwise falls back to [fallback].
  static String preferredOrFallback(String localized, String fallback) =>
      "IF($localized REGEXP '[^[:space:]]', $localized, $fallback)";
}
