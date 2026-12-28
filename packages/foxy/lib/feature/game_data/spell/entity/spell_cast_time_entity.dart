import 'package:foxy_annotation/foxy_annotation.dart';

part 'spell_cast_time_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.dbc_spell_cast_times')
class SpellCastTimeEntity with _SpellCastTimeEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '基础施法时间',
    specialValues: {0: '瞬发'},
    description: '基础施法时长，单位为毫秒（例如 1500 表示 1.5 秒）；填 0 表示瞬发。',
  )
  @FoxyFullField('Base')
  final int base;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '每级变化量',
    description: '施法者每升 1 级对施法时间的增减量，单位为毫秒（通常为负数以缩短施法时间）。',
  )
  @FoxyFullField('PerLevel')
  final int perLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number('最短施法时间', description: '施法时间随等级缩短后的下限，单位为毫秒。')
  @FoxyFullField('Minimum')
  final int minimum;

  const SpellCastTimeEntity({
    this.id = 0,
    this.base = 0,
    this.perLevel = 0,
    this.minimum = 0,
  });

  factory SpellCastTimeEntity.fromJson(Map<String, dynamic> json) =>
      _SpellCastTimeEntityMixin.fromJson(json);
}
