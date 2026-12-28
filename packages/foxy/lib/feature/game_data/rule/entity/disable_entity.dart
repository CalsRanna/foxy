import 'package:foxy/feature/game_data/rule/semantics/disable_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'disable_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'disables')
class DisableEntity with _DisableEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('禁用类型', values: DisableConstants.sourceTypes)
  @FoxyFullField('sourceType', key: true)
  final int sourceType;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '目标编号',
    dependsOn: ['sourceType'],
    branches: DisableFieldSemantics.entry,
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '禁用标志',
    dependsOn: ['sourceType'],
    branches: DisableFieldSemantics.flags,
  )
  @FoxyFullField('flags')
  final int flags;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    '参数 0',
    description: '附加限制参数 0（逗号分隔）；按禁用类型含义不同，例如地图禁用的难度掩码或法术禁用的地图列表。',
  )
  @FoxyFullField('params_0')
  final String params0;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    '参数 1',
    description: '附加限制参数 1（逗号分隔）；例如法术禁用时的限定区域（Area）列表。',
  )
  @FoxyFullField('params_1')
  final String params1;

  @FoxyBriefField()
  @FoxyFullField('comment')
  final String comment;

  const DisableEntity({
    this.sourceType = 0,
    this.entry = 0,
    this.flags = 0,
    this.params0 = '',
    this.params1 = '',
    this.comment = '',
  });

  factory DisableEntity.fromJson(Map<String, dynamic> json) =>
      _DisableEntityMixin.fromJson(json);
}
