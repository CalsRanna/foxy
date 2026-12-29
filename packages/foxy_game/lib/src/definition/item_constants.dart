// Item constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ItemConstants {
  /// Item subclass names (indexed by class)
  static const itemSubclasses = [
    // 0: Consumable
    [
      FoxyMsg.gameItemConstantsConsumable, // Consumable
      FoxyMsg.gameItemConstantsPotion, // Potion
      FoxyMsg.gameItemConstantsElixir, // Elixir
      FoxyMsg.gameItemConstantsFlask, // Flask
      FoxyMsg.gameItemConstantsScroll, // Scroll
      FoxyMsg.gameItemConstantsFoodAndDrinks, // Food & Drink
      FoxyMsg.gameItemConstantsItemEnhancement, // Item Enhancement
      FoxyMsg.gameItemConstantsMechanicImmuneMaskOptionsValue65536, // Bandage
      FoxyMsg.gameItemConstantsOther, // Other
    ],
    // 1: Container
    [
      FoxyMsg.gameItemConstantsBag, // Bag
      FoxyMsg.gameItemConstantsSoulBag, // Soul Bag
      FoxyMsg.gameItemConstantsHerbBag, // Herb Bag
      FoxyMsg.gameItemConstantsEnchantingBag, // Enchanting Bag
      FoxyMsg.gameItemConstantsEngineeringBag, // Engineering Bag
      FoxyMsg.gameItemConstantsGemBag, // Gem Bag
      FoxyMsg.gameItemConstantsMiningBag, // Mining Bag
      FoxyMsg.gameItemConstantsLeatherworkingBag, // Leatherworking Bag
      FoxyMsg.gameItemConstantsInscriptionBag, // Inscription Bag
    ],
    // 2: Weapon
    [
      FoxyMsg.gameItemConstantsAxe1H, // Axe 1H
      FoxyMsg.gameItemConstantsAxe2H, // Axe 2H
      FoxyMsg.gameItemConstantsBow, // Bow
      FoxyMsg.gameItemConstantsGun, // Gun
      FoxyMsg.gameItemConstantsMace1H, // Mace 1H
      FoxyMsg.gameItemConstantsMace2H, // Mace 2H
      FoxyMsg.gameItemConstantsPolearm, // Polearm
      FoxyMsg.gameItemConstantsSword1H, // Sword 1H
      FoxyMsg.gameItemConstantsSword2H, // Sword 2H
      FoxyMsg.gameItemConstantsObsolete, // Obsolete
      FoxyMsg.gameItemConstantsStaff, // Staff
      FoxyMsg.gameItemConstantsExotic, // Exotic
      FoxyMsg.gameItemConstantsExotic2, // Exotic
      FoxyMsg.gameItemConstantsFistWeapon, // Fist Weapon
      FoxyMsg.gameItemConstantsMisc, // Misc
      FoxyMsg.gameItemConstantsDagger, // Dagger
      FoxyMsg.gameItemConstantsThrown, // Thrown
      FoxyMsg.gameItemConstantsSpear, // Spear
      FoxyMsg.gameItemConstantsCrossbow, // Crossbow
      FoxyMsg.gameItemConstantsWand, // Wand
      FoxyMsg.gameItemConstantsFishingPole, // Fishing Pole
    ],
    // 3: Jewelry
    [
      FoxyMsg.gameItemConstantsGemPropertyColorOptionsValue2, // Red
      FoxyMsg.gameItemConstantsGemPropertyColorOptionsValue8, // Blue
      FoxyMsg.gameItemConstantsGemPropertyColorOptionsValue4, // Yellow
      FoxyMsg.gameItemConstantsPurple, // Purple
      FoxyMsg.gameItemConstantsGreen, // Green
      FoxyMsg.gameItemConstantsOrange, // Orange
      FoxyMsg.gameItemConstantsGemPropertyColorOptionsValue1, // Meta
      FoxyMsg.gameItemConstantsSimple, // Simple
      FoxyMsg.gameItemConstantsPrismatic, // Prismatic
    ],
    // 4: Armor
    [
      FoxyMsg.gameItemConstantsMisc, // Misc
      FoxyMsg.gameItemConstantsCloth, // Cloth
      FoxyMsg.gameItemConstantsLeather, // Leather
      FoxyMsg.gameItemConstantsMail, // Mail
      FoxyMsg.gameItemConstantsPlate, // Plate
      FoxyMsg.gameItemConstantsBuckler, // Buckler
      FoxyMsg.gameItemConstantsShield, // Shield
      FoxyMsg.gameItemConstantsLibram, // Libram
      FoxyMsg.gameItemConstantsIdol, // Idol
      FoxyMsg.gameItemConstantsCreatureTypeOptionsValue11, // Totem
      FoxyMsg.gameItemConstantsSigil, // Sigil
    ],
    // 5: Reagent
    [FoxyMsg.gameItemConstantsReagent], // Reagent
    // 6: Projectile
    [
      FoxyMsg.gameItemConstantsWand2, // Wand
      FoxyMsg.gameItemConstantsBolt, // Bolt
      FoxyMsg.gameItemConstantsArrow, // Arrow
      FoxyMsg.gameItemConstantsBullet, // Bullet
      FoxyMsg.gameItemConstantsThrown2, // Thrown
    ],
    // 7: Trade Goods
    [
      FoxyMsg.gameItemConstantsTradeGoods, // Trade Goods
      FoxyMsg.gameItemConstantsParts, // Parts
      FoxyMsg.gameItemConstantsExplosives, // Explosives
      FoxyMsg.gameItemConstantsDevices, // Devices
      FoxyMsg.gameItemConstantsJewelcrafting, // Jewelcrafting
      FoxyMsg.gameItemConstantsCloth2, // Cloth
      FoxyMsg.gameItemConstantsLeather2, // Leather
      FoxyMsg.gameItemConstantsMetalsAndOres, // Metal & Stone
      FoxyMsg.gameItemConstantsMeat, // Meat
      FoxyMsg.gameItemConstantsHerb, // Herb
      FoxyMsg.gameItemConstantsCreatureTypeOptionsValue4, // Elemental
      FoxyMsg.gameItemConstantsOther, // Other
      FoxyMsg.gameItemConstantsEnchanting, // Enchanting
      FoxyMsg.gameItemConstantsMaterials, // Materials
      FoxyMsg.gameItemConstantsArmorEnchant, // Armor Enchant
      FoxyMsg.gameItemConstantsWeaponEnchant, // Weapon Enchant
    ],
    // 8: Generic (obsolete)
    [FoxyMsg.gameItemConstantsGeneric], // Generic
    // 9: Recipe
    [
      FoxyMsg.gameItemConstantsBook, // Book
      FoxyMsg.gameItemConstantsLeatherworking, // Leatherworking
      FoxyMsg.gameItemConstantsTailoring, // Tailoring
      FoxyMsg.gameItemConstantsEngineering, // Engineering
      FoxyMsg.gameItemConstantsBlacksmithing, // Blacksmithing
      FoxyMsg.gameItemConstantsCooking, // Cooking
      FoxyMsg.gameItemConstantsAlchemy, // Alchemy
      FoxyMsg.gameItemConstantsFirstAid, // First Aid
      FoxyMsg.gameItemConstantsEnchanting, // Enchanting
      FoxyMsg.gameItemConstantsFishing, // Fishing
      FoxyMsg.gameItemConstantsJewelcrafting, // Jewelcrafting
    ],
    // 10: Currency
    [FoxyMsg.gameItemConstantsCurrency], // Currency
    // 11: Quiver
    [
      FoxyMsg.gameItemConstantsQuiverObsolete, // Quiver Obsolete
      FoxyMsg.gameItemConstantsAmmoPouchObsolete, // Ammo Pouch Obsolete
      FoxyMsg.gameItemConstantsQuiver, // Quiver
      FoxyMsg.gameItemConstantsAmmoPouch, // Ammo Pouch
    ],
    // 12: Quest
    [FoxyMsg.gameItemConstantsNpcFlagOptionsValue2], // Quest
    // 13: Key
    [
      FoxyMsg.gameItemConstantsKey, // Key
      FoxyMsg.gameItemConstantsLockpick, // Lockpick
    ],
    // 14: Permanent (obsolete)
    [FoxyMsg.gameItemConstantsPermanent], // Permanent
    // 15: Miscellaneous
    [
      FoxyMsg.gameItemConstantsJunk, // Junk
      FoxyMsg.gameItemConstantsReagent, // Reagent
      FoxyMsg.gameItemConstantsCompanion, // Companion
      FoxyMsg.gameItemConstantsHolidays, // Holiday
      FoxyMsg.gameItemConstantsOther, // Other
      FoxyMsg.gameItemConstantsUnitFlagOptionsValue134217728, // Mount
    ],
    // 16: Glyph
    [
      FoxyMsg.gameItemConstantsConditionErrorTypeOptionsValue0, // None
      FoxyMsg.gameItemConstantsConditionClassFlagsValue1, // Warrior
      FoxyMsg.gameItemConstantsConditionClassFlagsValue2, // Paladin
      FoxyMsg.gameItemConstantsConditionClassFlagsValue4, // Hunter
      FoxyMsg.gameItemConstantsConditionClassFlagsValue8, // Rogue
      FoxyMsg.gameItemConstantsConditionClassFlagsValue16, // Priest
      FoxyMsg.gameItemConstantsConditionClassFlagsValue32, // Death Knight
      FoxyMsg.gameItemConstantsConditionClassFlagsValue64, // Shaman
      FoxyMsg.gameItemConstantsConditionClassFlagsValue128, // Mage
      FoxyMsg.gameItemConstantsConditionClassFlagsValue256, // Warlock
      FoxyMsg.gameItemConstantsConditionErrorTypeOptionsValue0, // None
      FoxyMsg.gameItemConstantsConditionClassFlagsValue1024, // Druid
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
