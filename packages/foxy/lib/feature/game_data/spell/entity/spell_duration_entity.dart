import 'package:foxy_annotation/foxy_annotation.dart';

part 'spell_duration_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.dbc_spell_duration')
class SpellDurationEntity with _SpellDurationEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '基础持续时间',
    specialValues: {-1: '永久持续'},
    description: '光环或效果的基础持续时长，单位为毫秒（例如 60000 表示 1 分钟）；填 -1 表示永久持续。',
  )
  @FoxyFullField('Duration')
  final int duration;

  @FoxyBriefField()
  @FoxyFieldMeaning.number('每级增加时长', description: '施法者每升 1 级额外增加的持续时长，单位为毫秒。')
  @FoxyFullField('DurationPerLevel')
  final int durationPerLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '最长持续时间',
    specialValues: {-1: '永久持续'},
    description: '随等级成长后的最大持续时间上限，单位为毫秒；填 -1 表示永久。',
  )
  @FoxyFullField('MaxDuration')
  final int maxDuration;

  const SpellDurationEntity({
    this.id = 0,
    this.duration = 0,
    this.durationPerLevel = 0,
    this.maxDuration = 0,
  });

  factory SpellDurationEntity.fromJson(Map<String, dynamic> json) =>
      _SpellDurationEntityMixin.fromJson(json);
}
