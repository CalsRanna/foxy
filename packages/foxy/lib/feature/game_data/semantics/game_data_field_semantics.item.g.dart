// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_data_field_semantics.dart';

const _itemSemantics = <String, Map<String, ColumnSemantics>>{
  'foxy.dbc_currency_types': {
    'CategoryID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemCurrencyTypeCategoryId),
      reference: ColumnReference(
        table: 'foxy.dbc_currency_category',
        column: 'ID',
      ),
    ),
    'ItemID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemCurrencyTypeItemId),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
  },
  'foxy.dbc_gem_properties': {
    'Enchant_ID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuSpellItemEnchantmentTitle,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'Type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemGemPropertyType),
      values: {
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsMeta),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsRed),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsYellow),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsBlue),
        6: FoxyMessage.of(
          FoxyMessageId.gameGemPropertyOptionsGemPropertyColorOptionsValue6,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameGemPropertyOptionsGemPropertyColorOptionsValue10,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameGemPropertyOptionsGemPropertyColorOptionsValue12,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameGemPropertyOptionsGemPropertyColorOptionsValue14,
        ),
      },
    ),
  },
  'foxy.dbc_glyph_properties': {
    'GlyphSlotFlags': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemGlyphPropertyGlyphSlotFlags,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gameGlyphPropertyOptionsGlyphPropertySlotTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId
              .gameGlyphPropertyOptionsGlyphPropertySlotTypeOptionsValue1,
        ),
      },
    ),
    'SpellID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellIconID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemGlyphPropertySpellIconId),
      reference: ColumnReference(table: 'foxy.dbc_spell_icon', column: 'ID'),
    ),
  },
  'foxy.dbc_item': {
    'ClassID': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemClassId),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameItemEnumsConsumable),
        1: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameItemEnumsReagent),
        6: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue6),
        7: FoxyMessage.of(FoxyMessageId.gameItemEnumsTradeGoods),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsGeneric),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue9),
        10: FoxyMessage.of(FoxyMessageId.gameItemEnumsCurrency),
        11: FoxyMessage.of(FoxyMessageId.gameItemEnumsQuiver),
        12: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue12),
        13: FoxyMessage.of(FoxyMessageId.gameItemEnumsKey),
        14: FoxyMessage.of(FoxyMessageId.gameItemEnumsPermanent),
        15: FoxyMessage.of(FoxyMessageId.gameItemEnumsMisc),
        16: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue16),
      },
    ),
    'DisplayInfoID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemDisplayInfoId),
      reference: ColumnReference(
        table: 'foxy.dbc_item_display_info',
        column: 'ID',
      ),
    ),
    'InventoryType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemInventoryType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameItemEnumsOther),
        1: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue17,
        ),
        18: FoxyMessage.of(FoxyMessageId.gameItemEnumsBag),
        19: FoxyMessage.of(FoxyMessageId.gameItemEnumsGossipOptionIconsValue8),
        20: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue23,
        ),
        24: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue6),
        25: FoxyMessage.of(FoxyMessageId.gameItemEnumsThrown),
        26: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue26,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameItemEnumsQuiver),
        28: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue28,
        ),
      },
    ),
    'Material': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemMaterial),
      values: {
        -1: FoxyMessage.of(FoxyMessageId.gameItemEnumsConsumable),
        0: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue0),
        1: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameItemEnumsMail),
        6: FoxyMessage.of(FoxyMessageId.gameItemEnumsPlate),
        7: FoxyMessage.of(FoxyMessageId.gameItemEnumsCloth),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsLeather),
      },
    ),
    'SheatheType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemSheatheType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue5),
        6: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue6),
        7: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue7),
      },
    ),
    'SubclassID': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemSubclassId),
      dependsOn: ['ClassID'],
      branches: ItemFieldSemantics.subclass,
    ),
  },
  'foxy.dbc_item_display_info': {
    'ItemVisual': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemDisplayInfoItemVisual,
      ),
      reference: ColumnReference(table: 'foxy.dbc_item_visuals', column: 'ID'),
    ),
  },
  'foxy.dbc_item_extended_cost': {
    'ArenaBracket': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemExtendedCostArenaBracket,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameItemExtendedCostArenaSlotOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameItemExtendedCostArenaSlotOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameItemExtendedCostArenaSlotOptionsValue2,
        ),
      },
    ),
    'ItemID0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemExtendedCostItemID0),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemExtendedCostItemID1),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemExtendedCostItemID2),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemExtendedCostItemID3),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemExtendedCostItemID4),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemPurchaseGroup': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemExtendedCostItemPurchaseGroup,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_item_purchase_group',
        column: 'ID',
      ),
    ),
    'RequiredArenaRating': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemExtendedCostRequiredArenaRating,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId
              .metadataItemItemExtendedCostRequiredArenaRatingSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataItemItemExtendedCostRequiredArenaRatingDescription,
      ),
    ),
  },
  'foxy.dbc_item_purchase_group': {
    'ItemID0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID0),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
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
    'ItemID4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID4),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID5),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID6': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID6),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID7': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID7),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
  },
  'foxy.dbc_item_random_properties': {
    'Enchantment0': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment0,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'Enchantment1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment1,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'Enchantment2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment2,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'Enchantment3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment3,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'Enchantment4': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment4,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
  },
  'foxy.dbc_item_random_suffix': {
    'Enchantment0': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment0,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'Enchantment1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment1,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'Enchantment2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment2,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'Enchantment3': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment3,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'Enchantment4': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemRandomPropertiesEnchantment4,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
  },
  'foxy.dbc_item_set': {
    'ItemID0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID0),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureEquipTemplateItemID1,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID10': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetItemId10),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemSetItemId10SpecialValues,
        ),
      },
    ),
    'ItemID11': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetItemId11),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemSetItemId10SpecialValues,
        ),
      },
    ),
    'ItemID12': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetItemId12),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemSetItemId10SpecialValues,
        ),
      },
    ),
    'ItemID13': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetItemId13),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemSetItemId10SpecialValues,
        ),
      },
    ),
    'ItemID14': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetItemId14),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemSetItemId10SpecialValues,
        ),
      },
    ),
    'ItemID15': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetItemId15),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemSetItemId10SpecialValues,
        ),
      },
    ),
    'ItemID16': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetItemId16),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemSetItemId10SpecialValues,
        ),
      },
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
    'ItemID4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID4),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID5),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID6': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID6),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID7': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemPurchaseGroupItemID7),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID8': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetItemId8),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ItemID9': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetItemId9),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RequiredSkill': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureNpcTrainerReqSkillLine,
      ),
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
    'SetSpellID0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetSetSpellId0),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SetSpellID1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetSetSpellId1),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SetSpellID2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetSetSpellId2),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SetSpellID3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetSetSpellId3),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SetSpellID4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetSetSpellId4),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SetSpellID5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetSetSpellId5),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SetSpellID6': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetSetSpellId6),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SetSpellID7': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemSetSetSpellId7),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
  'foxy.dbc_item_visuals': {
    'Slot0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemVisualsSlot0),
      reference: ColumnReference(
        table: 'foxy.dbc_item_visual_effects',
        column: 'ID',
      ),
    ),
    'Slot1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemVisualsSlot1),
      reference: ColumnReference(
        table: 'foxy.dbc_item_visual_effects',
        column: 'ID',
      ),
    ),
    'Slot2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemVisualsSlot2),
      reference: ColumnReference(
        table: 'foxy.dbc_item_visual_effects',
        column: 'ID',
      ),
    ),
    'Slot3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemVisualsSlot3),
      reference: ColumnReference(
        table: 'foxy.dbc_item_visual_effects',
        column: 'ID',
      ),
    ),
    'Slot4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemVisualsSlot4),
      reference: ColumnReference(
        table: 'foxy.dbc_item_visual_effects',
        column: 'ID',
      ),
    ),
  },
  'foxy.dbc_scaling_stat_distribution': {
    'StatID0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemScalingStatDistributionStatId0,
      ),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'StatID1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemScalingStatDistributionStatId1,
      ),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'StatID2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType2),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'StatID3': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType3),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'StatID4': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType4),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'StatID5': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType5),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'StatID6': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType6),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'StatID7': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType7),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'StatID8': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType8),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'StatID9': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType9),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId
              .gameScalingStatDistributionOptionsScalingStatDistributionStatOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
  },
  'item_enchantment_template': {
    'chance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemEnchantmentTemplateChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemEnchantmentTemplateChanceDescription,
      ),
    ),
    'ench': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemEnchantmentTemplateEnch,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemEnchantmentTemplateEnchDescription,
      ),
    ),
  },
  'item_template': {
    'AllowableClass': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateAllowableClass,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
        ),
      ],
    ),
    'AllowableRace': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateAllowableRace,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesHuman),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesOrc),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDwarf),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesNightElf),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTauren),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesGnome),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTroll),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesBloodElf),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDraenei),
        ),
      ],
    ),
    'ArmorDamageModifier': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateArmorDamageModifier,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateArmorDamageModifierDescription,
      ),
    ),
    'BagFamily': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateBagFamily),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameItemFlagsQuiver),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameItemFlagsAmmoPouch),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBagFamilyOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemBondingOptionsValue4,
          ),
        ),
      ],
    ),
    'BuyCount': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateBuyCount),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateBuyCountDescription,
      ),
    ),
    'BuyPrice': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateBuyPrice),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateBuyPriceDescription,
      ),
    ),
    'DisenchantID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateDisenchantId),
      reference: ColumnReference(
        table: 'disenchant_loot_template',
        column: 'Entry',
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateDisenchantIdDescription,
      ),
    ),
    'Flags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagOptionsValue2147483648,
          ),
        ),
      ],
    ),
    'FlagsExtra': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateFlagsExtra,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsHorde),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryFactionsAlliance),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsExtraOptionsValue2147483648,
          ),
        ),
      ],
    ),
    'FoodType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateFoodType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemFoodTypeOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemFoodTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemFoodTypeOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemFoodTypeOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemFoodTypeOptionsValue5),
        6: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemFoodTypeOptionsValue6),
        7: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemFoodTypeOptionsValue7),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemFoodTypeOptionsValue8),
      },
    ),
    'GemProperties': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuGemPropertyTitle),
      reference: ColumnReference(
        table: 'foxy.dbc_gem_properties',
        column: 'ID',
      ),
    ),
    'HolidayId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateHolidayId),
      reference: ColumnReference(table: 'foxy.dbc_holidays', column: 'ID'),
    ),
    'InventoryType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateInventoryType,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameItemEnumsOther),
        1: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue17,
        ),
        18: FoxyMessage.of(FoxyMessageId.gameItemEnumsBag),
        19: FoxyMessage.of(FoxyMessageId.gameItemEnumsGossipOptionIconsValue8),
        20: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue23,
        ),
        24: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue6),
        25: FoxyMessage.of(FoxyMessageId.gameItemEnumsThrown),
        26: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue26,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameItemEnumsQuiver),
        28: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemInventoryTypeOptionsValue28,
        ),
      },
    ),
    'ItemLimitCategory': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateItemLimitCategory,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_item_limit_category',
        column: 'ID',
      ),
    ),
    'LanguageID': ColumnSemantics.enumValues(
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
    'Map': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateMapId),
      dependsOn: ['Map'],
      branches: ItemFieldSemantics.mapId,
    ),
    'Material': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemMaterial),
      values: {
        -1: FoxyMessage.of(FoxyMessageId.gameItemEnumsConsumable),
        0: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue0),
        1: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemMaterialOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameItemEnumsMail),
        6: FoxyMessage.of(FoxyMessageId.gameItemEnumsPlate),
        7: FoxyMessage.of(FoxyMessageId.gameItemEnumsCloth),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsLeather),
      },
    ),
    'PageMaterial': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplatePageMaterial),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemPageMaterialOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemPageMaterialOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemPageMaterialOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemPageMaterialOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemPageMaterialOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemPageMaterialOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemPageMaterialOptionsValue7,
        ),
      },
    ),
    'PageText': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuPageTextTitle),
      reference: ColumnReference(table: 'page_text', column: 'ID'),
    ),
    'Quality': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateQuality),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameItemQuality0),
        1: FoxyMessage.of(FoxyMessageId.gameItemQuality1),
        2: FoxyMessage.of(FoxyMessageId.gameItemQuality2),
        3: FoxyMessage.of(FoxyMessageId.gameItemQuality3),
        4: FoxyMessage.of(FoxyMessageId.gameItemQuality4),
        5: FoxyMessage.of(FoxyMessageId.gameItemQuality5),
        6: FoxyMessage.of(FoxyMessageId.gameItemQuality6),
        7: FoxyMessage.of(FoxyMessageId.gameItemQuality7),
      },
    ),
    'RandomProperty': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuItemRandomPropertiesTitle,
      ),
      reference: ColumnReference(
        table: 'item_enchantment_template',
        column: 'entry',
      ),
    ),
    'RandomSuffix': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuItemRandomSuffixTitle),
      reference: ColumnReference(
        table: 'item_enchantment_template',
        column: 'entry',
      ),
    ),
    'RangedModRange': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateRangedModRange,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateRangedModRangeDescription,
      ),
    ),
    'RequiredDisenchantSkill': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateRequiredDisenchantSkill,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .metadataItemItemTemplateRequiredDisenchantSkillSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId
            .metadataItemItemTemplateRequiredDisenchantSkillDescription,
      ),
    ),
    'RequiredReputationFaction': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateRequiredReputationFaction,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'RequiredReputationRank': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateRequiredReputationRank,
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
    ),
    'RequiredSkill': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateRequiredSkill,
      ),
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
    'ScalingStatDistribution': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuScalingStatDistributionTitle,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_scaling_stat_distribution',
        column: 'ID',
      ),
    ),
    'ScalingStatValue': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateScalingStatValue,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemScalingStatValueOptionsValue8388608,
          ),
        ),
      ],
    ),
    'ScriptName': ColumnSemantics.text(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateScriptName,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateScriptNameDescription,
      ),
    ),
    'SellPrice': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSellPrice),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSellPriceSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSellPriceDescription,
      ),
    ),
    'SoundOverrideSubclass': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSoundOverrideSubclass,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .metadataItemItemTemplateSoundOverrideSubclassSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSoundOverrideSubclassDescription,
      ),
    ),
    'TotemCategory': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateTotemCategory,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_totem_category',
        column: 'ID',
      ),
    ),
    'VerifiedBuild': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateVerifiedBuild,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureTemplateVerifiedBuildDescription,
      ),
    ),
    'ammo_type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateAmmoType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsArrow),
        3: FoxyMessage.of(FoxyMessageId.gameItemEnumsBullet),
      },
    ),
    'area': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateArea),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
    'bonding': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateBonding),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemBondingOptionsValue0),
        1: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemBondingOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemBondingOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemBondingOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemBondingOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemBondingOptionsValue5),
      },
    ),
    'class': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemClassId),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameItemEnumsConsumable),
        1: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameItemEnumsReagent),
        6: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue6),
        7: FoxyMessage.of(FoxyMessageId.gameItemEnumsTradeGoods),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsGeneric),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue9),
        10: FoxyMessage.of(FoxyMessageId.gameItemEnumsCurrency),
        11: FoxyMessage.of(FoxyMessageId.gameItemEnumsQuiver),
        12: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue12),
        13: FoxyMessage.of(FoxyMessageId.gameItemEnumsKey),
        14: FoxyMessage.of(FoxyMessageId.gameItemEnumsPermanent),
        15: FoxyMessage.of(FoxyMessageId.gameItemEnumsMisc),
        16: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemClassOptionsValue16),
      },
    ),
    'delay': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateDelay),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateDelayDescription,
      ),
    ),
    'displayid': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuItemDisplayInfoTitle),
      reference: ColumnReference(
        table: 'foxy.dbc_item_display_info',
        column: 'ID',
      ),
    ),
    'dmg_type1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateDmgType1),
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
    'dmg_type2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateDmgType2),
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
    'duration': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateDuration),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateDurationSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateDurationDescription,
      ),
    ),
    'flagsCustom': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateFlagsCustom),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsCustomOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsCustomOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameItemFlagsItemFlagsCustomOptionsValue4,
          ),
        ),
      ],
    ),
    'itemset': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuItemSetTitle),
      reference: ColumnReference(table: 'foxy.dbc_item_set', column: 'ID'),
    ),
    'lockid': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateLockid),
      reference: ColumnReference(table: 'foxy.dbc_lock', column: 'ID'),
    ),
    'maxcount': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateMaxcount),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateMaxcountSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateMaxcountDescription,
      ),
    ),
    'requiredspell': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateRequiredSpell,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'sheath': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemSheatheType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue5),
        6: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue6),
        7: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemSheathOptionsValue7),
      },
    ),
    'socketBonus': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSocketBonus),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'socketColor_1': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSocketColor1),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsMeta),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsRed),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsYellow),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsBlue),
        ),
      ],
    ),
    'socketColor_2': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSocketColor2),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsMeta),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsRed),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsYellow),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsBlue),
        ),
      ],
    ),
    'socketColor_3': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSocketColor3),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsMeta),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsRed),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsYellow),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsBlue),
        ),
      ],
    ),
    'spellcategorycooldown_1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown1,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .metadataItemItemTemplateSpellCategoryCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown1Description,
      ),
    ),
    'spellcategorycooldown_2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown2,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .metadataItemItemTemplateSpellCategoryCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown1Description,
      ),
    ),
    'spellcategorycooldown_3': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown3,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .metadataItemItemTemplateSpellCategoryCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown1Description,
      ),
    ),
    'spellcategorycooldown_4': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown4,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .metadataItemItemTemplateSpellCategoryCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown1Description,
      ),
    ),
    'spellcategorycooldown_5': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown5,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId
              .metadataItemItemTemplateSpellCategoryCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCategoryCooldown1Description,
      ),
    ),
    'spellcharges_1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges1,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCharges1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges1Description,
      ),
    ),
    'spellcharges_2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges2,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCharges1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges1Description,
      ),
    ),
    'spellcharges_3': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges3,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCharges1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges1Description,
      ),
    ),
    'spellcharges_4': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges4,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCharges1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges1Description,
      ),
    ),
    'spellcharges_5': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges5,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCharges1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCharges1Description,
      ),
    ),
    'spellcooldown_1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown1,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown1Description,
      ),
    ),
    'spellcooldown_2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown2,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown1Description,
      ),
    ),
    'spellcooldown_3': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown3,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown1Description,
      ),
    ),
    'spellcooldown_4': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown4,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown1Description,
      ),
    ),
    'spellcooldown_5': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown5,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId.metadataItemItemTemplateSpellCooldown1SpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellCooldown1Description,
      ),
    ),
    'spellid_1': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSpellId1),
      dependsOn: ['spellid_1'],
      branches: ItemFieldSemantics.spell,
    ),
    'spellid_2': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSpellId2),
      dependsOn: ['spellid_2'],
      branches: ItemFieldSemantics.spell,
    ),
    'spellid_3': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSpellId3),
      dependsOn: ['spellid_1', 'spellid_3'],
      branches: ItemFieldSemantics.spell,
    ),
    'spellid_4': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSpellId4),
      dependsOn: ['spellid_1', 'spellid_4'],
      branches: ItemFieldSemantics.spell,
    ),
    'spellid_5': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateSpellId5),
      dependsOn: ['spellid_1', 'spellid_5'],
      branches: ItemFieldSemantics.spell,
    ),
    'spellppmRate_1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate1,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate1Description,
      ),
    ),
    'spellppmRate_2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate2,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate1Description,
      ),
    ),
    'spellppmRate_3': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate3,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate1Description,
      ),
    ),
    'spellppmRate_4': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate4,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate1Description,
      ),
    ),
    'spellppmRate_5': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate5,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellPpmRate1Description,
      ),
    ),
    'spelltrigger_1': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellTrigger1,
      ),
      dependsOn: ['spellid_1'],
      branches: ItemFieldSemantics.trigger,
    ),
    'spelltrigger_2': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellTrigger2,
      ),
      dependsOn: ['spellid_1'],
      branches: ItemFieldSemantics.secondTrigger,
    ),
    'spelltrigger_3': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellTrigger3,
      ),
      dependsOn: ['spellid_1'],
      branches: ItemFieldSemantics.trigger,
    ),
    'spelltrigger_4': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellTrigger4,
      ),
      dependsOn: ['spellid_1'],
      branches: ItemFieldSemantics.trigger,
    ),
    'spelltrigger_5': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateSpellTrigger5,
      ),
      dependsOn: ['spellid_1'],
      branches: ItemFieldSemantics.trigger,
    ),
    'stackable': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStackable),
      description: FoxyMessage.of(
        FoxyMessageId.metadataItemItemTemplateStackableDescription,
      ),
    ),
    'startquest': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStartquest),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
    'stat_type1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType1),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'stat_type10': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType10),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'stat_type2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType2),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'stat_type3': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType3),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'stat_type4': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType4),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'stat_type5': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType5),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'stat_type6': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType6),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'stat_type7': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType7),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'stat_type8': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType8),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'stat_type9': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataItemItemTemplateStatType9),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMana),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
        2: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAgility),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStrength),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsIntellect),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpirit),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsStamina),
        8: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        9: FoxyMessage.of(FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2),
        10: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue2,
        ),
        12: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDefenseSkillRating),
        13: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsDodgeRating),
        14: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsParryRating),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockRating),
        16: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitRating),
        17: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitRating),
        18: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitRating),
        19: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritRating),
        20: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedCritRating),
        21: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritRating),
        22: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHitTakenRating),
        23: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHitTakenRating),
        24: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHitTakenRating),
        25: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeCritTakenRating),
        26: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsRangedCritTakenRating,
        ),
        27: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellCritTakenRating),
        28: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsMeleeHasteRating),
        29: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedHasteRating),
        30: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellHasteRating),
        31: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitRating),
        32: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritRating),
        33: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHitTakenRating),
        34: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsCritTakenRating),
        35: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsResilienceRating),
        36: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHasteRating),
        37: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsExpertise),
        38: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsAttackPower),
        39: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsRangedAttackPower),
        40: FoxyMessage.of(
          FoxyMessageId.gameItemEnumsItemStatTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusHealingDeprecated,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameGlossaryStatsBonusSpellDamageDeprecated,
        ),
        43: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsManaRegeneration),
        44: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsArmorPenetration),
        45: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPower),
        46: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealthRegeneration),
        47: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsSpellPenetration),
        48: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsBlockValue),
      },
    ),
    'subclass': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataItemDbcItemSubclassId),
      dependsOn: ['class'],
      branches: ItemFieldSemantics.subclass,
    ),
  },
};
