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
    FoxyMetadataCreatureMessages.creatureTemplateAiName,
    description: FoxyMetadataCreatureMessages.creatureTemplateAiNameDescription,
  )
  @FoxyFullField('AIName')
  final String aiName;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateArmorModifier,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateArmorModifierDescription,
  )
  @FoxyFullField('ArmorModifier')
  final double armorModifier;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateBaseAttackTime,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateBaseAttackTimeDescription,
  )
  @FoxyFullField('BaseAttackTime')
  final int baseAttackTime;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateBaseVariance,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateBaseVarianceDescription,
  )
  @FoxyFullField('BaseVariance')
  final double baseVariance;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateDamageModifier,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateDamageModifierDescription,
  )
  @FoxyFullField('DamageModifier')
  final double damageModifier;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateDifficultyEntry1,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMetadataCreatureMessages
        .creatureTemplateDifficultyEntry1Description,
  )
  @FoxyFullField('difficulty_entry_1')
  final int difficultyEntry1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateDifficultyEntry2,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMetadataCreatureMessages
        .creatureTemplateDifficultyEntry2Description,
  )
  @FoxyFullField('difficulty_entry_2')
  final int difficultyEntry2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateDifficultyEntry3,
    table: 'creature_template',
    column: 'entry',
    description: FoxyMetadataCreatureMessages
        .creatureTemplateDifficultyEntry3Description,
  )
  @FoxyFullField('difficulty_entry_3')
  final int difficultyEntry3;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateDamageSchool,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmgschool')
  final int damageSchool;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateDetectionRange,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateDetectionRangeDescription,
  )
  @FoxyFullField('detection_range')
  final double detectionRange;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateExp,
    values: CreatureEnums.expansionOptions,
  )
  @FoxyFullField('exp')
  final int exp;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateExperienceModifier,
    description: FoxyMetadataCreatureMessages
        .creatureTemplateExperienceModifierDescription,
  )
  @FoxyFullField('ExperienceModifier')
  final double experienceModifier;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.dbcFactionTemplateTitle,
    table: 'foxy.dbc_faction_template',
    column: 'ID',
  )
  @FoxyFullField('faction')
  final int faction;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateFamily,
    values: CreatureEnums.creatureFamilyOptions,
  )
  @FoxyFullField('family')
  final int family;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureTemplateFlagsExtra,
    flags: CreatureFlags.flagsExtraOptions,
  )
  @FoxyFullField('flags_extra')
  final int flagsExtra;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.gossipMenuTitle,
    table: 'gossip_menu',
    column: 'MenuID',
  )
  @FoxyFullField('gossip_menu_id')
  final int gossipMenuId;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateHealthModifier,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateHealthModifierDescription,
  )
  @FoxyFullField('HealthModifier')
  final double healthModifier;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateHoverHeight,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateHoverHeightDescription,
  )
  @FoxyFullField('HoverHeight')
  final double hoverHeight;

  @FoxyFieldMeaning.text(
    FoxyMetadataCreatureMessages.creatureTemplateIconName,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateIconNameDescription,
  )
  @FoxyFullField('IconName')
  final String iconName;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyMetadataCreatureMessages.creatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit1')
  final int killCredit1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateKillCredit1,
    table: 'creature_template',
    column: 'entry',
    description:
        FoxyMetadataCreatureMessages.creatureTemplateKillCredit1Description,
  )
  @FoxyFullField('KillCredit2')
  final int killCredit2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateLootId,
    table: 'creature_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('lootid')
  final int lootId;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateMaxGold,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateMaxGoldDescription,
  )
  @FoxyFullField('maxgold')
  final int maxGold;

  @FoxyBriefField()
  @FoxyFullField('maxlevel')
  final int maxLevel;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateManaModifier,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateManaModifierDescription,
  )
  @FoxyFullField('ManaModifier')
  final double manaModifier;

  @FoxyBriefField()
  @FoxyFullField('minlevel')
  final int minLevel;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateMinGold,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateMinGoldDescription,
  )
  @FoxyFullField('mingold')
  final int minGold;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateMovementId,
    table: 'foxy.dbc_creature_movement_info',
    column: 'ID',
  )
  @FoxyFullField('movementId')
  final int movementId;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplatePetSpellDataId,
    table: 'foxy.dbc_creature_spell_data',
    column: 'ID',
  )
  @FoxyFullField('PetSpellDataId')
  final int petSpellDataId;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplatePickpocketLoot,
    table: 'pickpocketing_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('pickpocketloot')
  final int pickpocketLoot;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateRacialLeader,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RacialLeader')
  final int racialLeader;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateRangeAttackTime,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateRangeAttackTimeDescription,
  )
  @FoxyFullField('RangeAttackTime')
  final int rangeAttackTime;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateRangeVariance,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateRangeVarianceDescription,
  )
  @FoxyFullField('RangeVariance')
  final double rangeVariance;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateRank,
    values: CreatureEnums.rankOptions,
  )
  @FoxyFullField('rank')
  final int rank;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateRegenHealth,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('RegenHealth')
  final int regenHealth;

  @FoxyFieldMeaning.text(
    FoxyMetadataCreatureMessages.creatureTemplateScriptName,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateSkinLoot,
    table: 'skinning_loot_template',
    column: 'Entry',
  )
  @FoxyFullField('skinloot')
  final int skinLoot;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateSpeedFlight,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateSpeedFlightDescription,
  )
  @FoxyFullField('speed_flight')
  final double speedFlight;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateSpeedRun,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateSpeedRunDescription,
  )
  @FoxyFullField('speed_run')
  final double speedRun;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateSpeedSwim,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateSpeedSwimDescription,
  )
  @FoxyFullField('speed_swim')
  final double speedSwim;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateSpeedWalk,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateSpeedWalkDescription,
  )
  @FoxyFullField('speed_walk')
  final double speedWalk;

  @FoxyBriefField()
  @FoxyFullField('subname')
  final String subName;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateType,
    values: CreatureEnums.creatureTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureTemplateTypeFlags,
    flags: CreatureFlags.creatureTypeFlagOptions,
  )
  @FoxyFullField('type_flags')
  final int typeFlags;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateUnitClass,
    values: CreatureEnums.unitClassOptions,
  )
  @FoxyFullField('unit_class')
  final int unitClass;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureTemplateUnitFlags2,
    flags: CreatureFlags.unitFlag2Options,
  )
  @FoxyFullField('unit_flags2')
  final int unitFlags2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateVehicleId,
    table: 'foxy.dbc_vehicle',
    column: 'ID',
  )
  @FoxyFullField('VehicleId')
  final int vehicleId;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateVerifiedBuild,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateVerifiedBuildDescription,
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureTemplateCreatureImmunitiesId,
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
