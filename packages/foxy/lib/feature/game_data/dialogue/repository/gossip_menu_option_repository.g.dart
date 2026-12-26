// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gossip_menu_option_repository.dart';

mixin _GossipMenuOptionRepositoryMixin on RepositoryMixin {
  String get _table => 'gossip_menu_option';

  Future<GossipMenuOptionKey> copyGossipMenuOption(
    GossipMenuOptionKey key,
  ) async {
    final source = await getGossipMenuOption(key);
    if (source == null) {
      throw RecordNotFoundException('gossip_menu_option record not found');
    }
    final blank = await createGossipMenuOption(source.menuId);
    final copied = source.copyWith(
      menuId: blank.menuId,
      optionId: blank.optionId,
    );
    return storeGossipMenuOption(copied);
  }

  Future<int> countGossipMenuOptions(int menuId) {
    return laconic.table(_table).where('`MenuID`', menuId).count();
  }

  Future<GossipMenuOptionEntity> createGossipMenuOption(int menuId) async {
    return GossipMenuOptionEntity(
      menuId: menuId,
      optionId: await nextMaxPlusOne(
        _table,
        '`OptionID`',
        where: {'`MenuID`': menuId},
      ),
    );
  }

  Future<void> destroyGossipMenuOption(GossipMenuOptionKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('gossip_menu_option record not found');
    }
  }

  Future<GossipMenuOptionEntity?> getGossipMenuOption(
    GossipMenuOptionKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GossipMenuOptionEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGossipMenuOptionEntity>> getBriefGossipMenuOptions(
    int menuId, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`MenuID`',
      '`OptionID`',
      '`OptionIcon`',
      '`OptionText`',
      '`OptionType`',
      '`OptionNpcFlag`',
      '`ActionMenuID`',
    ]);
    builder = builder.where('`MenuID`', menuId);
    builder = builder.orderBy('`MenuID`').orderBy('`OptionID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGossipMenuOptionEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<GossipMenuOptionKey> storeGossipMenuOption(
    GossipMenuOptionEntity gossipMenuOption,
  ) async {
    await _beforeStore(gossipMenuOption);
    final json = prepareWriteJson(gossipMenuOption.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(GossipMenuOptionKey.fromEntity(gossipMenuOption)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gossipMenuOption.copyWith(
        optionId: await _nextSequence(gossipMenuOption),
      );
      await _beforeStore(retried);
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(GossipMenuOptionKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return GossipMenuOptionKey.fromEntity(retried);
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in gossip_menu_option');
        }
        rethrow;
      }
    }
    return GossipMenuOptionKey.fromEntity(gossipMenuOption);
  }

  Future<void> updateGossipMenuOption(
    GossipMenuOptionKey originalKey,
    GossipMenuOptionEntity gossipMenuOption,
  ) async {
    await _beforeUpdate(originalKey, gossipMenuOption);
    final values = gossipMenuOption.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(GossipMenuOptionKey.fromEntity(gossipMenuOption)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in gossip_menu_option');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('gossip_menu_option record not found');
    }
  }

  Future<void> _beforeDestroy(GossipMenuOptionKey key) async {}

  Future<void> _beforeStore(GossipMenuOptionEntity gossipMenuOption) async {}

  Future<void> _beforeUpdate(
    GossipMenuOptionKey originalKey,
    GossipMenuOptionEntity gossipMenuOption,
  ) async {}

  Future<int> _nextSequence(GossipMenuOptionEntity row) async {
    return (await createGossipMenuOption(row.menuId)).optionId;
  }

  Map<String, Object?> activityKey(GossipMenuOptionKey key) => {
    'MenuID': key.menuId,
    'OptionID': key.optionId,
  };

  QueryBuilder _whereKey(QueryBuilder builder, GossipMenuOptionKey key) {
    var query = builder;
    query = query.where('`MenuID`', key.menuId);
    query = query.where('`OptionID`', key.optionId);
    return query;
  }
}
