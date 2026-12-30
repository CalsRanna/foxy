import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_area_entity.g.dart';

/// Spell-area spells

@FoxyBriefEntity()
@FoxyBriefField.text('areaName')
@FoxyBriefField.text('questStartTitle')
@FoxyBriefField.text('questEndTitle')
@FoxyBriefField.text('auraSpellName')
@FoxyBriefField.text('auraSpellTextureFilename')
@FoxyFullEntity()
class SpellAreaEntity with _SpellAreaEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuSpellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('spell', key: true)
  final int spell;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuAreaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('area', key: true)
  final int area;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellAreaQuestStart,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('quest_start', key: true)
  final int questStart;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellAreaQuestEnd,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('quest_end')
  final int questEnd;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellAreaAuraSpell,
    negativeMeaning:
        FoxyConstMessages.metadataSpellAreaAuraSpellNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: FoxyConstMessages.metadataSpellAreaAuraSpellDescription,
  )
  @FoxyFullField('aura_spell', key: true)
  final int auraSpell;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSkillLineAbilityRaceMask,
    flags: ItemFlags.allowableRaceOptions,
    description: FoxyConstMessages.metadataSpellAreaRacemaskDescription,
  )
  @FoxyFullField('racemask', key: true)
  final int racemask;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureModelInfoGender,
    values: SpellEnums.spellAreaGenderOptions,
  )
  @FoxyFullField('gender', key: true)
  final int gender;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellAreaAutocast,
    values: CreatureEnums.booleanOptions,
    description: FoxyConstMessages.metadataSpellAreaAutocastDescription,
  )
  @FoxyFullField('autocast')
  final int autocast;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAreaQuestStartStatus,
    flags: SpellFlags.spellAreaQuestStatusOptions,
  )
  @FoxyFullField('quest_start_status')
  final int questStartStatus;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAreaQuestEndStatus,
    flags: SpellFlags.spellAreaQuestStatusOptions,
  )
  @FoxyFullField('quest_end_status')
  final int questEndStatus;

  const SpellAreaEntity({
    this.spell = 0,
    this.area = 0,
    this.questStart = 0,
    this.questEnd = 0,
    this.auraSpell = 0,
    this.racemask = 0,
    this.gender = 2,
    this.autocast = 0,
    this.questStartStatus = 64,
    this.questEndStatus = 11,
  });

  factory SpellAreaEntity.fromJson(Map<String, dynamic> json) =>
      _SpellAreaEntityMixin.fromJson(json);
}

extension BriefSpellAreaEntityLabel on BriefSpellAreaEntity {
  String get areaLabel => _referenceLabel(area, areaName);

  String get questEndLabel => _referenceLabel(questEnd, questEndTitle);

  String get questStartLabel => _referenceLabel(questStart, questStartTitle);

  String questEndStatusText(FoxyTexts texts) => FlagItem.maskLabel(
    questEndStatus,
    SpellFlags.spellAreaQuestStatusOptions,
    translate: texts.resolve,
  );

  String questStartStatusText(FoxyTexts texts) => FlagItem.maskLabel(
    questStartStatus,
    SpellFlags.spellAreaQuestStatusOptions,
    translate: texts.resolve,
  );

  static String _referenceLabel(int id, String name) =>
      id <= 0 || name.isEmpty ? id.toString() : '#$id $name';
}
