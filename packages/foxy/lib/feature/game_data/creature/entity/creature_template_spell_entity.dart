import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_template_spell_entity.g.dart';

/// Creature template spells

@FoxyBriefEntity()
@FoxyBriefField.text('spellName')
@FoxyBriefField.text('spellSubtext')
@FoxyBriefField.text('textureFilename')
@FoxyFullEntity()
class CreatureTemplateSpellEntity with _CreatureTemplateSpellEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureDefaultTrainerCreatureId,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('CreatureID', key: true)
  final int creatureID;

  @FoxyBriefField()
  @FoxyFullField('Index', key: true)
  final int index;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuSpellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('Spell')
  final int spell;

  @FoxyBriefField()
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const CreatureTemplateSpellEntity({
    this.creatureID = 0,
    this.index = 0,
    this.spell = 0,
    this.verifiedBuild = 0,
  });

  factory CreatureTemplateSpellEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTemplateSpellEntityMixin.fromJson(json);
}

extension BriefCreatureTemplateSpellEntityDisplay
    on BriefCreatureTemplateSpellEntity {
  String get displayName =>
      spellSubtext.isNotEmpty ? '$spellName - $spellSubtext' : spellName;
}
