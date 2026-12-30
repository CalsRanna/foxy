import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_linked_spell_entity.g.dart';

/// Spell linked spells

@FoxyBriefEntity()
@FoxyBriefField.text('effectSpellName')
@FoxyBriefField.text('effectSpellTextureFilename')
@FoxyFullEntity()
class SpellLinkedSpellEntity with _SpellLinkedSpellEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellLinkedSpellSpellTrigger,
    negativeMeaning:
        FoxyConstMessages.metadataSpellLinkedSpellSpellTriggerNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description:
        FoxyConstMessages.metadataSpellLinkedSpellSpellTriggerDescription,
  )
  @FoxyFullField('spell_trigger', key: true)
  final int spellTrigger;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellLinkedSpellSpellEffect,
    negativeMeaning:
        FoxyConstMessages.metadataSpellLinkedSpellSpellEffectNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description:
        FoxyConstMessages.metadataSpellLinkedSpellSpellEffectDescription,
  )
  @FoxyFullField('spell_effect', key: true)
  final int spellEffect;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellLinkedSpellType,
    values: SpellEnums.spellLinkedTypeOptions,
  )
  @FoxyFullField('type', key: true)
  final int type;

  @FoxyBriefField()
  @FoxyFullField('comment')
  final String comment;

  const SpellLinkedSpellEntity({
    this.spellTrigger = 0,
    this.spellEffect = 0,
    this.type = 0,
    this.comment = '',
  });

  factory SpellLinkedSpellEntity.fromJson(Map<String, dynamic> json) =>
      _SpellLinkedSpellEntityMixin.fromJson(json);
}

extension BriefSpellLinkedSpellEntityLabel on BriefSpellLinkedSpellEntity {
  /// Linked spell trigger label, with the numeric value as a fallback.
  FoxyMessage get typeLabel =>
      SpellEnums.spellLinkedTypeOptions[type] ??
      FoxyMessage.literal(type.toString());
}
