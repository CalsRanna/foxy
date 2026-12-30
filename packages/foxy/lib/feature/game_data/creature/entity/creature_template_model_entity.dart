import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_template_model_entity.g.dart';

/// Creature display models (`creature_template_model`).
@FoxyBriefEntity()
@FoxyBriefField.text('modelName')
@FoxyFullEntity()
class CreatureTemplateModelEntity with _CreatureTemplateModelEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuCreatureTemplateTitle,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('CreatureID', key: true)
  final int creatureID;

  @FoxyBriefField()
  @FoxyFullField('Idx', key: true)
  final int idx;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateModelCreatureDisplayID,
    table: 'foxy.dbc_creature_display_info',
    column: 'ID',
  )
  @FoxyFullField('CreatureDisplayID')
  final int creatureDisplayID;

  @FoxyBriefField()
  @FoxyFullField('DisplayScale')
  final double displayScale;

  @FoxyBriefField()
  @FoxyFullField('Probability')
  final double probability;

  @FoxyBriefField()
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const CreatureTemplateModelEntity({
    this.creatureID = 0,
    this.idx = 0,
    this.creatureDisplayID = 0,
    this.displayScale = 1,
    this.probability = 1,
    this.verifiedBuild = 0,
  });

  factory CreatureTemplateModelEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTemplateModelEntityMixin.fromJson(json);
}
