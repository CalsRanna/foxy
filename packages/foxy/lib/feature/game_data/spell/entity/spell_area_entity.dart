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
    FoxyDefaults.metadataMenuSpellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('spell', key: true)
  final int spell;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuAreaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('area', key: true)
  final int area;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataSpellAreaQuestStart,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('quest_start', key: true)
  final int questStart;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataSpellAreaQuestEnd,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('quest_end')
  final int questEnd;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataSpellAreaAuraSpell,
    negativeMeaning: FoxyDefaults.metadataSpellAreaAuraSpellNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: FoxyDefaults.metadataSpellAreaAuraSpellDescription,
  )
  @FoxyFullField('aura_spell', key: true)
  final int auraSpell;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSkillLineAbilityRaceMask,
    flags: ItemFlags.allowableRaceOptions,
    description: FoxyDefaults.metadataSpellAreaRacemaskDescription,
  )
  @FoxyFullField('racemask', key: true)
  final int racemask;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureModelInfoGender,
    values: SpellEnums.spellAreaGenderOptions,
  )
  @FoxyFullField('gender', key: true)
  final int gender;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataSpellAreaAutocast,
    values: CreatureEnums.booleanOptions,
    description: FoxyDefaults.metadataSpellAreaAutocastDescription,
  )
  @FoxyFullField('autocast')
  final int autocast;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellAreaQuestStartStatus,
    flags: SpellFlags.spellAreaQuestStatusOptions,
  )
  @FoxyFullField('quest_start_status')
  final int questStartStatus;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellAreaQuestEndStatus,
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

  /// Matching quest end status labels, with the raw mask as a fallback.
  String get questEndStatusLabel => questEndStatusText(FoxyTexts.chinese);

  String get questStartLabel => _referenceLabel(questStart, questStartTitle);

  /// Matching quest start status labels, with the raw mask as a fallback.
  String get questStartStatusLabel => questStartStatusText(FoxyTexts.chinese);

  String questEndStatusText(FoxyTexts texts) => FlagItem.maskLabel(
    questEndStatus,
    SpellFlags.spellAreaQuestStatusOptions,
    translate: texts.definition,
  );

  String questStartStatusText(FoxyTexts texts) => FlagItem.maskLabel(
    questStartStatus,
    SpellFlags.spellAreaQuestStatusOptions,
    translate: texts.definition,
  );

  static String _referenceLabel(int id, String name) =>
      id <= 0 || name.isEmpty ? id.toString() : '#$id $name';
}
