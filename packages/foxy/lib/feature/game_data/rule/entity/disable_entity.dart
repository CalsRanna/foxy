import 'package:foxy/feature/game_data/rule/semantics/disable_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'disable_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'disables')
class DisableEntity with _DisableEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataDisableSourceType,
    values: DisableConstants.sourceTypes,
  )
  @FoxyFullField('sourceType', key: true)
  final int sourceType;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataDisableEntry,
    dependsOn: ['sourceType'],
    branches: DisableFieldSemantics.entry,
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataDisableFlags,
    dependsOn: ['sourceType'],
    branches: DisableFieldSemantics.flags,
  )
  @FoxyFullField('flags')
  final int flags;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataDisableParams0,
    description: FoxyConstMessages.metadataDisableParams0Description,
  )
  @FoxyFullField('params_0')
  final String params0;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataDisableParams1,
    description: FoxyConstMessages.metadataDisableParams1Description,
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
