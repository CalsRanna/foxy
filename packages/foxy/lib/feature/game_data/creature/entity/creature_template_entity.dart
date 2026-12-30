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
    FoxyMetadataMessages.creatureTemplateAiName,
    description: FoxyMetadataMessages.creatureTemplateAiNameDescription,
  )
  @FoxyFullField('AIName')
  final String aiName;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateArmorModifier,
    description: FoxyMetadataMessages.creatureTemplateArmorModifierDescription,
  )
  @FoxyFullField('ArmorModifier')
  final double armorModifier;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateBaseAttackTime,
    description: FoxyMetadataMessages.creatureTemplateBaseAttackTimeDescription,
  )
  @FoxyFullField('BaseAttackTime')
  final int baseAttackTime;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateBaseVariance,
    description: FoxyMetadataMessages.creatureTemplateBaseVarianceDescription,
  )
  @FoxyFullField('BaseVariance')
  final double baseVariance;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateDamageModifier,
    description: FoxyMetadataMessages.creatureTemplateDamageModifierDescription,
  )
  @FoxyFullField('DamageModifier')
  final double damageModifier;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateDifficultyEntry1,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyMetadataMessages.creatureTemplateDifficultyEntry1Description,
  )
  @FoxyFullField('difficulty_entry_1')
  final int difficultyEntry1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateDifficultyEntry2,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyMetadataMessages.creatureTemplateDifficultyEntry2Description,
  )
  @FoxyFullField('difficulty_entry_2')
  final int difficultyEntry2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateDifficultyEntry3,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyMetadataMessages.creatureTemplateDifficultyEntry3Description,
  )
  @FoxyFullField('difficulty_entry_3')
  final int difficultyEntry3;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTemplateDamageSchool,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmgschool')
  final int damageSchool;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateDetectionRange,
    description: FoxyMetadataMessages.creatureTemplateDetectionRangeDescription,
  )
  @FoxyFullField('detection_range')
  final double detectionRange;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTemplateExp,
    values: CreatureEnums.expansionOptions,
  )
  @FoxyFullField('exp')
  final int exp;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateExperienceModifier,
    description:
        FoxyMetadataMessages.creatureTemplateExperienceModifierDescription,
  )
  @FoxyFullField('ExperienceModifier')
  final double experienceModifier;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuDbcFactionTemplateTitle,
    table: 'foxy.dbc_faction_template',
    column: 'ID',
  )
  @FoxyFullField('faction')
  final int faction;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTemplateFamily,
    values: CreatureEnums.creatureFamilyOptions,
  )
  @FoxyFullField('family')
  final int family;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureTemplateFlagsExtra,
    flags: CreatureFlags.flagsExtraOptions,
  )
  @FoxyFullField('flags_extra')
  final int flagsExtra;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuGossipMenuTitle,
    table: 'gossip_menu',
    column: 'MenuID',
  )
  @FoxyFullField('gossip_menu_id')
  final int gossipMenuId;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateHealthModifier,
    description: FoxyMetadataMessages.creatureTemplateHealthModifierDescription,
  )
  @FoxyFullField('HealthModifier')
  final double healthModifier;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateHoverHeight,
    description: FoxyMetadataMessages.creatureTemplateHoverHeightDescription,
  )
  @FoxyFullField('HoverHeight')
  final double hoverHeight;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.creatureTemplateIconName,
    description: FoxyMetadataMessages.creatureTemplateIconNameDescription,
  )
  @FoxyFullField('IconName')
  final String iconName;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMetadataMessages.creatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit1')
  final int killCredit1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMetadataMessages.creatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit2')
  final int killCredit2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateLootId,
    table: 'creature_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('lootid')
  final int lootId;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateMaxGold,
    description: FoxyMetadataMessages.creatureTemplateMaxGoldDescription,
  )
  @FoxyFullField('maxgold')
  final int maxGold;

  @FoxyBriefField()
  @FoxyFullField('maxlevel')
  final int maxLevel;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateManaModifier,
    description: FoxyMetadataMessages.creatureTemplateManaModifierDescription,
  )
  @FoxyFullField('ManaModifier')
  final double manaModifier;

  @FoxyBriefField()
  @FoxyFullField('minlevel')
  final int minLevel;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateMinGold,
    description: FoxyMetadataMessages.creatureTemplateMinGoldDescription,
  )
  @FoxyFullField('mingold')
  final int minGold;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateMovementId,
    table: 'foxy.dbc_creature_movement_info',
    column: 'ID',
  )
  @FoxyFullField('movementId')
  final int movementId;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTemplateMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplatePetSpellDataId,
    table: 'foxy.dbc_creature_spell_data',
    column: 'ID',
  )
  @FoxyFullField('PetSpellDataId')
  final int petSpellDataId;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplatePickpocketLoot,
    table: 'pickpocketing_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('pickpocketloot')
  final int pickpocketLoot;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTemplateRacialLeader,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RacialLeader')
  final int racialLeader;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateRangeAttackTime,
    description:
        FoxyMetadataMessages.creatureTemplateRangeAttackTimeDescription,
  )
  @FoxyFullField('RangeAttackTime')
  final int rangeAttackTime;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateRangeVariance,
    description: FoxyMetadataMessages.creatureTemplateRangeVarianceDescription,
  )
  @FoxyFullField('RangeVariance')
  final double rangeVariance;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTemplateRank,
    values: CreatureEnums.rankOptions,
  )
  @FoxyFullField('rank')
  final int rank;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTemplateRegenHealth,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RegenHealth')
  final int regenHealth;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.creatureTemplateScriptName,
    description: FoxyMetadataMessages.creatureTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateSkinLoot,
    table: 'skinning_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('skinloot')
  final int skinLoot;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateSpeedFlight,
    description: FoxyMetadataMessages.creatureTemplateSpeedFlightDescription,
  )
  @FoxyFullField('speed_flight')
  final double speedFlight;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateSpeedRun,
    description: FoxyMetadataMessages.creatureTemplateSpeedRunDescription,
  )
  @FoxyFullField('speed_run')
  final double speedRun;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateSpeedSwim,
    description: FoxyMetadataMessages.creatureTemplateSpeedSwimDescription,
  )
  @FoxyFullField('speed_swim')
  final double speedSwim;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateSpeedWalk,
    description: FoxyMetadataMessages.creatureTemplateSpeedWalkDescription,
  )
  @FoxyFullField('speed_walk')
  final double speedWalk;

  @FoxyBriefField()
  @FoxyFullField('subname')
  final String subName;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTemplateType,
    values: CreatureEnums.creatureTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureTemplateTypeFlags,
    flags: CreatureFlags.creatureTypeFlagOptions,
  )
  @FoxyFullField('type_flags')
  final int typeFlags;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTemplateUnitClass,
    values: CreatureEnums.unitClassOptions,
  )
  @FoxyFullField('unit_class')
  final int unitClass;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureTemplateUnitFlags2,
    flags: CreatureFlags.unitFlag2Options,
  )
  @FoxyFullField('unit_flags2')
  final int unitFlags2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateVehicleId,
    table: 'foxy.dbc_vehicle',
    column: 'ID',
  )
  @FoxyFullField('VehicleId')
  final int vehicleId;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateVerifiedBuild,
    description: FoxyMetadataMessages.creatureTemplateVerifiedBuildDescription,
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureTemplateCreatureImmunitiesId,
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
