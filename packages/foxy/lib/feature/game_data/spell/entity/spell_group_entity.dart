import 'package:foxy/feature/game_data/spell/semantics/spell_group_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';

part 'spell_group_entity.g.dart';

/// Spell groups (`spell_group`). Positive `spell_id` references a spell ID;
/// negative `spell_id` references a nested subgroup (`-group_id`).

@FoxyBriefEntity()
@FoxyBriefField.text('spellName')
@FoxyBriefField.text('spellSubtext')
@FoxyBriefField.text('textureFilename')
@FoxyFullEntity()
class SpellGroupEntity with _SpellGroupEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataSpellGroupSpellId,
    dependsOn: ['spellId'],
    branches: SpellGroupFieldSemantics.spellId,
  )
  @FoxyFullField('spell_id', key: true)
  final int spellId;

  const SpellGroupEntity({this.id = 0, this.spellId = 0});

  factory SpellGroupEntity.fromJson(Map<String, dynamic> json) =>
      _SpellGroupEntityMixin.fromJson(json);
}

extension BriefSpellGroupEntityDisplay on BriefSpellGroupEntity {
  String get displayName => displayNameFor(FoxyTexts.chinese);

  bool get isSubGroup => spellId < 0;

  String displayNameFor(FoxyTexts texts) {
    if (isSubGroup) {
      return texts.shared.spellGroupEntity.subTechnology('${-spellId}');
    }
    if (spellName.isEmpty) return '-';
    return spellSubtext.isNotEmpty ? '$spellName - $spellSubtext' : spellName;
  }
}
