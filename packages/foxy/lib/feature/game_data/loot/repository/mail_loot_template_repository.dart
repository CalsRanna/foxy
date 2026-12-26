import 'package:foxy/feature/game_data/loot/entity/mail_loot_template_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'mail_loot_template_repository.g.dart';

@FoxyRepository(
  listQuery: true,
  autoIncrementKey: 'item',
  autoIncrementScope: ['entry'],
)
@FoxyFilter.integer('entry', column: 'lt.Entry')
@FoxyFilter.text('subject', column: 'mt.Subject_lang_zhCN')
@FoxyFilter.text('name', column: 'it.name')
class MailLootTemplateRepository
    with RepositoryMixin, _MailLootTemplateRepositoryMixin {
  static const primaryKeyColumns = {'Entry', 'Item'};

  @override
  Future<MailLootTemplateKey> copyMailLootTemplate(
    MailLootTemplateKey key,
  ) async {
    final source = await getMailLootTemplate(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(item: await getNextItemId(source.entry));
    await storeMailLootTemplate(copied);
    return MailLootTemplateKey.fromEntity(copied);
  }

  @override
  Future<int> countMailLootTemplates({MailLootTemplateFilter? filter}) async {
    return _query(filter, countOnly: true).count();
  }

  @override
  Future<MailLootTemplateEntity> createMailLootTemplate() async {
    return MailLootTemplateEntity(entry: await nextMaxPlusOne(_table, 'Entry'));
  }

  @override
  Future<List<BriefMailLootTemplateEntity>> getBriefMailLootTemplates({
    MailLootTemplateFilter? filter,
    int page = 1,
  }) async {
    final offset = (page - 1) * kPageSize;
    var builder = _query(filter);
    final fields = <String>[
      ..._briefFields('lt'),
      '${LocalizedTextSql.preferredOrFallback('mt.Subject_lang_zhCN', 'mt.Subject_lang_enUS')} as subject',
      'it.name as itemName',
      if (localeEnabled) 'itl.Name as itemLocaleName',
      'it.Quality as itemQuality',
      'didi.InventoryIcon0 as itemIcon',
    ];
    builder = builder.select(fields);
    builder = builder.leftJoin(
      'foxy.dbc_item_display_info as didi',
      (join) => join.on('it.displayid', 'didi.ID'),
    );
    builder = builder.orderBy('lt.Entry').orderBy('lt.Item');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefMailLootTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> getNextItemId(int entry) =>
      nextMaxPlusOne(_table, 'Item', where: {'Entry': entry});

  @override
  QueryBuilder _applyFilter(
    QueryBuilder builder,
    MailLootTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.entry != 0) {
      builder = builder.where('lt.Entry', filter.entry);
    }
    if (filter.subject.isNotEmpty) {
      builder = builder.whereAny(
        ['mt.Subject_lang_zhCN', 'mt.Subject_lang_enUS'],
        '%${ParseUtil.escapeLike(filter.subject)}%',
        comparator: 'like',
      );
    }
    if (filter.name.isNotEmpty) {
      builder = builder
          .where('lt.Reference', 0)
          .whereAny(
            ['it.name', if (localeEnabled) 'itl.Name'],
            '%${ParseUtil.escapeLike(filter.name)}%',
            comparator: 'like',
          );
    }
    return builder;
  }

  List<String> _briefFields(String alias) => [
    '$alias.Entry',
    '$alias.Item',
    '$alias.Reference',
    '$alias.Chance',
    '$alias.QuestRequired',
    '$alias.GroupId',
    '$alias.MinCount',
    '$alias.MaxCount',
  ];

  QueryBuilder _query(
    MailLootTemplateFilter? filter, {
    bool countOnly = false,
  }) {
    var builder = laconic.table('$_table as lt');
    if (!countOnly || (filter != null && filter.subject.isNotEmpty)) {
      builder = builder.leftJoin(
        'foxy.dbc_mail_template as mt',
        (join) => join.on('lt.Entry', 'mt.ID'),
      );
    }
    if (!countOnly || (filter != null && filter.name.isNotEmpty)) {
      builder = builder.leftJoin(
        'item_template as it',
        (join) => join.on('lt.Item', 'it.entry'),
      );
      if (localeEnabled) {
        builder = builder.leftJoin(
          'item_template_locale as itl',
          (join) => join.on('it.entry', 'itl.ID').where('itl.locale', 'zhCN'),
        );
      }
    }
    return _applyFilter(builder, filter);
  }
}
