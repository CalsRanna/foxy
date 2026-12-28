import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

part 'player_create_info_spell_custom_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('spellName')
@FoxyBriefField.text('textureFilename')
@FoxyFullEntity(table: 'playercreateinfo_spell_custom')
class PlayerCreateInfoSpellCustomEntity
    with _PlayerCreateInfoSpellCustomEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSkillLineAbilityRaceMask,
    flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
  )
  @FoxyFullField('racemask', key: true)
  final int raceMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSkillLineAbilityClassMask,
    flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
  )
  @FoxyFullField('classmask', key: true)
  final int classMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuSpellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('Spell', key: true)
  final int spell;

  @FoxyBriefField()
  @FoxyFullField('Note')
  final String note;

  const PlayerCreateInfoSpellCustomEntity({
    this.raceMask = 0,
    this.classMask = 0,
    this.spell = 0,
    this.note = '',
  });

  factory PlayerCreateInfoSpellCustomEntity.fromJson(
    Map<String, dynamic> json,
  ) => _PlayerCreateInfoSpellCustomEntityMixin.fromJson(json);
}

extension BriefPlayerCreateInfoSpellCustomEntityLabel
    on BriefPlayerCreateInfoSpellCustomEntity {
  /// Matching class labels, with the raw mask as a fallback.
  String get classMaskLabel => classMaskText(FoxyTexts.chinese);

  /// Matching race labels, with the raw mask as a fallback.
  String get raceMaskLabel => raceMaskText(FoxyTexts.chinese);

  String classMaskText(FoxyTexts texts) => FlagItem.maskLabel(
    classMask,
    PlayerCreateInfoConstants.playerCreateClassMaskFlags,
    translate: texts.definition,
  );

  String raceMaskText(FoxyTexts texts) => FlagItem.maskLabel(
    raceMask,
    PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
    translate: texts.definition,
  );
}
