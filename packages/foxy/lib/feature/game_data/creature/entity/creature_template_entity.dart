import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeName')
@FoxyBriefField.text('localeSubName')
@FoxyFullEntity()
class CreatureTemplateEntity with _CreatureTemplateEntityMixin {
  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataCreatureTemplateAiName,
    description: FoxyConstMessages.metadataCreatureTemplateAiNameDescription,
  )
  @FoxyFullField('AIName')
  final String aiName;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateArmorModifier,
    description:
        FoxyConstMessages.metadataCreatureTemplateArmorModifierDescription,
  )
  @FoxyFullField('ArmorModifier')
  final double armorModifier;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateBaseAttackTime,
    description:
        FoxyConstMessages.metadataCreatureTemplateBaseAttackTimeDescription,
  )
  @FoxyFullField('BaseAttackTime')
  final int baseAttackTime;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateBaseVariance,
    description:
        FoxyConstMessages.metadataCreatureTemplateBaseVarianceDescription,
  )
  @FoxyFullField('BaseVariance')
  final double baseVariance;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateDamageModifier,
    description:
        FoxyConstMessages.metadataCreatureTemplateDamageModifierDescription,
  )
  @FoxyFullField('DamageModifier')
  final double damageModifier;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateDifficultyEntry1,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyConstMessages.metadataCreatureTemplateDifficultyEntry1Description,
  )
  @FoxyFullField('difficulty_entry_1')
  final int difficultyEntry1;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateDifficultyEntry2,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyConstMessages.metadataCreatureTemplateDifficultyEntry2Description,
  )
  @FoxyFullField('difficulty_entry_2')
  final int difficultyEntry2;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateDifficultyEntry3,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyConstMessages.metadataCreatureTemplateDifficultyEntry3Description,
  )
  @FoxyFullField('difficulty_entry_3')
  final int difficultyEntry3;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTemplateDamageSchool,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmgschool')
  final int damageSchool;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateDetectionRange,
    description:
        FoxyConstMessages.metadataCreatureTemplateDetectionRangeDescription,
  )
  @FoxyFullField('detection_range')
  final double detectionRange;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTemplateExp,
    values: CreatureEnums.expansionOptions,
  )
  @FoxyFullField('exp')
  final int exp;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateExperienceModifier,
    description:
        FoxyConstMessages.metadataCreatureTemplateExperienceModifierDescription,
  )
  @FoxyFullField('ExperienceModifier')
  final double experienceModifier;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuDbcFactionTemplateTitle,
    table: 'foxy.dbc_faction_template',
    column: 'ID',
  )
  @FoxyFullField('faction')
  final int faction;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTemplateFamily,
    values: CreatureEnums.creatureFamilyOptions,
  )
  @FoxyFullField('family')
  final int family;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureTemplateFlagsExtra,
    flags: CreatureFlags.flagsExtraOptions,
  )
  @FoxyFullField('flags_extra')
  final int flagsExtra;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuGossipMenuTitle,
    table: 'gossip_menu',
    column: 'MenuID',
  )
  @FoxyFullField('gossip_menu_id')
  final int gossipMenuId;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateHealthModifier,
    description:
        FoxyConstMessages.metadataCreatureTemplateHealthModifierDescription,
  )
  @FoxyFullField('HealthModifier')
  final double healthModifier;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateHoverHeight,
    description:
        FoxyConstMessages.metadataCreatureTemplateHoverHeightDescription,
  )
  @FoxyFullField('HoverHeight')
  final double hoverHeight;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataCreatureTemplateIconName,
    description: FoxyConstMessages.metadataCreatureTemplateIconNameDescription,
  )
  @FoxyFullField('IconName')
  final String iconName;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyConstMessages.metadataCreatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit1')
  final int killCredit1;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyConstMessages.metadataCreatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit2')
  final int killCredit2;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateLootId,
    table: 'creature_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('lootid')
  final int lootId;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateMaxGold,
    description: FoxyConstMessages.metadataCreatureTemplateMaxGoldDescription,
  )
  @FoxyFullField('maxgold')
  final int maxGold;

  @FoxyBriefField()
  @FoxyFullField('maxlevel')
  final int maxLevel;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateManaModifier,
    description:
        FoxyConstMessages.metadataCreatureTemplateManaModifierDescription,
  )
  @FoxyFullField('ManaModifier')
  final double manaModifier;

  @FoxyBriefField()
  @FoxyFullField('minlevel')
  final int minLevel;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateMinGold,
    description: FoxyConstMessages.metadataCreatureTemplateMinGoldDescription,
  )
  @FoxyFullField('mingold')
  final int minGold;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateMovementId,
    table: 'foxy.dbc_creature_movement_info',
    column: 'ID',
  )
  @FoxyFullField('movementId')
  final int movementId;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTemplateMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplatePetSpellDataId,
    table: 'foxy.dbc_creature_spell_data',
    column: 'ID',
  )
  @FoxyFullField('PetSpellDataId')
  final int petSpellDataId;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplatePickpocketLoot,
    table: 'pickpocketing_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('pickpocketloot')
  final int pickpocketLoot;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTemplateRacialLeader,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RacialLeader')
  final int racialLeader;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateRangeAttackTime,
    description:
        FoxyConstMessages.metadataCreatureTemplateRangeAttackTimeDescription,
  )
  @FoxyFullField('RangeAttackTime')
  final int rangeAttackTime;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateRangeVariance,
    description:
        FoxyConstMessages.metadataCreatureTemplateRangeVarianceDescription,
  )
  @FoxyFullField('RangeVariance')
  final double rangeVariance;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTemplateRank,
    values: CreatureEnums.rankOptions,
  )
  @FoxyFullField('rank')
  final int rank;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTemplateRegenHealth,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RegenHealth')
  final int regenHealth;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataCreatureTemplateScriptName,
    description:
        FoxyConstMessages.metadataCreatureTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateSkinLoot,
    table: 'skinning_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('skinloot')
  final int skinLoot;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateSpeedFlight,
    description:
        FoxyConstMessages.metadataCreatureTemplateSpeedFlightDescription,
  )
  @FoxyFullField('speed_flight')
  final double speedFlight;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateSpeedRun,
    description: FoxyConstMessages.metadataCreatureTemplateSpeedRunDescription,
  )
  @FoxyFullField('speed_run')
  final double speedRun;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateSpeedSwim,
    description: FoxyConstMessages.metadataCreatureTemplateSpeedSwimDescription,
  )
  @FoxyFullField('speed_swim')
  final double speedSwim;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateSpeedWalk,
    description: FoxyConstMessages.metadataCreatureTemplateSpeedWalkDescription,
  )
  @FoxyFullField('speed_walk')
  final double speedWalk;

  @FoxyBriefField()
  @FoxyFullField('subname')
  final String subName;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTemplateType,
    values: CreatureEnums.creatureTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureTemplateTypeFlags,
    flags: CreatureFlags.creatureTypeFlagOptions,
  )
  @FoxyFullField('type_flags')
  final int typeFlags;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTemplateUnitClass,
    values: CreatureEnums.unitClassOptions,
  )
  @FoxyFullField('unit_class')
  final int unitClass;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureTemplateUnitFlags2,
    flags: CreatureFlags.unitFlag2Options,
  )
  @FoxyFullField('unit_flags2')
  final int unitFlags2;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateVehicleId,
    table: 'foxy.dbc_vehicle',
    column: 'ID',
  )
  @FoxyFullField('VehicleId')
  final int vehicleId;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateVerifiedBuild,
    description:
        FoxyConstMessages.metadataCreatureTemplateVerifiedBuildDescription,
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureTemplateCreatureImmunitiesId,
    table: 'creature_immunities',
    column: 'ID',
  )
  @FoxyFullField('CreatureImmunitiesId')
  final int creatureImmunitiesId;

  const CreatureTemplateEntity({
    this.aiName = '',
    this.armorModifier = 1,
    this.baseAttackTime = 0,
    this.baseVariance = 1,
    this.damageModifier = 1,
    this.difficultyEntry1 = 0,
    this.difficultyEntry2 = 0,
    this.difficultyEntry3 = 0,
    this.damageSchool = 0,
    this.detectionRange = 20,
    this.dynamicFlags = 0,
    this.entry = 0,
    this.exp = 0,
    this.experienceModifier = 1,
    this.faction = 0,
    this.family = 0,
    this.flagsExtra = 0,
    this.gossipMenuId = 0,
    this.healthModifier = 1,
    this.hoverHeight = 1,
    this.iconName = '',
    this.killCredit1 = 0,
    this.killCredit2 = 0,
    this.lootId = 0,
    this.maxGold = 0,
    this.maxLevel = 1,
    this.manaModifier = 1,
    this.minLevel = 1,
    this.minGold = 0,
    this.movementId = 0,
    this.movementType = 0,
    this.name = '',
    this.npcFlag = 0,
    this.petSpellDataId = 0,
    this.pickpocketLoot = 0,
    this.racialLeader = 0,
    this.rangeAttackTime = 0,
    this.rangeVariance = 1,
    this.rank = 0,
    this.regenHealth = 1,
    this.scriptName = '',
    this.skinLoot = 0,
    this.speedFlight = 1,
    this.speedRun = 1.14286,
    this.speedSwim = 1,
    this.speedWalk = 1,
    this.subName = '',
    this.type = 0,
    this.typeFlags = 0,
    this.unitClass = 1,
    this.unitFlags = 0,
    this.unitFlags2 = 0,
    this.vehicleId = 0,
    this.verifiedBuild = 0,
    this.creatureImmunitiesId = 0,
  });

  factory CreatureTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTemplateEntityMixin.fromJson(json);
}

extension BriefCreatureTemplateEntityDisplay on BriefCreatureTemplateEntity {
  String get displayName => localeName.isNotEmpty ? localeName : name;

  String get displaySubName =>
      localeSubName.isNotEmpty ? localeSubName : subName;
}
