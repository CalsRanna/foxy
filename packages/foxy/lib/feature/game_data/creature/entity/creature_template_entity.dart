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
    FoxyMsg.metadataCreatureTemplateAiName,
    description: FoxyMsg.metadataCreatureTemplateAiNameDescription,
  )
  @FoxyFullField('AIName')
  final String aiName;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateArmorModifier,
    description: FoxyMsg.metadataCreatureTemplateArmorModifierDescription,
  )
  @FoxyFullField('ArmorModifier')
  final double armorModifier;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateBaseAttackTime,
    description: FoxyMsg.metadataCreatureTemplateBaseAttackTimeDescription,
  )
  @FoxyFullField('BaseAttackTime')
  final int baseAttackTime;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateBaseVariance,
    description: FoxyMsg.metadataCreatureTemplateBaseVarianceDescription,
  )
  @FoxyFullField('BaseVariance')
  final double baseVariance;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateDamageModifier,
    description: FoxyMsg.metadataCreatureTemplateDamageModifierDescription,
  )
  @FoxyFullField('DamageModifier')
  final double damageModifier;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateDifficultyEntry1,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMsg.metadataCreatureTemplateDifficultyEntry1Description,
  )
  @FoxyFullField('difficulty_entry_1')
  final int difficultyEntry1;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateDifficultyEntry2,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMsg.metadataCreatureTemplateDifficultyEntry2Description,
  )
  @FoxyFullField('difficulty_entry_2')
  final int difficultyEntry2;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateDifficultyEntry3,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMsg.metadataCreatureTemplateDifficultyEntry3Description,
  )
  @FoxyFullField('difficulty_entry_3')
  final int difficultyEntry3;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureTemplateDamageSchool,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmgschool')
  final int damageSchool;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateDetectionRange,
    description: FoxyMsg.metadataCreatureTemplateDetectionRangeDescription,
  )
  @FoxyFullField('detection_range')
  final double detectionRange;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureTemplateExp,
    values: CreatureEnums.expansionOptions,
  )
  @FoxyFullField('exp')
  final int exp;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateExperienceModifier,
    description: FoxyMsg.metadataCreatureTemplateExperienceModifierDescription,
  )
  @FoxyFullField('ExperienceModifier')
  final double experienceModifier;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataMenuDbcFactionTemplateTitle,
    table: 'foxy.dbc_faction_template',
    column: 'ID',
  )
  @FoxyFullField('faction')
  final int faction;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureTemplateFamily,
    values: CreatureEnums.creatureFamilyOptions,
  )
  @FoxyFullField('family')
  final int family;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureTemplateFlagsExtra,
    flags: CreatureFlags.flagsExtraOptions,
  )
  @FoxyFullField('flags_extra')
  final int flagsExtra;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataMenuGossipMenuTitle,
    table: 'gossip_menu',
    column: 'MenuID',
  )
  @FoxyFullField('gossip_menu_id')
  final int gossipMenuId;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateHealthModifier,
    description: FoxyMsg.metadataCreatureTemplateHealthModifierDescription,
  )
  @FoxyFullField('HealthModifier')
  final double healthModifier;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateHoverHeight,
    description: FoxyMsg.metadataCreatureTemplateHoverHeightDescription,
  )
  @FoxyFullField('HoverHeight')
  final double hoverHeight;

  @FoxyFieldMeaning.text(
    FoxyMsg.metadataCreatureTemplateIconName,
    description: FoxyMsg.metadataCreatureTemplateIconNameDescription,
  )
  @FoxyFullField('IconName')
  final String iconName;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMsg.metadataCreatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit1')
  final int killCredit1;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMsg.metadataCreatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit2')
  final int killCredit2;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateLootId,
    table: 'creature_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('lootid')
  final int lootId;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateMaxGold,
    description: FoxyMsg.metadataCreatureTemplateMaxGoldDescription,
  )
  @FoxyFullField('maxgold')
  final int maxGold;

  @FoxyBriefField()
  @FoxyFullField('maxlevel')
  final int maxLevel;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateManaModifier,
    description: FoxyMsg.metadataCreatureTemplateManaModifierDescription,
  )
  @FoxyFullField('ManaModifier')
  final double manaModifier;

  @FoxyBriefField()
  @FoxyFullField('minlevel')
  final int minLevel;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateMinGold,
    description: FoxyMsg.metadataCreatureTemplateMinGoldDescription,
  )
  @FoxyFullField('mingold')
  final int minGold;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateMovementId,
    table: 'foxy.dbc_creature_movement_info',
    column: 'ID',
  )
  @FoxyFullField('movementId')
  final int movementId;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureTemplateMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplatePetSpellDataId,
    table: 'foxy.dbc_creature_spell_data',
    column: 'ID',
  )
  @FoxyFullField('PetSpellDataId')
  final int petSpellDataId;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplatePickpocketLoot,
    table: 'pickpocketing_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('pickpocketloot')
  final int pickpocketLoot;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureTemplateRacialLeader,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RacialLeader')
  final int racialLeader;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateRangeAttackTime,
    description: FoxyMsg.metadataCreatureTemplateRangeAttackTimeDescription,
  )
  @FoxyFullField('RangeAttackTime')
  final int rangeAttackTime;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateRangeVariance,
    description: FoxyMsg.metadataCreatureTemplateRangeVarianceDescription,
  )
  @FoxyFullField('RangeVariance')
  final double rangeVariance;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureTemplateRank,
    values: CreatureEnums.rankOptions,
  )
  @FoxyFullField('rank')
  final int rank;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureTemplateRegenHealth,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RegenHealth')
  final int regenHealth;

  @FoxyFieldMeaning.text(
    FoxyMsg.metadataCreatureTemplateScriptName,
    description: FoxyMsg.metadataCreatureTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateSkinLoot,
    table: 'skinning_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('skinloot')
  final int skinLoot;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateSpeedFlight,
    description: FoxyMsg.metadataCreatureTemplateSpeedFlightDescription,
  )
  @FoxyFullField('speed_flight')
  final double speedFlight;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateSpeedRun,
    description: FoxyMsg.metadataCreatureTemplateSpeedRunDescription,
  )
  @FoxyFullField('speed_run')
  final double speedRun;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateSpeedSwim,
    description: FoxyMsg.metadataCreatureTemplateSpeedSwimDescription,
  )
  @FoxyFullField('speed_swim')
  final double speedSwim;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateSpeedWalk,
    description: FoxyMsg.metadataCreatureTemplateSpeedWalkDescription,
  )
  @FoxyFullField('speed_walk')
  final double speedWalk;

  @FoxyBriefField()
  @FoxyFullField('subname')
  final String subName;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureTemplateType,
    values: CreatureEnums.creatureTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureTemplateTypeFlags,
    flags: CreatureFlags.creatureTypeFlagOptions,
  )
  @FoxyFullField('type_flags')
  final int typeFlags;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureTemplateUnitClass,
    values: CreatureEnums.unitClassOptions,
  )
  @FoxyFullField('unit_class')
  final int unitClass;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureTemplateUnitFlags2,
    flags: CreatureFlags.unitFlag2Options,
  )
  @FoxyFullField('unit_flags2')
  final int unitFlags2;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateVehicleId,
    table: 'foxy.dbc_vehicle',
    column: 'ID',
  )
  @FoxyFullField('VehicleId')
  final int vehicleId;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureTemplateVerifiedBuild,
    description: FoxyMsg.metadataCreatureTemplateVerifiedBuildDescription,
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureTemplateCreatureImmunitiesId,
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
