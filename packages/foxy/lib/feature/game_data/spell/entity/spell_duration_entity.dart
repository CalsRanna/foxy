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
    FoxyMetadataSpellMessages.spellDurationDuration,
    specialValues: {
      -1: FoxyMetadataSpellMessages.spellDurationDurationSpecialValues,
    },
    description: FoxyMetadataSpellMessages.spellDurationDurationDescription,
  )
  @FoxyFullField('Duration')
  final int duration;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellDurationDurationPerLevel,
    description:
        FoxyMetadataSpellMessages.spellDurationDurationPerLevelDescription,
  )
  @FoxyFullField('DurationPerLevel')
  final int durationPerLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellDurationMaxDuration,
    specialValues: {
      -1: FoxyMetadataSpellMessages.spellDurationDurationSpecialValues,
    },
    description: FoxyMetadataSpellMessages.spellDurationMaxDurationDescription,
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
