// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_data_field_semantics.dart';

const _lootSemantics = <String, Map<String, ColumnSemantics>>{
  'creature_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'disenchant_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'fishing_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'Entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuAreaTableTitle),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'gameobject_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'item_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'Entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataLootItemLootTemplateEntry),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'mail_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'Entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataLootMailLootTemplateEntry),
      reference: ColumnReference(table: 'foxy.dbc_mail_template', column: 'ID'),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'milling_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'Entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataLootMillingLootTemplateEntry),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'pickpocketing_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'prospecting_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'Entry': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootProspectingLootTemplateEntry,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'reference_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'skinning_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
  'spell_loot_template': {
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateChanceDescription,
      ),
    ),
    'Entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'GroupId': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupId,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataLootCreatureLootTemplateGroupIdSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateGroupIdDescription,
      ),
    ),
    'Item': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataLootCreatureLootTemplateItem),
      dependsOn: ['Reference'],
      branches: LootFieldSemantics.item,
    ),
    'LootMode': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootMode,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameCreatureFlagsLootModeFlagOptionsValue32768,
          ),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateLootModeDescription,
      ),
    ),
    'MaxCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMaxCountDescription,
      ),
    ),
    'MinCount': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCount,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateMinCountDescription,
      ),
    ),
    'QuestRequired': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequired,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateQuestRequiredDescription,
      ),
    ),
    'Reference': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuReferenceLootTemplateTitle,
      ),
      reference: ColumnReference(
        table: 'reference_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataLootCreatureLootTemplateReferenceDescription,
      ),
    ),
  },
};
