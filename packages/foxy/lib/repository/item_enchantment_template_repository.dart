import 'package:foxy/entity/brief_item_enchantment_template_entity.dart';
import 'package:foxy/entity/item_enchantment_template_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'item_enchantment_template_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('entry')
@FoxyFilter.text('ench')
class ItemEnchantmentTemplateRepository
    with RepositoryMixin, _ItemEnchantmentTemplateRepositoryMixin {
  static const primaryKeyColumns = {'entry', 'ench'};

  Future<void> copyItemEnchantmentTemplate(
    ItemEnchantmentTemplateKey key,
  ) async {
    throw CopyNotSupportedException(
      'enchant ID is part of a composite primary key; add a new record and select a valid enchant',
    );
  }

  Future<int> countItemEnchantmentGroups({
    required ItemEnchantmentKind kind,
    ItemEnchantmentTemplateFilter? filter,
  }) async {
    final dbcTable = dbcTableFor(kind);
    var builder = laconic.table('$_table as iet');
    builder = builder.select(['iet.entry']);
    builder = builder.leftJoin(
      '$dbcTable as random_ench',
      (join) => join.on('iet.ench', 'random_ench.ID'),
    );
    builder = builder.whereNotNull('random_ench.ID');
    builder = _applyGroupFilter(builder, filter).groupBy('iet.entry');
    return (await builder.get()).length;
  }

  Future<int> countItemEnchantmentTemplates({
    ItemEnchantmentTemplateFilter? filter,
  }) async {
    var builder = _listJoinBuilder();
    builder = _applyListFilter(builder, filter);
    return builder.count();
  }

  Future<int> countItemEnchantmentTemplatesByEntry(
    int entry, {
    required ItemEnchantmentKind kind,
  }) {
    var builder = _briefBuilder(kind).where('iet.entry', entry);
    return builder.count();
  }

  Future<ItemEnchantmentTemplateEntity> createItemEnchantmentTemplate([
    int? entry,
  ]) async {
    return ItemEnchantmentTemplateEntity(
      entry: entry ?? await nextMaxPlusOne(_table, 'entry'),
    );
  }

  Future<List<BriefItemEnchantmentTemplateEntity>>
  getBriefItemEnchantmentGroups({
    required ItemEnchantmentKind kind,
    ItemEnchantmentTemplateFilter? filter,
    int page = 1,
  }) async {
    final dbcTable = dbcTableFor(kind);
    var builder = laconic.table('$_table as iet');
    builder = builder.select([
      'iet.entry',
      'count(*) as ItemCount',
      "'${kind.name}' as kind",
    ]);
    builder = builder.leftJoin(
      '$dbcTable as random_ench',
      (join) => join.on('iet.ench', 'random_ench.ID'),
    );
    builder = builder.whereNotNull('random_ench.ID');
    builder = _applyGroupFilter(builder, filter);
    builder = builder
        .groupBy('iet.entry')
        .orderBy('iet.entry')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize);
    final rows = await builder.get();
    return rows
        .map((row) => BriefItemEnchantmentTemplateEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<BriefItemEnchantmentTemplateEntity>>
  getBriefItemEnchantmentTemplates({
    ItemEnchantmentTemplateFilter? filter,
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = _listJoinBuilder().select([
      'iet.entry',
      'iet.ench',
      'iet.chance',
      'prop.Name_lang_zhCN as propertyName',
      'suf.Name_lang_zhCN as suffixName',
    ]);
    builder = _applyListFilter(builder, filter);
    builder = builder.orderBy('iet.entry').orderBy('iet.ench');
    builder = builder.limit(kPageSize).offset(offset);
    var results = await builder.get();
    return results
        .map((e) => BriefItemEnchantmentTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<BriefItemEnchantmentTemplateEntity>>
  getBriefItemEnchantmentTemplatesByEntry(
    int entry, {
    required ItemEnchantmentKind kind,
    int page = 1,
  }) async {
    var builder = _briefBuilder(kind);
    builder = builder
        .where('iet.entry', entry)
        .orderBy('iet.ench')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize);
    var results = await builder.get();
    return results
        .map((e) => BriefItemEnchantmentTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  QueryBuilder _applyGroupFilter(
    QueryBuilder builder,
    ItemEnchantmentTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.entry.isNotEmpty) {
      builder = builder.where('iet.entry', int.tryParse(filter.entry) ?? 0);
    }
    return builder;
  }

  QueryBuilder _applyListFilter(
    QueryBuilder builder,
    ItemEnchantmentTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.entry.isNotEmpty) {
      builder = builder.where('iet.entry', int.tryParse(filter.entry) ?? 0);
    }
    if (filter.ench.isNotEmpty) {
      final parsedEnch = int.tryParse(filter.ench);
      if (parsedEnch != null) {
        builder = builder.where('iet.ench', parsedEnch);
      } else {
        builder = builder.whereAny(
          ['prop.Name_lang_zhCN', 'suf.Name_lang_zhCN'],
          '%${ParseUtil.escapeLike(filter.ench)}%',
          comparator: 'like',
        );
      }
    }
    return builder;
  }

  QueryBuilder _briefBuilder(ItemEnchantmentKind kind) {
    var builder = laconic.table('$_table as iet');
    final dbcTable = dbcTableFor(kind);
    builder = builder.select([
      'iet.entry',
      'iet.ench',
      'iet.chance',
      'random_ench.Name_lang_zhCN as name',
      'dsie_1.Name_lang_zhCN as Enchantment_1',
      'dsie_2.Name_lang_zhCN as Enchantment_2',
      'dsie_3.Name_lang_zhCN as Enchantment_3',
      'dsie_4.Name_lang_zhCN as Enchantment_4',
      'dsie_5.Name_lang_zhCN as Enchantment_5',
    ]);
    builder = builder.leftJoin(
      '$dbcTable as random_ench',
      (join) => join.on('iet.ench', 'random_ench.ID'),
    );
    builder = builder.leftJoin(
      'foxy.dbc_spell_item_enchantment as dsie_1',
      (join) => join.on('random_ench.Enchantment0', 'dsie_1.ID'),
    );
    builder = builder.leftJoin(
      'foxy.dbc_spell_item_enchantment as dsie_2',
      (join) => join.on('random_ench.Enchantment1', 'dsie_2.ID'),
    );
    builder = builder.leftJoin(
      'foxy.dbc_spell_item_enchantment as dsie_3',
      (join) => join.on('random_ench.Enchantment2', 'dsie_3.ID'),
    );
    builder = builder.leftJoin(
      'foxy.dbc_spell_item_enchantment as dsie_4',
      (join) => join.on('random_ench.Enchantment3', 'dsie_4.ID'),
    );
    builder = builder.leftJoin(
      'foxy.dbc_spell_item_enchantment as dsie_5',
      (join) => join.on('random_ench.Enchantment4', 'dsie_5.ID'),
    );
    builder = builder.whereNotNull('random_ench.ID');
    return builder;
  }

  QueryBuilder _listJoinBuilder() {
    return laconic
        .table('$_table as iet')
        .leftJoin(
          'foxy.dbc_item_random_properties as prop',
          (join) => join.on('iet.ench', 'prop.ID'),
        )
        .leftJoin(
          'foxy.dbc_item_random_suffix as suf',
          (join) => join.on('iet.ench', 'suf.ID'),
        );
  }

  static String dbcTableFor(ItemEnchantmentKind kind) =>
      kind == ItemEnchantmentKind.randomProperty
      ? 'foxy.dbc_item_random_properties'
      : 'foxy.dbc_item_random_suffix';
}
