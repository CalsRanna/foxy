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
    FoxyMetadataMenuMessages.spellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('spell', key: true)
  final int spell;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.areaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('area', key: true)
  final int area;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataSpellMessages.spellAreaQuestStart,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('quest_start', key: true)
  final int questStart;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataSpellMessages.spellAreaQuestEnd,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('quest_end')
  final int questEnd;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataSpellMessages.spellAreaAuraSpell,
    negativeMeaning:
        FoxyMetadataSpellMessages.spellAreaAuraSpellNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: FoxyMetadataSpellMessages.spellAreaAuraSpellDescription,
  )
  @FoxyFullField('aura_spell', key: true)
  final int auraSpell;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.skillLineAbilityRaceMask,
    flags: ItemFlags.allowableRaceOptions,
    description: FoxyMetadataSpellMessages.spellAreaRacemaskDescription,
  )
  @FoxyFullField('racemask', key: true)
  final int racemask;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureModelInfoGender,
    values: SpellEnums.spellAreaGenderOptions,
  )
  @FoxyFullField('gender', key: true)
  final int gender;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataSpellMessages.spellAreaAutocast,
    values: CreatureEnums.booleanOptions,
    description: FoxyMetadataSpellMessages.spellAreaAutocastDescription,
  )
  @FoxyFullField('autocast')
  final int autocast;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellAreaQuestStartStatus,
    flags: SpellFlags.spellAreaQuestStatusOptions,
  )
  @FoxyFullField('quest_start_status')
  final int questStartStatus;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellAreaQuestEndStatus,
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
