import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_cast_time_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.dbc_spell_cast_times')
class SpellCastTimeEntity with _SpellCastTimeEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellCastTimeBase,
    specialValues: {0: FoxyMetadataMessages.spellCastTimeBaseSpecialValues},
    description: FoxyMetadataMessages.spellCastTimeBaseDescription,
  )
  @FoxyFullField('Base')
  final int base;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellCastTimePerLevel,
    description: FoxyMetadataMessages.spellCastTimePerLevelDescription,
  )
  @FoxyFullField('PerLevel')
  final int perLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellCastTimeMinimum,
    description: FoxyMetadataMessages.spellCastTimeMinimumDescription,
  )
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
