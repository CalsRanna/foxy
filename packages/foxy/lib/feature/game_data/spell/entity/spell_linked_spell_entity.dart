import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'spell_linked_spell_entity.g.dart';

/// Spell linked spells

@FoxyBriefEntity()
@FoxyBriefField.text('effectSpellName')
@FoxyBriefField.text('effectSpellTextureFilename')
@FoxyFullEntity()
class SpellLinkedSpellEntity with _SpellLinkedSpellEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '触发法术',
    negativeMeaning: '移除光环时触发（类型 0）',
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: '触发联动效果的源法术；正数表示施放/命中时触发，负数（类型 0）表示该光环被移除时触发。',
  )
  @FoxyFullField('spell_trigger', key: true)
  final int spellTrigger;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '效果法术',
    negativeMeaning: '类型 2 表示免疫该法术，其他生效类型移除该法术的光环',
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: '联动产生的目标法术；正数表示额外施放该法术，负数表示移除对应光环（关联类型为 2 时表示免疫）。',
  )
  @FoxyFullField('spell_effect', key: true)
  final int spellEffect;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '关联类型',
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
  String get typeLabel =>
      SpellEnums.spellLinkedTypeOptions[type] ?? type.toString();
}
