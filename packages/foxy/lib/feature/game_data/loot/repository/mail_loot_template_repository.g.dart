// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mail_loot_template_repository.dart';

final class MailLootTemplateFilter {
  final int entry;
  final String subject;
  final String name;

  const MailLootTemplateFilter({
    this.entry = 0,
    this.subject = '',
    this.name = '',
  });

  factory MailLootTemplateFilter.fromJson(Map<String, dynamic> json) {
    return MailLootTemplateFilter(
      entry: (json['entry'] as num?)?.toInt() ?? 0,
      subject: json['subject']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
    );
  }

  MailLootTemplateFilter copyWith({int? entry, String? subject, String? name}) {
    return MailLootTemplateFilter(
      entry: entry ?? this.entry,
      subject: subject ?? this.subject,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toJson() {
    return {'entry': entry, 'subject': subject, 'name': name};
  }
}

mixin _MailLootTemplateRepositoryMixin on RepositoryMixin {
  String get _table => 'mail_loot_template';

  Future<MailLootTemplateKey> copyMailLootTemplate(
    MailLootTemplateKey key,
  ) async {
    final source = await getMailLootTemplate(key);
    if (source == null) {
      throw RecordNotFoundException('mail_loot_template record not found');
    }
    final blank = await createMailLootTemplate();
    final copied = source.copyWith(entry: blank.entry, item: blank.item);
    await storeMailLootTemplate(copied);
    return MailLootTemplateKey.fromEntity(copied);
  }

  Future<int> countMailLootTemplates({MailLootTemplateFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<MailLootTemplateEntity> createMailLootTemplate() async {
    return MailLootTemplateEntity(
      entry: await nextMaxPlusOne(_table, '`Entry`'),
      item: await nextMaxPlusOne(_table, '`Item`'),
    );
  }

  Future<void> destroyMailLootTemplate(MailLootTemplateKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('mail_loot_template record not found');
    }
  }

  Future<MailLootTemplateEntity?> getMailLootTemplate(
    MailLootTemplateKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return MailLootTemplateEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefMailLootTemplateEntity>> getBriefMailLootTemplates({
    int page = 1,
    MailLootTemplateFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`Entry`',
      '`Item`',
      '`Reference`',
      '`Chance`',
      '`QuestRequired`',
      '`GroupId`',
      '`MinCount`',
      '`MaxCount`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`Entry`').orderBy('`Item`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefMailLootTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<MailLootTemplateEntity>> getMailLootTemplates() async {
    var builder = laconic.table(_table).orderBy('`Entry`').orderBy('`Item`');
    final results = await builder.get();
    return results
        .map((e) => MailLootTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeMailLootTemplate(
    MailLootTemplateEntity mailLootTemplate,
  ) async {
    await _beforeStore(mailLootTemplate);
    final json = prepareWriteJson(mailLootTemplate.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(MailLootTemplateKey.fromEntity(mailLootTemplate)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = mailLootTemplate.copyWith(
        item: await nextMaxPlusOne(
          _table,
          '`Item`',
          where: {'`Entry`': mailLootTemplate.entry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(MailLootTemplateKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in mail_loot_template');
        }
        rethrow;
      }
    }
  }

  Future<void> updateMailLootTemplate(
    MailLootTemplateKey originalKey,
    MailLootTemplateEntity mailLootTemplate,
  ) async {
    await _beforeUpdate(originalKey, mailLootTemplate);
    final values = mailLootTemplate.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(MailLootTemplateKey.fromEntity(mailLootTemplate)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in mail_loot_template');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('mail_loot_template record not found');
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    MailLootTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.entry != 0) {
      builder = builder.where('`lt`.`Entry`', filter.entry);
    }
    if (filter.subject.isNotEmpty) {
      builder = builder.where(
        '`mt`.`Subject_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.subject)}%',
        comparator: 'like',
      );
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`it`.`name`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(MailLootTemplateKey key) async {}

  Future<void> _beforeStore(MailLootTemplateEntity mailLootTemplate) async {}

  Future<void> _beforeUpdate(
    MailLootTemplateKey originalKey,
    MailLootTemplateEntity mailLootTemplate,
  ) async {}

  Map<String, Object?> activityKey(MailLootTemplateKey key) => {
    'Entry': key.entry,
    'Item': key.item,
  };

  QueryBuilder _whereKey(QueryBuilder builder, MailLootTemplateKey key) {
    var query = builder;
    query = query.where('`Entry`', key.entry);
    query = query.where('`Item`', key.item);
    return query;
  }
}
