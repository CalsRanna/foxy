import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_duration_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.dbc_spell_duration')
class SpellDurationEntity with _SpellDurationEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellDurationDuration,
    specialValues: {
      -1: FoxyConstMessages.metadataSpellDurationDurationSpecialValues,
    },
    description: FoxyConstMessages.metadataSpellDurationDurationDescription,
  )
  @FoxyFullField('Duration')
  final int duration;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellDurationDurationPerLevel,
    description:
        FoxyConstMessages.metadataSpellDurationDurationPerLevelDescription,
  )
  @FoxyFullField('DurationPerLevel')
  final int durationPerLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellDurationMaxDuration,
    specialValues: {
      -1: FoxyConstMessages.metadataSpellDurationDurationSpecialValues,
    },
    description: FoxyConstMessages.metadataSpellDurationMaxDurationDescription,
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
