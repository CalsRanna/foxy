import 'package:foxy/entity/emote_text_data_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/model/dbc/dbc_locale.dart';
import 'package:foxy/repository/dbc_locale_repository_mixin.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:laconic/laconic.dart';

part 'emote_text_data_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('id')
@FoxyFilter.text('text', column: 'Text_lang_zhCN')
class EmoteTextDataRepository
    with
        RepositoryMixin,
        DbcLocaleRepositoryMixin,
        _EmoteTextDataRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  Future<int> copyEmoteTextData(int key) async {
    final source = await getEmoteTextData(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = EmoteTextDataEntity.fromJson({
      ...source.toJson(),
      'ID': await nextMaxPlusOne(_table, 'ID'),
    });
    return storeEmoteTextData(copied);
  }

  Future<int> countEmoteTextDatas({EmoteTextDataFilter? filter}) {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<EmoteTextDataEntity> createEmoteTextData() async {
    return EmoteTextDataEntity(id: await nextMaxPlusOne(_table, 'ID'));
  }

  Future<List<BriefEmoteTextDataEntity>> getBriefEmoteTextDatas({
    int page = 1,
    EmoteTextDataFilter? filter,
  }) async {
    var builder = laconic.table(_table).select(['ID', 'Text_lang_zhCN']);
    builder = _applyFilter(builder, filter);
    final rows = await builder
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefEmoteTextDataEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<EmoteTextDataEntity>> getEmoteTextDatas() async {
    final rows = await laconic.table(_table).get();
    return rows
        .map((row) => EmoteTextDataEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<Map<int, EmoteTextDataEntity>> getEmoteTextDatasByIds(
    Iterable<int> ids,
  ) async {
    final nonZeroIds = ids.where((id) => id > 0).toSet().toList();
    if (nonZeroIds.isEmpty) return const {};
    final rows = await laconic.table(_table).whereIn('ID', nonZeroIds).get();
    final map = <int, EmoteTextDataEntity>{};
    for (final row in rows) {
      final entity = EmoteTextDataEntity.fromJson(row.toMap());
      map[entity.id] = entity;
    }
    return map;
  }

  QueryBuilder _applyFilter(QueryBuilder builder, EmoteTextDataFilter? filter) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('ID', int.tryParse(filter.id) ?? 0);
    }
    if (filter.text.isNotEmpty) {
      builder = builder.where(
        'Text_lang_zhCN',
        '%${ParseUtil.escapeLike(filter.text)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
