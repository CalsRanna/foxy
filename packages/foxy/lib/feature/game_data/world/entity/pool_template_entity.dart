import 'package:foxy_annotation/foxy_annotation.dart';

part 'pool_template_entity.g.dart';

/// Spawn pool definition (`pool_template`).
@FoxyBriefEntity()
@FoxyFullEntity(table: 'pool_template')
class PoolTemplateEntity with _PoolTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '最大刷新数',
    specialValues: {0: '不限同时刷新数'},
    description: '该刷新池在同一时刻允许存在的最大刷新数量；例如稀有怪或矿点池常填 1，填 0 表示全部同时刷新。',
  )
  @FoxyFullField('max_limit')
  final int maxLimit;

  @FoxyBriefField()
  @FoxyFullField('description')
  final String description;

  const PoolTemplateEntity({
    this.entry = 0,
    this.maxLimit = 1,
    this.description = '',
  });

  factory PoolTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _PoolTemplateEntityMixin.fromJson(json);
}
