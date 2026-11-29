import 'package:foxy/entity/trainer_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'trainer_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('id')
@FoxyFilter.text('greeting')
class TrainerRepository with RepositoryMixin, _TrainerRepositoryMixin {
  static const _localeTable = 'trainer_locale';

  @override
  Future<int> copyTrainer(int key) async {
    final source = await getTrainer(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await nextMaxPlusOne(_table, 'Id'));
    await storeTrainer(copied);
    return copied.id;
  }

  @override
  Future<int> countTrainers({TrainerFilter? filter}) async {
    final needsLocaleJoin =
        localeEnabled && filter != null && filter.greeting.isNotEmpty;
    if (!needsLocaleJoin) {
      var builder = laconic.table(_table);
      if (filter != null && filter.id.isNotEmpty) {
        builder = builder.where('Id', int.tryParse(filter.id) ?? 0);
      }
      if (filter != null && filter.greeting.isNotEmpty) {
        builder = builder.where(
          'Greeting',
          '%${ParseUtil.escapeLike(filter.greeting)}%',
          comparator: 'like',
        );
      }
      return builder.count();
    }
    var builder = laconic.table('$_table as t');
    builder = builder.leftJoin(
      '$_localeTable as tl',
      (join) => join.on('t.Id', 'tl.Id').where('tl.locale', 'zhCN'),
    );
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  @override
  Future<TrainerEntity> createTrainer() async {
    return TrainerEntity(id: await nextMaxPlusOne(_table, 'Id'));
  }

  @override
  Future<List<BriefTrainerEntity>> getBriefTrainers({
    int page = 1,
    TrainerFilter? filter,
  }) async {
    final offset = (page - 1) * kPageSize;
    var builder = laconic.table('$_table as t');
    final fields = <String>[
      't.Id',
      't.Type',
      't.Requirement',
      't.Greeting',
      if (localeEnabled) 'tl.Greeting_lang as localeGreeting',
      'ds.Name_lang_zhCN as requirementSpellName',
    ];
    builder = builder.select(fields);
    if (localeEnabled) {
      builder = builder.leftJoin(
        '$_localeTable as tl',
        (join) => join.on('t.Id', 'tl.Id').where('tl.locale', 'zhCN'),
      );
    }
    builder = builder.leftJoin(
      'foxy.dbc_spell as ds',
      (join) => join.on('t.Requirement', 'ds.ID'),
    );
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('t.Id');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefTrainerEntity.fromJson(e.toMap())).toList();
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, TrainerFilter? filter) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('t.Id', int.tryParse(filter.id) ?? 0);
    }
    if (filter.greeting.isNotEmpty) {
      if (localeEnabled) {
        builder = builder.whereAny(
          ['t.Greeting', 'tl.Greeting_lang'],
          '%${ParseUtil.escapeLike(filter.greeting)}%',
          comparator: 'like',
        );
      } else {
        builder = builder.where(
          't.Greeting',
          '%${ParseUtil.escapeLike(filter.greeting)}%',
          comparator: 'like',
        );
      }
    }
    return builder;
  }
}
