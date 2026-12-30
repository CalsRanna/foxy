import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'talent_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('tabNameEnUS')
@FoxyBriefField.text('tabNameZhCN')
@FoxyBriefField.text('spellNameEnUS')
@FoxyBriefField.text('spellNameZhCN')
@FoxyBriefField.text('spellDescriptionEnUS')
@FoxyBriefField.text('spellDescriptionZhCN')
@FoxyBriefField.text('textureFilename')
@FoxyBriefField.text('tabTextureFilename')
@FoxyFullEntity(table: 'foxy.dbc_talent')
class TalentEntity with _TalentEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentTabId,
    table: 'foxy.dbc_talent_tab',
    column: 'ID',
  )
  @FoxyFullField('TabID')
  final int tabId;

  @FoxyBriefField()
  @FoxyFullField('TierID')
  final int tierId;

  @FoxyBriefField()
  @FoxyFullField('ColumnIndex')
  final int columnIndex;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentSpellRank0,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellRank0')
  final int spellRank0;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentSpellRank1,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellRank1')
  final int spellRank1;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentSpellRank2,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellRank2')
  final int spellRank2;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentSpellRank3,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellRank3')
  final int spellRank3;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentSpellRank4,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellRank4')
  final int spellRank4;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentSpellRank5,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellRank5')
  final int spellRank5;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentSpellRank6,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellRank6')
  final int spellRank6;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentSpellRank7,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellRank7')
  final int spellRank7;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentSpellRank8,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellRank8')
  final int spellRank8;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentPrereqTalent0,
    table: 'foxy.dbc_talent',
    column: 'ID',
  )
  @FoxyFullField('PrereqTalent0')
  final int prereqTalent0;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentPrereqTalent1,
    table: 'foxy.dbc_talent',
    column: 'ID',
  )
  @FoxyFullField('PrereqTalent1')
  final int prereqTalent1;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentPrereqTalent2,
    table: 'foxy.dbc_talent',
    column: 'ID',
  )
  @FoxyFullField('PrereqTalent2')
  final int prereqTalent2;

  @FoxyFullField('PrereqRank0')
  final int prereqRank0;

  @FoxyFullField('PrereqRank1')
  final int prereqRank1;

  @FoxyFullField('PrereqRank2')
  final int prereqRank2;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataTalentFlags,
    values: TalentConstants.talentAddToSpellBookOptions,
  )
  @FoxyFullField('Flags')
  final int flags;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataTalentRequiredSpellId,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('RequiredSpellID')
  final int requiredSpellId;

  @FoxyFullField('CategoryMask0')
  final int categoryMask0;

  @FoxyFullField('CategoryMask1')
  final int categoryMask1;

  const TalentEntity({
    this.id = 0,
    this.tabId = 0,
    this.tierId = 0,
    this.columnIndex = 0,
    this.spellRank0 = 0,
    this.spellRank1 = 0,
    this.spellRank2 = 0,
    this.spellRank3 = 0,
    this.spellRank4 = 0,
    this.spellRank5 = 0,
    this.spellRank6 = 0,
    this.spellRank7 = 0,
    this.spellRank8 = 0,
    this.prereqTalent0 = 0,
    this.prereqTalent1 = 0,
    this.prereqTalent2 = 0,
    this.prereqRank0 = 0,
    this.prereqRank1 = 0,
    this.prereqRank2 = 0,
    this.flags = 0,
    this.requiredSpellId = 0,
    this.categoryMask0 = 0,
    this.categoryMask1 = 0,
  });

  factory TalentEntity.fromJson(Map<String, dynamic> json) =>
      _TalentEntityMixin.fromJson(json);
}

extension BriefTalentEntityDisplay on BriefTalentEntity {
  String get displaySpellDescription => spellDescriptionZhCN.isNotEmpty
      ? spellDescriptionZhCN
      : spellDescriptionEnUS;

  String get displaySpellName =>
      spellNameZhCN.isNotEmpty ? spellNameZhCN : spellNameEnUS;

  String get displayTabName =>
      tabNameZhCN.isNotEmpty ? tabNameZhCN : tabNameEnUS;
}
