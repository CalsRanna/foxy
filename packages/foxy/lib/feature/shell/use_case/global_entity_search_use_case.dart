import 'package:foxy/feature/agent/tool/search_game_entities_tool.dart';
import 'package:foxy/feature/agent/use_case/agent_read_only_data_source.dart';
import 'package:foxy_agent/foxy_agent.dart';

/// Cross-module entity search for the Quick Jump command palette.
///
/// Reuses [SearchGameEntitiesTool] over the four primary entity types (items,
/// creatures, quests, and spells) while caching the active database's
/// [TableCatalog] for the lifetime of the connection.
final class GlobalEntitySearchUseCase {
  /// Default entity types surfaced in Quick Jump, in display order.
  static const searchableTypes = ['item', 'creature', 'quest', 'spell'];

  /// Maximum rows fetched per entity type for Quick Jump results.
  static const defaultLimitPerType = 20;

  /// Minimum character count for pure-ASCII name searches.
  static const minAsciiQueryLength = 2;

  final Future<TableCatalog> Function() loadCatalog;
  final ParameterizedSqlQuery query;

  Future<TableCatalog>? _catalogFuture;

  GlobalEntitySearchUseCase({required AgentReadOnlyDataSource dataSource})
    : loadCatalog = dataSource.getCatalog,
      query = dataSource.queryParameterized;

  /// Creates a use case backed by custom catalog/query callbacks for tests.
  GlobalEntitySearchUseCase.custom({
    required this.loadCatalog,
    required this.query,
  });

  /// Clears the cached [TableCatalog], e.g. when disconnecting or switching
  /// databases.
  void resetCache() {
    _catalogFuture = null;
  }

  /// Searches items, creatures, quests, and spells matching [rawQuery].
  ///
  /// Returns an empty list immediately when [shouldSearch] is `false`.
  Future<List<GameEntityMatch>> search(
    String rawQuery, {
    int limitPerType = defaultLimitPerType,
  }) async {
    final page = await searchPage(rawQuery, limitPerType: limitPerType);
    return page.matches;
  }

  /// Searches the requested entity [types] and returns a page together with
  /// per-type truncation flags for incremental "load more" paging.
  Future<GameEntitySearchPage> searchPage(
    String rawQuery, {
    List<String> types = searchableTypes,
    int limitPerType = defaultLimitPerType,
    Map<String, int> offsetByType = const {},
  }) async {
    if (!shouldSearch(rawQuery) || types.isEmpty) {
      return const GameEntitySearchPage(matches: []);
    }
    final catalog = await _getCatalog();
    final tool = SearchGameEntitiesTool(catalog: catalog, query: query);
    return tool.searchEntitiesPage(
      rawQuery,
      types: types,
      limitPerType: limitPerType,
      offsetByType: offsetByType,
    );
  }

  Future<TableCatalog> _getCatalog() {
    final existing = _catalogFuture;
    if (existing != null) return existing;
    final future = loadCatalog();
    _catalogFuture = future;
    future.catchError((Object _) {
      if (identical(_catalogFuture, future)) {
        _catalogFuture = null;
      }
      return const TableCatalog([]);
    });
    return future;
  }

  /// Whether [rawQuery] meets the minimum threshold to trigger a database
  /// entity lookup.
  static bool shouldSearch(String rawQuery) {
    final trimmed = rawQuery.trim();
    if (trimmed.isEmpty) return false;
    final parsedId = int.tryParse(trimmed);
    if (parsedId != null) return parsedId > 0;
    final hasNonAscii = trimmed.codeUnits.any((unit) => unit > 0x7f);
    if (hasNonAscii) return true;
    return trimmed.length >= minAsciiQueryLength;
  }
}
