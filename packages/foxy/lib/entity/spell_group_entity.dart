import 'package:foxy_annotation/entity_annotations.dart';
import 'package:foxy_annotation/semantic_annotations.dart';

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
  @FoxyFieldMeaning.reference(
    '法术组',
    table: 'spell_group_stack_rules',
    column: 'group_id',
  )
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('spell_id', key: true)
  final int spellId;

  const SpellGroupEntity({this.id = 0, this.spellId = 0});

  factory SpellGroupEntity.fromJson(Map<String, dynamic> json) =>
      _SpellGroupEntityMixin.fromJson(json);
}

extension BriefSpellGroupEntityDisplay on BriefSpellGroupEntity {
  bool get isSubGroup => spellId < 0;

  String get displayName {
    if (isSubGroup) return '子法术组 #${-spellId}';
    if (spellName.isEmpty) return '-';
    return spellSubtext.isNotEmpty ? '$spellName - $spellSubtext' : spellName;
  }
}
