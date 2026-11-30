import 'package:foxy_annotation/entity_annotations.dart';
import 'package:foxy_annotation/semantic_annotations.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';

part 'disable_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'disables')
class DisableEntity with _DisableEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('禁用类型', values: DisableConstants.sourceTypes)
  @FoxyFullField('sourceType', key: true)
  final int sourceType;

  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFullField('flags')
  final int flags;

  @FoxyBriefField()
  @FoxyFullField('params_0')
  final String params0;

  @FoxyBriefField()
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
