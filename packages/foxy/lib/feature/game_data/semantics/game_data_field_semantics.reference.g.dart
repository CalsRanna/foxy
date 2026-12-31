// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_data_field_semantics.dart';

const _referenceSemantics = <String, Map<String, ColumnSemantics>>{
  'foxy.dbc_light': {
    'ContinentID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataCreatureCreatureMapId),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
  },
  'foxy.dbc_liquid_type': {
    'SpellID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
  'foxy.dbc_lock': {
    'Index0': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockIndex0),
      dependsOn: ['Type0'],
      branches: LockFieldSemantics.index,
    ),
    'Index1': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockIndex1),
      dependsOn: ['Type1'],
      branches: LockFieldSemantics.index,
    ),
    'Index2': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockIndex2),
      dependsOn: ['Type2'],
      branches: LockFieldSemantics.index,
    ),
    'Index3': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockIndex3),
      dependsOn: ['Type3'],
      branches: LockFieldSemantics.index,
    ),
    'Index4': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockIndex4),
      dependsOn: ['Type4'],
      branches: LockFieldSemantics.index,
    ),
    'Index5': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockIndex5),
      dependsOn: ['Type5'],
      branches: LockFieldSemantics.index,
    ),
    'Index6': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockIndex6),
      dependsOn: ['Type6'],
      branches: LockFieldSemantics.index,
    ),
    'Index7': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockIndex7),
      dependsOn: ['Type7'],
      branches: LockFieldSemantics.index,
    ),
    'Skill0': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockSkill0),
      dependsOn: ['Type0', 'Index0'],
      branches: LockFieldSemantics.skill,
    ),
    'Skill1': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockSkill1),
      dependsOn: ['Type1', 'Index1'],
      branches: LockFieldSemantics.skill,
    ),
    'Skill2': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockSkill2),
      dependsOn: ['Type2', 'Index2'],
      branches: LockFieldSemantics.skill,
    ),
    'Skill3': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockSkill3),
      dependsOn: ['Type3', 'Index3'],
      branches: LockFieldSemantics.skill,
    ),
    'Skill4': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockSkill4),
      dependsOn: ['Type4', 'Index4'],
      branches: LockFieldSemantics.skill,
    ),
    'Skill5': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockSkill5),
      dependsOn: ['Type5', 'Index5'],
      branches: LockFieldSemantics.skill,
    ),
    'Skill6': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockSkill6),
      dependsOn: ['Type6', 'Index6'],
      branches: LockFieldSemantics.skill,
    ),
    'Skill7': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockSkill7),
      dependsOn: ['Type7', 'Index7'],
      branches: LockFieldSemantics.skill,
    ),
    'Type0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockType0),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameLockOptionsUnused),
        1: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue3),
      },
    ),
    'Type1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockType1),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameLockOptionsUnused),
        1: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue3),
      },
    ),
    'Type2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockType2),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameLockOptionsUnused),
        1: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue3),
      },
    ),
    'Type3': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockType3),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameLockOptionsUnused),
        1: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue3),
      },
    ),
    'Type4': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockType4),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameLockOptionsUnused),
        1: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue3),
      },
    ),
    'Type5': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockType5),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameLockOptionsUnused),
        1: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue3),
      },
    ),
    'Type6': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockType6),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameLockOptionsUnused),
        1: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue3),
      },
    ),
    'Type7': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceLockType7),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameLockOptionsUnused),
        1: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue1),
        2: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue2),
        3: FoxyMessage.of(FoxyMessageId.gameLockOptionsKeyTypesValue3),
      },
    ),
  },
  'foxy.dbc_map': {
    'AreaTableID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuAreaTableTitle),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
    'CorpseMapID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceMapInfoCorpseMapId),
      reference: ColumnReference(table: 'foxy.dbc_map', column: 'ID'),
    ),
    'ExpansionID': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataReferenceMapInfoExpansionId),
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
  },
};
