// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gossip_menu_repository.dart';

final class GossipMenuFilter {
  final String menuId;
  final String text;

  const GossipMenuFilter({this.menuId = '', this.text = ''});

  factory GossipMenuFilter.fromJson(Map<String, dynamic> json) {
    return GossipMenuFilter(
      menuId: json['menuId']?.toString() ?? '',
      text: json['text']?.toString() ?? '',
    );
  }

  GossipMenuFilter copyWith({String? menuId, String? text}) {
    return GossipMenuFilter(
      menuId: menuId ?? this.menuId,
      text: text ?? this.text,
    );
  }

  Map<String, dynamic> toJson() {
    return {'menuId': menuId, 'text': text};
  }
}

mixin _GossipMenuRepositoryMixin on RepositoryMixin {
  String get _table => 'gossip_menu';

  Future<GossipMenuKey> copyGossipMenu(GossipMenuKey key) async {
    final source = await getGossipMenu(key);
    if (source == null) {
      throw RecordNotFoundException('gossip_menu record not found');
    }
    final blank = await createGossipMenu();
    final copied = source.copyWith(menuId: blank.menuId, textId: blank.textId);
    await storeGossipMenu(copied);
    return GossipMenuKey.fromEntity(copied);
  }

  Future<int> countGossipMenus({GossipMenuFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<GossipMenuEntity> createGossipMenu() async {
    return GossipMenuEntity(
      menuId: await nextMaxPlusOne(_table, '`MenuID`'),
      textId: await nextMaxPlusOne(_table, '`TextID`'),
    );
  }

  Future<void> destroyGossipMenu(GossipMenuKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('gossip_menu record not found');
    }
  }

  Future<GossipMenuEntity?> getGossipMenu(GossipMenuKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GossipMenuEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGossipMenuEntity>> getBriefGossipMenus({
    int page = 1,
    GossipMenuFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select(['`MenuID`', '`TextID`']);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`MenuID`').orderBy('`TextID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGossipMenuEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<GossipMenuEntity>> getGossipMenus() async {
    var builder = laconic.table(_table).orderBy('`MenuID`').orderBy('`TextID`');
    final results = await builder.get();
    return results.map((e) => GossipMenuEntity.fromJson(e.toMap())).toList();
  }

  Future<void> storeGossipMenu(GossipMenuEntity gossipMenu) async {
    await _beforeStore(gossipMenu);
    final json = prepareWriteJson(gossipMenu.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(GossipMenuKey.fromEntity(gossipMenu)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in gossip_menu');
    }
  }

  Future<void> updateGossipMenu(
    GossipMenuKey originalKey,
    GossipMenuEntity gossipMenu,
  ) async {
    await _beforeUpdate(originalKey, gossipMenu);
    final values = gossipMenu.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(GossipMenuKey.fromEntity(gossipMenu)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in gossip_menu');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('gossip_menu record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, GossipMenuFilter? filter) {
    if (filter == null) return builder;
    if (filter.menuId.isNotEmpty) {
      builder = builder.where(
        '`MenuID`',
        '%${ParseUtil.escapeLike(filter.menuId)}%',
        comparator: 'like',
      );
    }
    if (filter.text.isNotEmpty) {
      builder = builder.where(
        '`nt`.`text0_0`',
        '%${ParseUtil.escapeLike(filter.text)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(GossipMenuKey key) async {}

  Future<void> _beforeStore(GossipMenuEntity gossipMenu) async {}

  Future<void> _beforeUpdate(
    GossipMenuKey originalKey,
    GossipMenuEntity gossipMenu,
  ) async {}

  Map<String, Object?> activityKey(GossipMenuKey key) => {
    'MenuID': key.menuId,
    'TextID': key.textId,
  };

  QueryBuilder _whereKey(QueryBuilder builder, GossipMenuKey key) {
    var query = builder;
    query = query.where('`MenuID`', key.menuId);
    query = query.where('`TextID`', key.textId);
    return query;
  }
}
