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
    FoxyDefaults.metadataCreatureTemplateAiName,
    description: FoxyDefaults.metadataCreatureTemplateAiNameDescription,
  )
  @FoxyFullField('AIName')
  final String aiName;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateArmorModifier,
    description: FoxyDefaults.metadataCreatureTemplateArmorModifierDescription,
  )
  @FoxyFullField('ArmorModifier')
  final double armorModifier;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateBaseAttackTime,
    description: FoxyDefaults.metadataCreatureTemplateBaseAttackTimeDescription,
  )
  @FoxyFullField('BaseAttackTime')
  final int baseAttackTime;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateBaseVariance,
    description: FoxyDefaults.metadataCreatureTemplateBaseVarianceDescription,
  )
  @FoxyFullField('BaseVariance')
  final double baseVariance;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateDamageModifier,
    description: FoxyDefaults.metadataCreatureTemplateDamageModifierDescription,
  )
  @FoxyFullField('DamageModifier')
  final double damageModifier;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateDifficultyEntry1,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyDefaults.metadataCreatureTemplateDifficultyEntry1Description,
  )
  @FoxyFullField('difficulty_entry_1')
  final int difficultyEntry1;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateDifficultyEntry2,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyDefaults.metadataCreatureTemplateDifficultyEntry2Description,
  )
  @FoxyFullField('difficulty_entry_2')
  final int difficultyEntry2;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateDifficultyEntry3,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyDefaults.metadataCreatureTemplateDifficultyEntry3Description,
  )
  @FoxyFullField('difficulty_entry_3')
  final int difficultyEntry3;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTemplateDamageSchool,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmgschool')
  final int damageSchool;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateDetectionRange,
    description: FoxyDefaults.metadataCreatureTemplateDetectionRangeDescription,
  )
  @FoxyFullField('detection_range')
  final double detectionRange;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTemplateExp,
    values: CreatureEnums.expansionOptions,
  )
  @FoxyFullField('exp')
  final int exp;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateExperienceModifier,
    description:
        FoxyDefaults.metadataCreatureTemplateExperienceModifierDescription,
  )
  @FoxyFullField('ExperienceModifier')
  final double experienceModifier;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuDbcFactionTemplateTitle,
    table: 'foxy.dbc_faction_template',
    column: 'ID',
  )
  @FoxyFullField('faction')
  final int faction;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTemplateFamily,
    values: CreatureEnums.creatureFamilyOptions,
  )
  @FoxyFullField('family')
  final int family;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureTemplateFlagsExtra,
    flags: CreatureFlags.flagsExtraOptions,
  )
  @FoxyFullField('flags_extra')
  final int flagsExtra;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuGossipMenuTitle,
    table: 'gossip_menu',
    column: 'MenuID',
  )
  @FoxyFullField('gossip_menu_id')
  final int gossipMenuId;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateHealthModifier,
    description: FoxyDefaults.metadataCreatureTemplateHealthModifierDescription,
  )
  @FoxyFullField('HealthModifier')
  final double healthModifier;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateHoverHeight,
    description: FoxyDefaults.metadataCreatureTemplateHoverHeightDescription,
  )
  @FoxyFullField('HoverHeight')
  final double hoverHeight;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataCreatureTemplateIconName,
    description: FoxyDefaults.metadataCreatureTemplateIconNameDescription,
  )
  @FoxyFullField('IconName')
  final String iconName;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description: FoxyDefaults.metadataCreatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit1')
  final int killCredit1;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description: FoxyDefaults.metadataCreatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit2')
  final int killCredit2;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateLootId,
    table: 'creature_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('lootid')
  final int lootId;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateMaxGold,
    description: FoxyDefaults.metadataCreatureTemplateMaxGoldDescription,
  )
  @FoxyFullField('maxgold')
  final int maxGold;

  @FoxyBriefField()
  @FoxyFullField('maxlevel')
  final int maxLevel;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateManaModifier,
    description: FoxyDefaults.metadataCreatureTemplateManaModifierDescription,
  )
  @FoxyFullField('ManaModifier')
  final double manaModifier;

  @FoxyBriefField()
  @FoxyFullField('minlevel')
  final int minLevel;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateMinGold,
    description: FoxyDefaults.metadataCreatureTemplateMinGoldDescription,
  )
  @FoxyFullField('mingold')
  final int minGold;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateMovementId,
    table: 'foxy.dbc_creature_movement_info',
    column: 'ID',
  )
  @FoxyFullField('movementId')
  final int movementId;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTemplateMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplatePetSpellDataId,
    table: 'foxy.dbc_creature_spell_data',
    column: 'ID',
  )
  @FoxyFullField('PetSpellDataId')
  final int petSpellDataId;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplatePickpocketLoot,
    table: 'pickpocketing_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('pickpocketloot')
  final int pickpocketLoot;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTemplateRacialLeader,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RacialLeader')
  final int racialLeader;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateRangeAttackTime,
    description:
        FoxyDefaults.metadataCreatureTemplateRangeAttackTimeDescription,
  )
  @FoxyFullField('RangeAttackTime')
  final int rangeAttackTime;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateRangeVariance,
    description: FoxyDefaults.metadataCreatureTemplateRangeVarianceDescription,
  )
  @FoxyFullField('RangeVariance')
  final double rangeVariance;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTemplateRank,
    values: CreatureEnums.rankOptions,
  )
  @FoxyFullField('rank')
  final int rank;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTemplateRegenHealth,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RegenHealth')
  final int regenHealth;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataCreatureTemplateScriptName,
    description: FoxyDefaults.metadataCreatureTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateSkinLoot,
    table: 'skinning_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('skinloot')
  final int skinLoot;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateSpeedFlight,
    description: FoxyDefaults.metadataCreatureTemplateSpeedFlightDescription,
  )
  @FoxyFullField('speed_flight')
  final double speedFlight;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateSpeedRun,
    description: FoxyDefaults.metadataCreatureTemplateSpeedRunDescription,
  )
  @FoxyFullField('speed_run')
  final double speedRun;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateSpeedSwim,
    description: FoxyDefaults.metadataCreatureTemplateSpeedSwimDescription,
  )
  @FoxyFullField('speed_swim')
  final double speedSwim;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateSpeedWalk,
    description: FoxyDefaults.metadataCreatureTemplateSpeedWalkDescription,
  )
  @FoxyFullField('speed_walk')
  final double speedWalk;

  @FoxyBriefField()
  @FoxyFullField('subname')
  final String subName;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTemplateType,
    values: CreatureEnums.creatureTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureTemplateTypeFlags,
    flags: CreatureFlags.creatureTypeFlagOptions,
  )
  @FoxyFullField('type_flags')
  final int typeFlags;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTemplateUnitClass,
    values: CreatureEnums.unitClassOptions,
  )
  @FoxyFullField('unit_class')
  final int unitClass;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureTemplateUnitFlags2,
    flags: CreatureFlags.unitFlag2Options,
  )
  @FoxyFullField('unit_flags2')
  final int unitFlags2;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateVehicleId,
    table: 'foxy.dbc_vehicle',
    column: 'ID',
  )
  @FoxyFullField('VehicleId')
  final int vehicleId;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateVerifiedBuild,
    description: FoxyDefaults.metadataCreatureTemplateVerifiedBuildDescription,
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureTemplateCreatureImmunitiesId,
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
