import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

extension WorldMapQuery on QueryBuilder {
  QueryBuilder withMapFilter(String mapColumn, String filter) {
    final query = leftJoin(
      'foxy.dbc_map as m',
      (join) => join.on(mapColumn, 'm.ID'),
    );
    final value = filter.trim();
    if (value.isEmpty) return query;
    final id = int.tryParse(value);
    if (id != null) return query.where(mapColumn, id);
    final pattern = ParseUtil.escapeLike(value);
    return query.whereAny(
      ['m.MapName_lang_zhCN', 'm.MapName_lang_enUS'],
      '%$pattern%',
      comparator: 'like',
    );
  }

  QueryBuilder withMapName() {
    final name = LocalizedTextSql.preferredOrFallback(
      'm.MapName_lang_zhCN',
      'm.MapName_lang_enUS',
    );
    return addSelect(['$name as mapName']);
  }
}
