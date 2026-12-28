import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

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
  @FoxyFieldMeaning.reference('法术', table: 'foxy.dbc_spell', column: 'ID')
  @FoxyFullField('spell', key: true)
  final int spell;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('区域', table: 'foxy.dbc_area_table', column: 'ID')
  @FoxyFullField('area', key: true)
  final int area;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('起始任务', table: 'quest_template', column: 'ID')
  @FoxyFullField('quest_start', key: true)
  final int questStart;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('结束任务', table: 'quest_template', column: 'ID')
  @FoxyFullField('quest_end')
  final int questEnd;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '需求光环法术',
    negativeMeaning: '要求没有该光环',
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: '正数表示玩家必须拥有该光环才生效，负数表示玩家不能拥有该光环，填 0 表示不限制。',
  )
  @FoxyFullField('aura_spell', key: true)
  final int auraSpell;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    '种族掩码',
    flags: ItemFlags.allowableRaceOptions,
    description: '允许生效的种族位掩码；填 0 表示所有种族均生效。',
  )
  @FoxyFullField('racemask', key: true)
  final int racemask;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('性别', values: SpellEnums.spellAreaGenderOptions)
  @FoxyFullField('gender', key: true)
  final int gender;

  @FoxyFieldMeaning.enumValues(
    '自动施放',
    values: CreatureEnums.booleanOptions,
    description: '启用后进入该区域并满足条件时自动施加光环，离开区域自动移除；关闭时仅作为允许手动施放的条件。',
  )
  @FoxyFullField('autocast')
  final int autocast;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    '任务开始状态',
    flags: SpellFlags.spellAreaQuestStatusOptions,
  )
  @FoxyFullField('quest_start_status')
  final int questStartStatus;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    '任务结束状态',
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
  String get questEndStatusLabel => FlagItem.maskLabel(
    questEndStatus,
    SpellFlags.spellAreaQuestStatusOptions,
  );

  String get questStartLabel => _referenceLabel(questStart, questStartTitle);

  /// Matching quest start status labels, with the raw mask as a fallback.
  String get questStartStatusLabel => FlagItem.maskLabel(
    questStartStatus,
    SpellFlags.spellAreaQuestStatusOptions,
  );

  static String _referenceLabel(int id, String name) =>
      id <= 0 || name.isEmpty ? id.toString() : '#$id $name';
}
