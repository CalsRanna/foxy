import 'package:foxy/entity/broadcast_text_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'broadcast_text_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('id', column: 'bt.ID')
@FoxyFilter.text('text', column: 'bt.MaleText')
class BroadcastTextRepository
    with RepositoryMixin, _BroadcastTextRepositoryMixin {
  static const _localeTable = 'broadcast_text_locale';

  @override
  Future<int> copyBroadcastText(int key) async {
    final source = await getBroadcastText(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await nextMaxPlusOne(_table, 'ID'));
    await storeBroadcastText(copied);
    return copied.id;
  }

  @override
  Future<int> countBroadcastTexts({BroadcastTextFilter? filter}) async {
    final needsLocaleJoin =
        localeEnabled && filter != null && filter.text.isNotEmpty;
    var builder = laconic.table('$_table as bt');
    if (needsLocaleJoin) {
      builder = builder.leftJoin(
        '$_localeTable as btl',
        (join) => join.on('bt.ID', 'btl.ID').where('btl.locale', 'zhCN'),
      );
    }
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  @override
  Future<BroadcastTextEntity> createBroadcastText() async {
    return BroadcastTextEntity(id: await nextMaxPlusOne(_table, 'ID'));
  }

  @override
  Future<List<BriefBroadcastTextEntity>> getBriefBroadcastTexts({
    int page = 1,
    BroadcastTextFilter? filter,
  }) async {
    final offset = (page - 1) * kPageSize;
    var builder = laconic.table('$_table as bt');
    final fields = <String>[
      'bt.ID',
      'bt.LanguageID',
      'bt.MaleText',
      'bt.FemaleText',
      if (localeEnabled) ...[
        'btl.MaleText as localeMaleText',
        'btl.FemaleText as localeFemaleText',
      ],
    ];
    builder = builder.select(fields);
    if (localeEnabled) {
      builder = builder.leftJoin(
        '$_localeTable as btl',
        (join) => join.on('bt.ID', 'btl.ID').where('btl.locale', 'zhCN'),
      );
    }
    builder = _applyFilter(builder, filter);
    final results = await builder
        .orderBy('bt.ID')
        .limit(kPageSize)
        .offset(offset)
        .get();
    return results
        .map((row) => BriefBroadcastTextEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<List<BroadcastTextEntity>> getBroadcastTexts() async {
    final results = await laconic.table(_table).get();
    return results
        .map((row) => BroadcastTextEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, BroadcastTextFilter? filter) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('bt.ID', int.tryParse(filter.id) ?? 0);
    }
    if (filter.text.isNotEmpty) {
      final textColumns = localeEnabled
          ? ['bt.MaleText', 'bt.FemaleText', 'btl.MaleText', 'btl.FemaleText']
          : ['bt.MaleText', 'bt.FemaleText'];
      builder = builder.whereAny(
        textColumns,
        '%${ParseUtil.escapeLike(filter.text)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
