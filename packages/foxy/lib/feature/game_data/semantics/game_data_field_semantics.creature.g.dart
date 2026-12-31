// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_data_field_semantics.dart';

const _creatureSemantics = <String, Map<String, ColumnSemantics>>{
  'creature': {
    'CreateObject': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureCreateObject),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
    ),
    'MovementType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureMovementType),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsMovementTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsMovementTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsMovementTypeOptionsValue2,
        ),
      },
    ),
    'areaId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAreaId),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
    'curhealth': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureCurHealth),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataCreatureCreatureCurHealthSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureCurHealthDescription,
      ),
    ),
    'curmana': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureCurMana),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataCreatureCreatureCurManaSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureCurManaDescription,
      ),
    ),
    'dynamicflags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureDynamicFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue128,
          ),
        ),
      ],
    ),
    'equipment_id': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureEquipmentId),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId.metadataCreatureCreatureEquipmentIdSpecialValues,
        ),
        0: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureUnarmed),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureEquipmentIdDescription,
      ),
    ),
    'id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuCreatureTemplateTitle),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'map': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureMapId),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
    'npcflag': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureNpcFlag),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue2,
          ),
        ),
        ColumnFlag(value: 4, label: FoxyMessage.literal('UNK1')),
        ColumnFlag(value: 8, label: FoxyMessage.literal('UNK2')),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagSpellClick,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue67108864,
          ),
        ),
      ],
    ),
    'orientation': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureOrientation),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureOrientationDescription,
      ),
    ),
    'phaseMask': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreaturePhaseMask),
      specialValues: {
        1: FoxyMessage.of(
          FoxyMessageId.metadataCreatureCreaturePhaseMaskSpecialValues,
        ),
        65535: FoxyMessage.of(
          FoxyMessageId.metadataCreatureCreatureVisibleInAllPhases,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreaturePhaseMaskDescription,
      ),
    ),
    'spawnMask': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureSpawnMask),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameConditionValuesConditionSpawnMaskFlagsValue8,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureSpawnMaskDescription,
      ),
    ),
    'spawntimesecs': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureSpawnTimeSecs,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureSpawnTimeSecsDescription,
      ),
    ),
    'unit_flags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureUnitFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue32,
          ),
        ),
        ColumnFlag(value: 64, label: FoxyMessage.literal('UNK_6')),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue2048,
          ),
        ),
        ColumnFlag(value: 4096, label: FoxyMessage.literal('PVP')),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue134217728,
          ),
        ),
        ColumnFlag(value: 268435456, label: FoxyMessage.literal('UNK_28')),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue2147483648,
          ),
        ),
      ],
    ),
    'wander_distance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureWanderDistance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureWanderDistanceDescription,
      ),
    ),
    'zoneId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuAreaTableTitle),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
  },
  'creature_addon': {
    'emote': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAddonEmote),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'guid': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuCreatureTitle),
      reference: ColumnReference(table: 'creature', column: 'guid'),
    ),
    'mount': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAddonMount),
      reference: ColumnReference(
        table: 'foxy.dbc_creature_display_info',
        column: 'ID',
      ),
    ),
    'path_id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAddonPathId),
      reference: ColumnReference(table: 'waypoint_data', column: 'id'),
    ),
    'visibilityDistanceType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureAddonVisibilityDistanceType,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue5,
        ),
      },
    ),
  },
  'creature_default_trainer': {
    'CreatureId': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDefaultTrainerCreatureId,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'TrainerId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuTrainerTitle),
      reference: ColumnReference(table: 'trainer', column: 'Id'),
    ),
  },
  'creature_equip_template': {
    'CreatureID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDefaultTrainerCreatureId,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'ItemID1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureEquipTemplateItemID1,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureEquipTemplateItemID2,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureEquipTemplateItemID3,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
  },
  'creature_formations': {
    'angle': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationAngle,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationAngleDescription,
      ),
    ),
    'dist': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationDist,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationDistDescription,
      ),
    ),
    'groupAI': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationGroupAI,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFormationOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFormationOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFormationOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFormationOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFormationOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFormationOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFormationOptionsValue512,
          ),
        ),
      ],
    ),
    'leaderGUID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationLeaderGuid,
      ),
      reference: ColumnReference(table: 'creature', column: 'guid'),
    ),
    'memberGUID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationMemberGuid,
      ),
      reference: ColumnReference(table: 'creature', column: 'guid'),
    ),
    'point_1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationPoint1,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataCreatureCreatureFormationPoint1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationPoint1Description,
      ),
    ),
    'point_2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationPoint2,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataCreatureCreatureFormationPoint1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureFormationPoint2Description,
      ),
    ),
  },
  'creature_immunities': {
    'Auras': ColumnSemantics.enumList(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureImmunityAuras,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue82,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue15,
        ),
        16: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDive),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue17,
        ),
        18: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInvisible),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPreventionTypeOptionsValue2,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue64,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue19,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue72,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue108,
        ),
        109: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue109,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue110,
        ),
        111: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue111,
        ),
        112: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue112,
        ),
        113: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue113,
        ),
        114: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue114,
        ),
        115: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue115,
        ),
        116: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue116,
        ),
        117: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue117,
        ),
        118: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue118,
        ),
        119: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue119,
        ),
        120: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue120,
        ),
        121: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue121,
        ),
        122: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue122,
        ),
        123: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue123,
        ),
        124: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue124,
        ),
        125: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue125,
        ),
        126: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue126,
        ),
        127: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue127,
        ),
        128: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue128,
        ),
        129: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue129,
        ),
        130: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue130,
        ),
        131: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue131,
        ),
        132: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue132,
        ),
        133: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue133,
        ),
        134: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue134,
        ),
        135: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue135,
        ),
        136: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue136,
        ),
        137: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue137,
        ),
        138: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue138,
        ),
        139: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue139,
        ),
        140: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue140,
        ),
        141: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue141,
        ),
        142: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue142,
        ),
        143: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue143,
        ),
        144: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue144,
        ),
        145: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue145,
        ),
        146: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue146,
        ),
        147: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue147,
        ),
        148: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue148,
        ),
        149: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue149,
        ),
        150: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue150,
        ),
        151: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue151,
        ),
        152: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue152,
        ),
        153: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue153,
        ),
        154: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue154,
        ),
        155: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue155,
        ),
        156: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue156,
        ),
        157: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue157,
        ),
        158: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue158,
        ),
        159: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue159,
        ),
        160: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue160,
        ),
        161: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue161,
        ),
        162: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue62,
        ),
        163: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue163,
        ),
        164: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue164,
        ),
        165: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue165,
        ),
        166: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue166,
        ),
        167: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue167,
        ),
        168: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue168,
        ),
        169: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue169,
        ),
        170: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue170,
        ),
        171: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue171,
        ),
        172: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue172,
        ),
        173: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue173,
        ),
        174: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue174,
        ),
        175: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue175,
        ),
        176: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue176,
        ),
        177: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue177,
        ),
        178: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue178,
        ),
        179: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue179,
        ),
        180: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue180,
        ),
        181: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue181,
        ),
        182: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue182,
        ),
        183: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue183,
        ),
        184: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue184,
        ),
        185: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue185,
        ),
        186: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue186,
        ),
        187: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue187,
        ),
        188: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue188,
        ),
        189: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue189,
        ),
        190: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue190,
        ),
        191: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue191,
        ),
        192: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue192,
        ),
        193: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue193,
        ),
        194: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue194,
        ),
        195: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue195,
        ),
        196: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue196,
        ),
        197: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue197,
        ),
        198: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue198,
        ),
        199: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue199,
        ),
        200: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue200,
        ),
        201: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue201,
        ),
        202: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue202,
        ),
        203: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue203,
        ),
        204: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue204,
        ),
        205: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue205,
        ),
        206: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue206,
        ),
        207: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue207,
        ),
        208: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue208,
        ),
        209: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue209,
        ),
        210: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue210,
        ),
        211: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue211,
        ),
        212: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue212,
        ),
        213: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue213,
        ),
        214: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue214,
        ),
        215: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue215,
        ),
        216: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue216,
        ),
        217: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue217,
        ),
        218: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue140,
        ),
        219: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue219,
        ),
        220: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue220,
        ),
        221: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue221,
        ),
        222: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue222,
        ),
        223: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue223,
        ),
        224: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue224,
        ),
        225: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue225,
        ),
        226: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue226,
        ),
        227: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue227,
        ),
        228: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue17,
        ),
        229: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue229,
        ),
        230: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue230,
        ),
        231: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue142,
        ),
        232: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue232,
        ),
        233: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue233,
        ),
        234: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue234,
        ),
        235: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue235,
        ),
        236: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue236,
        ),
        237: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue237,
        ),
        238: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue238,
        ),
        239: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue239,
        ),
        240: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue240,
        ),
        241: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue241,
        ),
        242: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue242,
        ),
        243: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue243,
        ),
        244: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue244,
        ),
        245: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue245,
        ),
        246: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue246,
        ),
        247: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue247,
        ),
        248: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue248,
        ),
        249: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue249,
        ),
        250: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue250,
        ),
        251: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue251,
        ),
        252: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue252,
        ),
        253: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue253,
        ),
        254: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue254,
        ),
        255: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue255,
        ),
        256: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue256,
        ),
        257: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue257,
        ),
        258: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue258,
        ),
        259: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue259,
        ),
        260: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue260,
        ),
        261: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue261,
        ),
        262: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue262,
        ),
        263: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue263,
        ),
        264: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue264,
        ),
        265: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue265,
        ),
        266: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue266,
        ),
        267: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue267,
        ),
        268: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue268,
        ),
        269: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue269,
        ),
        270: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue270,
        ),
        271: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue271,
        ),
        272: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue272,
        ),
        273: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue273,
        ),
        274: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue274,
        ),
        275: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue275,
        ),
        276: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue276,
        ),
        277: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue277,
        ),
        278: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue278,
        ),
        279: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue279,
        ),
        280: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue280,
        ),
        281: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue281,
        ),
        282: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue282,
        ),
        283: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue283,
        ),
        284: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue284,
        ),
        285: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue285,
        ),
        286: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue286,
        ),
        287: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue287,
        ),
        288: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue288,
        ),
        289: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue289,
        ),
        290: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue290,
        ),
        291: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue291,
        ),
        292: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue292,
        ),
        293: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue293,
        ),
        294: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue294,
        ),
        295: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue295,
        ),
        296: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue296,
        ),
        297: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue297,
        ),
        298: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue298,
        ),
        299: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue299,
        ),
        300: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue81,
        ),
        301: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue301,
        ),
        302: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue302,
        ),
        303: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue303,
        ),
        304: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue304,
        ),
        305: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue305,
        ),
        306: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue306,
        ),
        307: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue307,
        ),
        308: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue308,
        ),
        309: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue309,
        ),
        310: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue310,
        ),
        311: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue311,
        ),
        312: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue312,
        ),
        313: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue313,
        ),
        314: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue314,
        ),
        315: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue315,
        ),
        316: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue316,
        ),
      },
    ),
    'DispelTypeMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureImmunityDispelTypeMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsMagic),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsCurse),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsDiseases),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsPoison),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsDive),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsInvisible),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsAll),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsSpecialNpc),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsInfuriating),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsZgCoins),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsOldVersionNotUsed,
          ),
        ),
      ],
    ),
    'Effects': ColumnSemantics.enumList(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureImmunityEffects,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue5),
        6: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue6),
        7: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue7),
        8: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue8),
        9: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue9),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue35,
        ),
        36: FoxyMessage.of(FoxyMessageId.gameSpellEnumsLearnSpellTriggerValue6),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue47,
        ),
        48: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDive),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue62,
        ),
        63: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellModOpOptionsValue2),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue99,
        ),
        100: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDrunk),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue108,
        ),
        109: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue109,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue110,
        ),
        111: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue111,
        ),
        112: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue112,
        ),
        113: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue113,
        ),
        114: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue114,
        ),
        115: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue115,
        ),
        116: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue116,
        ),
        117: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue117,
        ),
        118: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue118,
        ),
        119: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue119,
        ),
        120: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue120,
        ),
        121: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue121,
        ),
        122: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue122,
        ),
        123: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue123,
        ),
        124: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue124,
        ),
        125: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue125,
        ),
        126: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue126,
        ),
        127: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue127,
        ),
        128: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue128,
        ),
        129: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue129,
        ),
        130: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue130,
        ),
        131: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue131,
        ),
        132: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue132,
        ),
        133: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue133,
        ),
        134: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue134,
        ),
        135: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue135,
        ),
        136: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue136,
        ),
        137: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue137,
        ),
        138: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue138,
        ),
        139: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue139,
        ),
        140: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue140,
        ),
        141: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue141,
        ),
        142: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue142,
        ),
        143: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue143,
        ),
        144: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue144,
        ),
        145: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue145,
        ),
        146: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue146,
        ),
        147: FoxyMessage.of(FoxyMessageId.gameSpellEnumsMissionFailed),
        148: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue148,
        ),
        149: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue149,
        ),
        150: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue150,
        ),
        151: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue151,
        ),
        152: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue152,
        ),
        153: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue153,
        ),
        154: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue154,
        ),
        155: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue155,
        ),
        156: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue156,
        ),
        157: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue157,
        ),
        158: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue158,
        ),
        159: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue159,
        ),
        160: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue160,
        ),
        161: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue161,
        ),
        162: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue162,
        ),
        163: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue163,
        ),
        164: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue164,
        ),
      },
    ),
    'MechanicsMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureImmunityMechanicsMask,
      ),
      flags: [
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameCreatureFlagsSleep),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsMechanicImmuneMaskOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue2147483648,
          ),
        ),
        ColumnFlag(
          value: 4294967296,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue4294967296,
          ),
        ),
        ColumnFlag(
          value: 8589934592,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue8589934592,
          ),
        ),
        ColumnFlag(
          value: 17179869184,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue17179869184,
          ),
        ),
        ColumnFlag(
          value: 34359738368,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue34359738368,
          ),
        ),
        ColumnFlag(
          value: 68719476736,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsMechanicImmuneMaskOptionsValue68719476736,
          ),
        ),
      ],
    ),
    'SchoolMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureImmunitySchoolMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsPhysical),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsHoly),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFire),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsNature),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFrost),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsShadow),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsArcane),
        ),
      ],
    ),
  },
  'creature_model_info': {
    'DisplayID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureModelInfoDisplayId,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_creature_display_info',
        column: 'ID',
      ),
    ),
    'DisplayID_Other_Gender': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureModelInfoDisplayIdOtherGender,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_creature_display_info',
        column: 'ID',
      ),
    ),
    'Gender': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureModelInfoGender,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameSpellEnumsMen),
        1: FoxyMessage.of(FoxyMessageId.gameSpellEnumsFemale),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAreaGenderOptionsValue2,
        ),
      },
    ),
  },
  'creature_movement_override': {
    'Chase': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideChase,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureGroundMovementOptionsValue1,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureChaseMovementOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureChaseMovementOptionsValue2,
        ),
      },
    ),
    'Flight': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideFlight,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFlightMovementOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFlightMovementOptionsValue2,
        ),
      },
    ),
    'Ground': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideGround,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureGroundMovementOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureGroundMovementOptionsValue2,
        ),
      },
    ),
    'Random': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideRandom,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureRandomMovementOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureRandomMovementOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureRandomMovementOptionsValue2,
        ),
      },
    ),
    'Rooted': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideRooted,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
    ),
    'SpawnId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuCreatureTitle),
      reference: ColumnReference(table: 'creature', column: 'guid'),
    ),
    'Swim': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideSwim,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
    ),
  },
  'creature_onkill_reputation': {
    'IsTeamAward1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureOnKillReputationIsTeamAward1,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureOnKillReputationIsTeamAward1Description,
      ),
    ),
    'IsTeamAward2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureOnKillReputationIsTeamAward2,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureOnKillReputationIsTeamAward2Description,
      ),
    ),
    'MaxStanding1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureOnKillReputationMaxStanding1,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksHated),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksHostile),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksUnfriendly),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksNeutral),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksFriendly),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksHonored),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksRevered),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksExalted),
      },
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureOnKillReputationMaxStanding1Description,
      ),
    ),
    'MaxStanding2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureOnKillReputationMaxStanding2,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksHated),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksHostile),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksUnfriendly),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksNeutral),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksFriendly),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksHonored),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksRevered),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksExalted),
      },
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureOnKillReputationMaxStanding2Description,
      ),
    ),
    'RewOnKillRepFaction1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureOnKillReputationRewOnKillRepFaction1,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RewOnKillRepFaction2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureOnKillReputationRewOnKillRepFaction2,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'TeamDependent': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureOnKillReputationTeamDependent,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureOnKillReputationTeamDependentDescription,
      ),
    ),
    'creature_id': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDefaultTrainerCreatureId,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
  },
  'creature_questitem': {
    'CreatureEntry': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDefaultTrainerCreatureId,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'ItemId': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureQuestItemItemId,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
  },
  'creature_template': {
    'AIName': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateAiName,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateAiNameDescription,
      ),
    ),
    'ArmorModifier': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateArmorModifier,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateArmorModifierDescription,
      ),
    ),
    'BaseAttackTime': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateBaseAttackTime,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateBaseAttackTimeDescription,
      ),
    ),
    'BaseVariance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateBaseVariance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateBaseVarianceDescription,
      ),
    ),
    'CreatureImmunitiesId': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateCreatureImmunitiesId,
      ),
      reference: ColumnReference(table: 'creature_immunities', column: 'ID'),
    ),
    'DamageModifier': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateDamageModifier,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateDamageModifierDescription,
      ),
    ),
    'ExperienceModifier': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateExperienceModifier,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureTemplateExperienceModifierDescription,
      ),
    ),
    'HealthModifier': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateHealthModifier,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateHealthModifierDescription,
      ),
    ),
    'HoverHeight': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateHoverHeight,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateHoverHeightDescription,
      ),
    ),
    'IconName': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateIconName,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateIconNameDescription,
      ),
    ),
    'KillCredit1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateKillCredit1,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateKillCredit1Description,
      ),
    ),
    'KillCredit2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateKillCredit1,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateKillCredit1Description,
      ),
    ),
    'ManaModifier': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateManaModifier,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateManaModifierDescription,
      ),
    ),
    'MovementType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateMovementType,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsMovementTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsMovementTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsMovementTypeOptionsValue2,
        ),
      },
    ),
    'PetSpellDataId': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplatePetSpellDataId,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_creature_spell_data',
        column: 'ID',
      ),
    ),
    'RacialLeader': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateRacialLeader,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
    ),
    'RangeAttackTime': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateRangeAttackTime,
      ),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureTemplateRangeAttackTimeDescription,
      ),
    ),
    'RangeVariance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateRangeVariance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateRangeVarianceDescription,
      ),
    ),
    'RegenHealth': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateRegenHealth,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
    ),
    'ScriptName': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateScriptName,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateScriptNameDescription,
      ),
    ),
    'VehicleId': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateVehicleId,
      ),
      reference: ColumnReference(table: 'foxy.dbc_vehicle', column: 'ID'),
    ),
    'VerifiedBuild': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateVerifiedBuild,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateVerifiedBuildDescription,
      ),
    ),
    'detection_range': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateDetectionRange,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateDetectionRangeDescription,
      ),
    ),
    'difficulty_entry_1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateDifficultyEntry1,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureTemplateDifficultyEntry1Description,
      ),
    ),
    'difficulty_entry_2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateDifficultyEntry2,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureTemplateDifficultyEntry2Description,
      ),
    ),
    'difficulty_entry_3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateDifficultyEntry3,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataCreatureCreatureTemplateDifficultyEntry3Description,
      ),
    ),
    'dmgschool': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateDamageSchool,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsPhysical),
        1: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsHoly),
        2: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFire),
        3: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsNature),
        4: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFrost),
        5: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsShadow),
        6: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsArcane),
      },
    ),
    'dynamicflags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureDynamicFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsDynamicFlagOptionsValue128,
          ),
        ),
      ],
    ),
    'exp': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureTemplateExp),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsExpansionOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsExpansionOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsExpansionOptionsValue2,
        ),
      },
    ),
    'faction': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuDbcFactionTemplateTitle),
      reference: ColumnReference(
        table: 'foxy.dbc_faction_template',
        column: 'ID',
      ),
    ),
    'family': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateFamily,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue12,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue17,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue21,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue35,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFamilyOptionsValue46,
        ),
      },
    ),
    'flags_extra': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateFlagsExtra,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsFlagsExtraOptionsValue2147483648,
          ),
        ),
      ],
    ),
    'gossip_menu_id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGossipMenuTitle),
      reference: ColumnReference(table: 'gossip_menu', column: 'MenuID'),
    ),
    'lootid': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateLootId,
      ),
      reference: ColumnReference(
        table: 'creature_loot_template',
        column: 'Entry',
      ),
    ),
    'maxgold': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateMaxGold,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateMaxGoldDescription,
      ),
    ),
    'mingold': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateMinGold,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateMinGoldDescription,
      ),
    ),
    'movementId': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateMovementId,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_creature_movement_info',
        column: 'ID',
      ),
    ),
    'npcflag': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureNpcFlag),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue2,
          ),
        ),
        ColumnFlag(value: 4, label: FoxyMessage.literal('UNK1')),
        ColumnFlag(value: 8, label: FoxyMessage.literal('UNK2')),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagSpellClick,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsNpcFlagOptionsValue67108864,
          ),
        ),
      ],
    ),
    'pickpocketloot': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplatePickpocketLoot,
      ),
      reference: ColumnReference(
        table: 'pickpocketing_loot_template',
        column: 'Entry',
      ),
    ),
    'rank': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureTemplateRank),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameCreatureEnumsRankOptionsValue0),
        1: FoxyMessage.of(FoxyMessageId.gameCreatureEnumsRankOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameCreatureEnumsRankOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameCreatureEnumsRankOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameCreatureEnumsRankOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameCreatureEnumsRankOptionsValue5),
      },
    ),
    'skinloot': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateSkinLoot,
      ),
      reference: ColumnReference(
        table: 'skinning_loot_template',
        column: 'Entry',
      ),
    ),
    'speed_flight': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateSpeedFlight,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateSpeedFlightDescription,
      ),
    ),
    'speed_run': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateSpeedRun,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateSpeedRunDescription,
      ),
    ),
    'speed_swim': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateSpeedSwim,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateSpeedSwimDescription,
      ),
    ),
    'speed_walk': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateSpeedWalk,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateSpeedWalkDescription,
      ),
    ),
    'type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureTemplateType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue5,
        ),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        7: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureTypeOptionsValue13,
        ),
      },
    ),
    'type_flags': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateTypeFlags,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsCreatureTypeFlagOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsCreatureTypeFlagOptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsCreatureTypeFlagOptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsCreatureTypeFlagOptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsCreatureTypeFlagOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameCreatureFlagsCreatureTypeFlagOptionsValue2147483648,
          ),
        ),
      ],
    ),
    'unit_class': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateUnitClass,
      ),
      values: {
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
      },
    ),
    'unit_flags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureUnitFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue32,
          ),
        ),
        ColumnFlag(value: 64, label: FoxyMessage.literal('UNK_6')),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue2048,
          ),
        ),
        ColumnFlag(value: 4096, label: FoxyMessage.literal('PVP')),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue134217728,
          ),
        ),
        ColumnFlag(value: 268435456, label: FoxyMessage.literal('UNK_28')),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlagOptionsValue2147483648,
          ),
        ),
      ],
    ),
    'unit_flags2': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateUnitFlags2,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue32768,
          ),
        ),
        ColumnFlag(value: 65536, label: FoxyMessage.literal('UNK2')),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsUnitFlag2OptionsValue16777216,
          ),
        ),
      ],
    ),
  },
  'creature_template_addon': {
    'emote': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAddonEmote),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuCreatureTemplateTitle),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'mount': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAddonMount),
      reference: ColumnReference(
        table: 'foxy.dbc_creature_display_info',
        column: 'ID',
      ),
    ),
    'path_id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAddonPathId),
      reference: ColumnReference(table: 'waypoint_data', column: 'id'),
    ),
    'visibilityDistanceType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureAddonVisibilityDistanceType,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsVisibilityDistanceTypeOptionsValue5,
        ),
      },
    ),
  },
  'creature_template_model': {
    'CreatureDisplayID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateModelCreatureDisplayID,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_creature_display_info',
        column: 'ID',
      ),
    ),
    'CreatureID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuCreatureTemplateTitle),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
  },
  'creature_template_movement': {
    'Chase': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideChase,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureGroundMovementOptionsValue1,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureChaseMovementOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureChaseMovementOptionsValue2,
        ),
      },
    ),
    'CreatureId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuCreatureTemplateTitle),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'Flight': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideFlight,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFlightMovementOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureFlightMovementOptionsValue2,
        ),
      },
    ),
    'Ground': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideGround,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureGroundMovementOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureGroundMovementOptionsValue2,
        ),
      },
    ),
    'Random': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideRandom,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureRandomMovementOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureRandomMovementOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameCreatureEnumsCreatureRandomMovementOptionsValue2,
        ),
      },
    ),
    'Rooted': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideRooted,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
    ),
    'Swim': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureMovementOverrideSwim,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
    ),
  },
  'creature_template_resistance': {
    'CreatureID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDefaultTrainerCreatureId,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'School': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateResistanceSchool,
      ),
      values: {
        1: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsHoly),
        2: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFire),
        3: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsNature),
        4: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFrost),
        5: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsShadow),
        6: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsArcane),
      },
    ),
  },
  'creature_template_spell': {
    'CreatureID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDefaultTrainerCreatureId,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'Spell': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
  'creature_text': {
    'BroadcastTextId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuBroadcastTextTitle),
      reference: ColumnReference(table: 'broadcast_text', column: 'ID'),
    ),
    'CreatureID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDefaultTrainerCreatureId,
      ),
      reference: ColumnReference(table: 'creature_template', column: 'entry'),
    ),
    'Duration': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureTextDuration),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTextDurationDescription,
      ),
    ),
    'Emote': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureAddonEmote),
      reference: ColumnReference(table: 'foxy.dbc_emotes', column: 'ID'),
    ),
    'Language': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureTextLanguage),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue3,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue14,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue33,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameGossipMenuOptionOptionsNpcTextLanguagesValue38,
        ),
      },
    ),
    'Probability': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTextProbability,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTextProbabilityDescription,
      ),
    ),
    'Text': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureTextText),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTextTextDescription,
      ),
    ),
    'TextRange': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTextTextRange,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameCreatureTextTextRangesValue0),
        1: FoxyMessage.of(FoxyMessageId.gameCreatureTextTextRangesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameCreatureTextTextRangesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameCreatureTextTextRangesValue3),
        4: FoxyMessage.of(FoxyMessageId.gameCreatureTextTextRangesValue4),
      },
    ),
    'Type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureTextType),
      values: {
        12: FoxyMessage.of(FoxyMessageId.gameCreatureTextChatTypesValue12),
        13: FoxyMessage.of(FoxyMessageId.gameCreatureTextChatTypesValue13),
        14: FoxyMessage.of(FoxyMessageId.gameCreatureTextChatTypesValue14),
        15: FoxyMessage.of(FoxyMessageId.gameCreatureTextChatTypesValue15),
        16: FoxyMessage.of(FoxyMessageId.gameCreatureTextChatTypesValue16),
        41: FoxyMessage.of(FoxyMessageId.gameCreatureTextChatTypesValue41),
        42: FoxyMessage.of(FoxyMessageId.gameCreatureTextChatTypesValue42),
      },
    ),
  },
  'foxy.dbc_creature_display_info': {
    'ModelID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureDisplayInfoModelId,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_creature_model_data',
        column: 'ID',
      ),
    ),
  },
  'foxy.dbc_creature_spell_data': {
    'Spells0': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureSpellDataSpells0,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'Spells1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureSpellDataSpells1,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'Spells2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureSpellDataSpells2,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'Spells3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureSpellDataSpells3,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
  'npc_vendor': {
    'ExtendedCost': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcVendorExtendedCost,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_item_extended_cost',
        column: 'ID',
      ),
    ),
    'incrtime': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureNpcVendorIncrtime),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcVendorIncrtimeDescription,
      ),
    ),
    'item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureNpcVendorItem),
      dependsOn: ['item'],
      branches: NpcVendorFieldSemantics.item,
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcVendorItemDescription,
      ),
    ),
    'maxcount': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureNpcVendorMaxcount),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataCreatureNpcVendorMaxcountSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcVendorMaxcountDescription,
      ),
    ),
    'slot': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureNpcVendorSlot),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataCreatureNpcVendorSlotSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcVendorSlotDescription,
      ),
    ),
  },
  'trainer': {
    'Requirement': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureTrainerRequirement),
      dependsOn: ['Type', 'Requirement'],
      branches: TrainerFieldSemantics.requirement,
    ),
    'Type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureTrainerType),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameTrainerOptionsTrainerTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameTrainerOptionsTrainerTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameTrainerOptionsTrainerTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameTrainerOptionsTrainerTypeOptionsValue3,
        ),
      },
    ),
  },
  'trainer_spell': {
    'MoneyCost': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureNpcTrainerMoneyCost),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcTrainerMoneyCostDescription,
      ),
    ),
    'ReqAbility1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcTrainerReqAbility1,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'ReqAbility2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcTrainerReqAbility2,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'ReqAbility3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcTrainerReqAbility3,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'ReqSkillLine': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcTrainerReqSkillLine,
      ),
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
    'SpellId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'TrainerId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuTrainerTitle),
      reference: ColumnReference(table: 'trainer', column: 'Id'),
    ),
  },
  'waypoint_data': {
    'action_chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureWaypointDataPointActionChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureWaypointDataPointActionChanceDescription,
      ),
    ),
    'delay': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureWaypointDataPointDelay,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataCreatureWaypointDataPointDelaySpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureWaypointDataPointDelayDescription,
      ),
    ),
    'move_type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureMovementType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameWaypointOptionsMoveTypesValue0),
        1: FoxyMessage.of(FoxyMessageId.gameWaypointOptionsMoveTypesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameWaypointOptionsMoveTypesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameWaypointOptionsMoveTypesValue3),
      },
    ),
    'orientation': ColumnSemantics.text(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureOrientation),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureWaypointDataPointOrientationDescription,
      ),
    ),
    'smoothTransition': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureWaypointDataPointSmoothTransition,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
    ),
    'velocity': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureWaypointDataPointVelocity,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureWaypointDataPointVelocityDescription,
      ),
    ),
  },
};
