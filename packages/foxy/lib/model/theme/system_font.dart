/// An installed desktop font family reported by the host platform.
class SystemFont {
  /// Exact font family name accepted by Flutter's text engine and persisted
  /// in `config.yaml`.
  final String family;

  /// Human-readable localized name for display and search matching.
  final String displayName;

  const SystemFont({required this.family, String? displayName})
    : displayName = (displayName == null || displayName == '')
          ? family
          : displayName;

  @override
  int get hashCode => Object.hash(family, displayName);

  @override
  bool operator ==(Object other) {
    return other is SystemFont &&
        other.family == family &&
        other.displayName == displayName;
  }

  /// Whether [query] matches either [displayName] or [family], case-insensitively.
  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    return displayName.toLowerCase().contains(normalized) ||
        family.toLowerCase().contains(normalized);
  }
}
