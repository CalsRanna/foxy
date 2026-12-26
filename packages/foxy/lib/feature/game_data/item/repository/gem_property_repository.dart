import 'package:foxy/feature/game_data/item/entity/gem_property_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'gem_property_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
@FoxyFilter.text('enchantName', column: 'sie.Name_lang_zhCN')
class GemPropertyRepository with RepositoryMixin, _GemPropertyRepositoryMixin {
  @override
  Future<int> copyGemProperty(int key) async {
    final source = await getGemProperty(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await _getNextId());
    return storeGemProperty(copied);
  }

  @override
  Future<int> countGemProperties({GemPropertyFilter? filter}) async {
    var builder = laconic.table('$_table as gp');
    if (filter != null && filter.enchantName.isNotEmpty) {
      builder = _joinEnchant(builder);
    }
    return _applyFilter(builder, filter).count();
  }

  @override
  Future<GemPropertyEntity> createGemProperty() async {
    return GemPropertyEntity(id: await _getNextId());
  }

  @override
  Future<List<BriefGemPropertyEntity>> getBriefGemProperties({
    int page = 1,
    GemPropertyFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table('$_table as gp');
    const fields = [
      'gp.ID',
      'gp.Enchant_ID',
      'gp.Maxcount_inv',
      'gp.Maxcount_item',
      'gp.Type',
      'sie.Name_lang_enUS as enchantName',
      'sie.Name_lang_zhCN as localeEnchantName',
    ];
    builder = _joinEnchant(builder.select(fields));
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('gp.ID');
    builder = builder.limit(kPageSize).offset(offset);
    var results = await builder.get();
    return results
        .map((e) => BriefGemPropertyEntity.fromJson(e.toMap()))
        .toList();
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, GemPropertyFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('gp.ID', filter.id);
    }
    if (filter.enchantName.isNotEmpty) {
      builder = builder.whereAny(
        ['sie.Name_lang_zhCN', 'sie.Name_lang_enUS'],
        '%${ParseUtil.escapeLike(filter.enchantName)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<int> _getNextId() async {
    final id = await nextMaxPlusOne(_table, 'ID');
    if (id > 0x7fffffff) {
      throw IdExhaustedException('GemProperties ID exceeds DBC int32 range');
    }
    return id;
  }

  QueryBuilder _joinEnchant(QueryBuilder builder) => builder.leftJoin(
    'foxy.dbc_spell_item_enchantment as sie',
    (join) => join.on('gp.Enchant_ID', 'sie.ID'),
  );
}
