// Item constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ItemConstants {
  /// Item subclass names (indexed by class)
  static const itemSubclasses = [
    // 0: Consumable
    [
      FoxyConstMessages.gameItemConstantsConsumable, // Consumable
      FoxyConstMessages.gameItemConstantsPotion, // Potion
      FoxyConstMessages.gameItemConstantsElixir, // Elixir
      FoxyConstMessages.gameItemConstantsFlask, // Flask
      FoxyConstMessages.gameItemConstantsScroll, // Scroll
      FoxyConstMessages.gameItemConstantsFoodAndDrinks, // Food & Drink
      FoxyConstMessages.gameItemConstantsItemEnhancement, // Item Enhancement
      FoxyConstMessages
          .gameItemConstantsMechanicImmuneMaskOptionsValue65536, // Bandage
      FoxyConstMessages.gameItemConstantsOther, // Other
    ],
    // 1: Container
    [
      FoxyConstMessages.gameItemConstantsBag, // Bag
      FoxyConstMessages.gameItemConstantsSoulBag, // Soul Bag
      FoxyConstMessages.gameItemConstantsHerbBag, // Herb Bag
      FoxyConstMessages.gameItemConstantsEnchantingBag, // Enchanting Bag
      FoxyConstMessages.gameItemConstantsEngineeringBag, // Engineering Bag
      FoxyConstMessages.gameItemConstantsGemBag, // Gem Bag
      FoxyConstMessages.gameItemConstantsMiningBag, // Mining Bag
      FoxyConstMessages
          .gameItemConstantsLeatherworkingBag, // Leatherworking Bag
      FoxyConstMessages.gameItemConstantsInscriptionBag, // Inscription Bag
    ],
    // 2: Weapon
    [
      FoxyConstMessages.gameItemConstantsAxe1H, // Axe 1H
      FoxyConstMessages.gameItemConstantsAxe2H, // Axe 2H
      FoxyConstMessages.gameItemConstantsBow, // Bow
      FoxyConstMessages.gameItemConstantsGun, // Gun
      FoxyConstMessages.gameItemConstantsMace1H, // Mace 1H
      FoxyConstMessages.gameItemConstantsMace2H, // Mace 2H
      FoxyConstMessages.gameItemConstantsPolearm, // Polearm
      FoxyConstMessages.gameItemConstantsSword1H, // Sword 1H
      FoxyConstMessages.gameItemConstantsSword2H, // Sword 2H
      FoxyConstMessages.gameItemConstantsObsolete, // Obsolete
      FoxyConstMessages.gameItemConstantsStaff, // Staff
      FoxyConstMessages.gameItemConstantsExotic, // Exotic
      FoxyConstMessages.gameItemConstantsExotic2, // Exotic
      FoxyConstMessages.gameItemConstantsFistWeapon, // Fist Weapon
      FoxyConstMessages.gameItemConstantsMisc, // Misc
      FoxyConstMessages.gameItemConstantsDagger, // Dagger
      FoxyConstMessages.gameItemConstantsThrown, // Thrown
      FoxyConstMessages.gameItemConstantsSpear, // Spear
      FoxyConstMessages.gameItemConstantsCrossbow, // Crossbow
      FoxyConstMessages.gameItemConstantsWand, // Wand
      FoxyConstMessages.gameItemConstantsFishingPole, // Fishing Pole
    ],
    // 3: Jewelry
    [
      FoxyConstMessages.gameItemConstantsGemPropertyColorOptionsValue2, // Red
      FoxyConstMessages.gameItemConstantsGemPropertyColorOptionsValue8, // Blue
      FoxyConstMessages
          .gameItemConstantsGemPropertyColorOptionsValue4, // Yellow
      FoxyConstMessages.gameItemConstantsPurple, // Purple
      FoxyConstMessages.gameItemConstantsGreen, // Green
      FoxyConstMessages.gameItemConstantsOrange, // Orange
      FoxyConstMessages.gameItemConstantsGemPropertyColorOptionsValue1, // Meta
      FoxyConstMessages.gameItemConstantsSimple, // Simple
      FoxyConstMessages.gameItemConstantsPrismatic, // Prismatic
    ],
    // 4: Armor
    [
      FoxyConstMessages.gameItemConstantsMisc, // Misc
      FoxyConstMessages.gameItemConstantsCloth, // Cloth
      FoxyConstMessages.gameItemConstantsLeather, // Leather
      FoxyConstMessages.gameItemConstantsMail, // Mail
      FoxyConstMessages.gameItemConstantsPlate, // Plate
      FoxyConstMessages.gameItemConstantsBuckler, // Buckler
      FoxyConstMessages.gameItemConstantsShield, // Shield
      FoxyConstMessages.gameItemConstantsLibram, // Libram
      FoxyConstMessages.gameItemConstantsIdol, // Idol
      FoxyConstMessages.gameItemConstantsCreatureTypeOptionsValue11, // Totem
      FoxyConstMessages.gameItemConstantsSigil, // Sigil
    ],
    // 5: Reagent
    [FoxyConstMessages.gameItemConstantsReagent], // Reagent
    // 6: Projectile
    [
      FoxyConstMessages.gameItemConstantsWand2, // Wand
      FoxyConstMessages.gameItemConstantsBolt, // Bolt
      FoxyConstMessages.gameItemConstantsArrow, // Arrow
      FoxyConstMessages.gameItemConstantsBullet, // Bullet
      FoxyConstMessages.gameItemConstantsThrown2, // Thrown
    ],
    // 7: Trade Goods
    [
      FoxyConstMessages.gameItemConstantsTradeGoods, // Trade Goods
      FoxyConstMessages.gameItemConstantsParts, // Parts
      FoxyConstMessages.gameItemConstantsExplosives, // Explosives
      FoxyConstMessages.gameItemConstantsDevices, // Devices
      FoxyConstMessages.gameItemConstantsJewelcrafting, // Jewelcrafting
      FoxyConstMessages.gameItemConstantsCloth2, // Cloth
      FoxyConstMessages.gameItemConstantsLeather2, // Leather
      FoxyConstMessages.gameItemConstantsMetalsAndOres, // Metal & Stone
      FoxyConstMessages.gameItemConstantsMeat, // Meat
      FoxyConstMessages.gameItemConstantsHerb, // Herb
      FoxyConstMessages.gameItemConstantsCreatureTypeOptionsValue4, // Elemental
      FoxyConstMessages.gameItemConstantsOther, // Other
      FoxyConstMessages.gameItemConstantsEnchanting, // Enchanting
      FoxyConstMessages.gameItemConstantsMaterials, // Materials
      FoxyConstMessages.gameItemConstantsArmorEnchant, // Armor Enchant
      FoxyConstMessages.gameItemConstantsWeaponEnchant, // Weapon Enchant
    ],
    // 8: Generic (obsolete)
    [FoxyConstMessages.gameItemConstantsGeneric], // Generic
    // 9: Recipe
    [
      FoxyConstMessages.gameItemConstantsBook, // Book
      FoxyConstMessages.gameItemConstantsLeatherworking, // Leatherworking
      FoxyConstMessages.gameItemConstantsTailoring, // Tailoring
      FoxyConstMessages.gameItemConstantsEngineering, // Engineering
      FoxyConstMessages.gameItemConstantsBlacksmithing, // Blacksmithing
      FoxyConstMessages.gameItemConstantsCooking, // Cooking
      FoxyConstMessages.gameItemConstantsAlchemy, // Alchemy
      FoxyConstMessages.gameItemConstantsFirstAid, // First Aid
      FoxyConstMessages.gameItemConstantsEnchanting, // Enchanting
      FoxyConstMessages.gameItemConstantsFishing, // Fishing
      FoxyConstMessages.gameItemConstantsJewelcrafting, // Jewelcrafting
    ],
    // 10: Currency
    [FoxyConstMessages.gameItemConstantsCurrency], // Currency
    // 11: Quiver
    [
      FoxyConstMessages.gameItemConstantsQuiverObsolete, // Quiver Obsolete
      FoxyConstMessages
          .gameItemConstantsAmmoPouchObsolete, // Ammo Pouch Obsolete
      FoxyConstMessages.gameItemConstantsQuiver, // Quiver
      FoxyConstMessages.gameItemConstantsAmmoPouch, // Ammo Pouch
    ],
    // 12: Quest
    [FoxyConstMessages.gameItemConstantsNpcFlagOptionsValue2], // Quest
    // 13: Key
    [
      FoxyConstMessages.gameItemConstantsKey, // Key
      FoxyConstMessages.gameItemConstantsLockpick, // Lockpick
    ],
    // 14: Permanent (obsolete)
    [FoxyConstMessages.gameItemConstantsPermanent], // Permanent
    // 15: Miscellaneous
    [
      FoxyConstMessages.gameItemConstantsJunk, // Junk
      FoxyConstMessages.gameItemConstantsReagent, // Reagent
      FoxyConstMessages.gameItemConstantsCompanion, // Companion
      FoxyConstMessages.gameItemConstantsHolidays, // Holiday
      FoxyConstMessages.gameItemConstantsOther, // Other
      FoxyConstMessages.gameItemConstantsUnitFlagOptionsValue134217728, // Mount
    ],
    // 16: Glyph
    [
      FoxyConstMessages
          .gameItemConstantsConditionErrorTypeOptionsValue0, // None
      FoxyConstMessages.gameItemConstantsConditionClassFlagsValue1, // Warrior
      FoxyConstMessages.gameItemConstantsConditionClassFlagsValue2, // Paladin
      FoxyConstMessages.gameItemConstantsConditionClassFlagsValue4, // Hunter
      FoxyConstMessages.gameItemConstantsConditionClassFlagsValue8, // Rogue
      FoxyConstMessages.gameItemConstantsConditionClassFlagsValue16, // Priest
      FoxyConstMessages
          .gameItemConstantsConditionClassFlagsValue32, // Death Knight
      FoxyConstMessages.gameItemConstantsConditionClassFlagsValue64, // Shaman
      FoxyConstMessages.gameItemConstantsConditionClassFlagsValue128, // Mage
      FoxyConstMessages.gameItemConstantsConditionClassFlagsValue256, // Warlock
      FoxyConstMessages
          .gameItemConstantsConditionErrorTypeOptionsValue0, // None
      FoxyConstMessages.gameItemConstantsConditionClassFlagsValue1024, // Druid
    ],
  ];

  /// Valid `item_template.subclass` options for [itemClass].
  ///
  /// Excludes the unused placeholder slots `0` and `10` for `ITEM_CLASS_GLYPH`
  /// (`ItemTemplate.h::ItemSubclassGlyph` only defines `1..9, 11`).
  static Map<int, FoxyMessage> itemSubclassOptions(int itemClass) {
    if (itemClass < 0 || itemClass >= itemSubclasses.length) {
      return const {};
    }
    final list = itemSubclasses[itemClass];
    if (itemClass == 16) {
      return {
        for (var i = 0; i < list.length; i++)
          if (i != 0 && i != 10) i: list[i],
      };
    }
    return list.asMap();
  }
}

// Source: AzerothCore SharedDefines.h, ItemDefines.h
