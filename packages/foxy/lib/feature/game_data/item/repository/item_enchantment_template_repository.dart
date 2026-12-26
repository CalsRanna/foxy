import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'item_enchantment_template_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('entry')
// Dual-mode search: numeric input matches the enchant ID, anything else
// searches the property/suffix name (see _applyListFilter).
// ignore: foxy_lint/foxy_filter_type_match
@FoxyFilter.text('ench')
class ItemEnchantmentTemplateRepository
    with RepositoryMixin, _ItemEnchantmentTemplateRepositoryMixin {
  static const primaryKeyColumns = {'entry', 'ench'};

  @override
  Future<ItemEnchantmentTemplateKey> copyItemEnchantmentTemplate(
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
    var builder = _groupBaseBuilder(kind, filter);
    final result = await builder.select([
      'count(distinct iet.entry) as total',
    ]).first();
    final raw = result.toMap()['total'];
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    return int.tryParse(raw?.toString() ?? '') ?? 0;
  }

  @override
  Future<int> countItemEnchantmentTemplates({
    ItemEnchantmentTemplateFilter? filter,
  }) async {
    final needsNameJoin =
        filter != null &&
        filter.ench.isNotEmpty &&
        int.tryParse(filter.ench) == null;
    if (!needsNameJoin) {
      var builder = laconic.table('$_table as iet');
      builder = _applyListFilter(builder, filter);
      return builder.count();
    }
    var builder = _listJoinBuilder();
    builder = _applyListFilter(builder, filter);
    return builder.count();
  }

  @override
  Future<ItemEnchantmentTemplateEntity> createItemEnchantmentTemplate() async {
    return ItemEnchantmentTemplateEntity(
      entry: await nextMaxPlusOne(_table, 'entry'),
    );
  }

  Future<List<BriefItemEnchantmentTemplateEntity>>
  getBriefItemEnchantmentGroups({
    required ItemEnchantmentKind kind,
    ItemEnchantmentTemplateFilter? filter,
    int page = 1,
  }) async {
    var builder = _groupBaseBuilder(kind, filter);
    builder = builder
        .select(['iet.entry', 'count(*) as itemCount'])
        .groupBy('iet.entry')
        .orderBy('iet.entry')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize);
    final rows = await builder.get();
    return rows
        .map((row) => BriefItemEnchantmentTemplateEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<List<BriefItemEnchantmentTemplateEntity>>
  getBriefItemEnchantmentTemplates({
    ItemEnchantmentTemplateFilter? filter,
    int page = 1,
  }) async {
    final offset = (page - 1) * kPageSize;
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
    final results = await builder.get();
    if (results.isEmpty) return const [];
    final rowMaps = results.map((e) => e.toMap()).toList();
    final entries = rowMaps
        .map((row) => (row['entry'] as num?)?.toInt() ?? 0)
        .where((entry) => entry > 0)
        .toSet()
        .toList();
    final (propertyCounts, suffixCounts) = await _loadReferenceCounts(entries);
    return rowMaps.map((row) {
      final entry = (row['entry'] as num?)?.toInt() ?? 0;
      return BriefItemEnchantmentTemplateEntity.fromJson({
        ...row,
        'propertyItemCount': propertyCounts[entry] ?? 0,
        'suffixItemCount': suffixCounts[entry] ?? 0,
      });
    }).toList();
  }

  /// Resolves how `item_template` references [entry]: via `RandomProperty`,
  /// `RandomSuffix`, both (`conflict`), or neither (`unbound`).
  Future<ItemEnchantmentReferenceKind> resolveReferenceKind(int entry) async {
    if (entry <= 0) return ItemEnchantmentReferenceKind.unbound;
    final (propertyRows, suffixRows) = await (
      laconic
          .table('item_template')
          .select(['entry'])
          .where('RandomProperty', entry)
          .limit(1)
          .get(),
      laconic
          .table('item_template')
          .select(['entry'])
          .where('RandomSuffix', entry)
          .limit(1)
          .get(),
    ).wait;
    final hasProperty = propertyRows.isNotEmpty;
    final hasSuffix = suffixRows.isNotEmpty;
    if (hasProperty && hasSuffix) return ItemEnchantmentReferenceKind.conflict;
    if (hasProperty) return ItemEnchantmentReferenceKind.randomProperty;
    if (hasSuffix) return ItemEnchantmentReferenceKind.randomSuffix;
    return ItemEnchantmentReferenceKind.unbound;
  }

  QueryBuilder _applyGroupFilter(
    QueryBuilder builder,
    ItemEnchantmentTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.entry != 0) {
      builder = builder.where('iet.entry', filter.entry);
    }
    return builder;
  }

  QueryBuilder _applyListFilter(
    QueryBuilder builder,
    ItemEnchantmentTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.entry != 0) {
      builder = builder.where('iet.entry', filter.entry);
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

  QueryBuilder _groupBaseBuilder(
    ItemEnchantmentKind kind,
    ItemEnchantmentTemplateFilter? filter,
  ) {
    final dbcTable = dbcTableFor(kind);
    final oppositeColumn = kind == ItemEnchantmentKind.randomProperty
        ? 'RandomSuffix'
        : 'RandomProperty';
    var builder = laconic
        .table('$_table as iet')
        .leftJoin(
          '$dbcTable as random_ench',
          (join) => join.on('iet.ench', 'random_ench.ID'),
        )
        .whereNotNull('random_ench.ID')
        .whereRaw(
          'NOT EXISTS (SELECT 1 FROM item_template it WHERE it.$oppositeColumn = iet.entry)',
        );
    return _applyGroupFilter(builder, filter);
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

  Future<(Map<int, int>, Map<int, int>)> _loadReferenceCounts(
    List<int> entries,
  ) async {
    if (entries.isEmpty) return (const <int, int>{}, const <int, int>{});
    final (propertyRows, suffixRows) = await (
      laconic
          .table('item_template')
          .select(['RandomProperty as entry', 'count(*) as itemCount'])
          .whereIn('RandomProperty', entries)
          .groupBy('RandomProperty')
          .get(),
      laconic
          .table('item_template')
          .select(['RandomSuffix as entry', 'count(*) as itemCount'])
          .whereIn('RandomSuffix', entries)
          .groupBy('RandomSuffix')
          .get(),
    ).wait;
    return (
      _toCountMap(propertyRows.map((row) => row.toMap())),
      _toCountMap(suffixRows.map((row) => row.toMap())),
    );
  }

  Map<int, int> _toCountMap(Iterable<Map<String, dynamic>> rows) =>
      Map.fromEntries(
        rows.map((map) {
          final entry = (map['entry'] as num?)?.toInt() ?? 0;
          final count = (map['itemCount'] as num?)?.toInt() ?? 0;
          return MapEntry(entry, count);
        }),
      );

  static String dbcTableFor(ItemEnchantmentKind kind) =>
      kind == ItemEnchantmentKind.randomProperty
      ? 'foxy.dbc_item_random_properties'
      : 'foxy.dbc_item_random_suffix';
}
