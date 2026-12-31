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
    FoxyMetadataSpellMessages.spellCastTimeBase,
    specialValues: {
      0: FoxyMetadataSpellMessages.spellCastTimeBaseSpecialValues,
    },
    description: FoxyMetadataSpellMessages.spellCastTimeBaseDescription,
  )
  @FoxyFullField('Base')
  final int base;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellCastTimePerLevel,
    description: FoxyMetadataSpellMessages.spellCastTimePerLevelDescription,
  )
  @FoxyFullField('PerLevel')
  final int perLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellCastTimeMinimum,
    description: FoxyMetadataSpellMessages.spellCastTimeMinimumDescription,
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
