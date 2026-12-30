// Item constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ItemConstants {
  /// Item subclass names (indexed by class)
  static const itemSubclasses = [
    // 0: Consumable
    [
      FoxyGameItemMessages.constantsConsumable, // Consumable
      FoxyGameItemMessages.constantsPotion, // Potion
      FoxyGameItemMessages.constantsElixir, // Elixir
      FoxyGameItemMessages.constantsFlask, // Flask
      FoxyGameItemMessages.constantsScroll, // Scroll
      FoxyGameItemMessages.constantsFoodAndDrinks, // Food & Drink
      FoxyGameItemMessages.constantsItemEnhancement, // Item Enhancement
      FoxyGameItemMessages
          .constantsMechanicImmuneMaskOptionsValue65536, // Bandage
      FoxyGameItemMessages.constantsOther, // Other
    ],
    // 1: Container
    [
      FoxyGameItemMessages.constantsBag, // Bag
      FoxyGameItemMessages.constantsSoulBag, // Soul Bag
      FoxyGameItemMessages.constantsHerbBag, // Herb Bag
      FoxyGameItemMessages.constantsEnchantingBag, // Enchanting Bag
      FoxyGameItemMessages.constantsEngineeringBag, // Engineering Bag
      FoxyGameItemMessages.constantsGemBag, // Gem Bag
      FoxyGameItemMessages.constantsMiningBag, // Mining Bag
      FoxyGameItemMessages.constantsLeatherworkingBag, // Leatherworking Bag
      FoxyGameItemMessages.constantsInscriptionBag, // Inscription Bag
    ],
    // 2: Weapon
    [
      FoxyGameItemMessages.constantsAxe1H, // Axe 1H
      FoxyGameItemMessages.constantsAxe2H, // Axe 2H
      FoxyGameItemMessages.constantsBow, // Bow
      FoxyGameItemMessages.constantsGun, // Gun
      FoxyGameItemMessages.constantsMace1H, // Mace 1H
      FoxyGameItemMessages.constantsMace2H, // Mace 2H
      FoxyGameItemMessages.constantsPolearm, // Polearm
      FoxyGameItemMessages.constantsSword1H, // Sword 1H
      FoxyGameItemMessages.constantsSword2H, // Sword 2H
      FoxyGameItemMessages.constantsObsolete, // Obsolete
      FoxyGameItemMessages.constantsStaff, // Staff
      FoxyGameItemMessages.constantsExotic, // Exotic
      FoxyGameItemMessages.constantsExotic2, // Exotic
      FoxyGameItemMessages.constantsFistWeapon, // Fist Weapon
      FoxyGameItemMessages.constantsMisc, // Misc
      FoxyGameItemMessages.constantsDagger, // Dagger
      FoxyGameItemMessages.constantsThrown, // Thrown
      FoxyGameItemMessages.constantsSpear, // Spear
      FoxyGameItemMessages.constantsCrossbow, // Crossbow
      FoxyGameItemMessages.constantsWand, // Wand
      FoxyGameItemMessages.constantsFishingPole, // Fishing Pole
    ],
    // 3: Jewelry
    [
      FoxyGameItemMessages.constantsGemPropertyColorOptionsValue2, // Red
      FoxyGameItemMessages.constantsGemPropertyColorOptionsValue8, // Blue
      FoxyGameItemMessages.constantsGemPropertyColorOptionsValue4, // Yellow
      FoxyGameItemMessages.constantsPurple, // Purple
      FoxyGameItemMessages.constantsGreen, // Green
      FoxyGameItemMessages.constantsOrange, // Orange
      FoxyGameItemMessages.constantsGemPropertyColorOptionsValue1, // Meta
      FoxyGameItemMessages.constantsSimple, // Simple
      FoxyGameItemMessages.constantsPrismatic, // Prismatic
    ],
    // 4: Armor
    [
      FoxyGameItemMessages.constantsMisc, // Misc
      FoxyGameItemMessages.constantsCloth, // Cloth
      FoxyGameItemMessages.constantsLeather, // Leather
      FoxyGameItemMessages.constantsMail, // Mail
      FoxyGameItemMessages.constantsPlate, // Plate
      FoxyGameItemMessages.constantsBuckler, // Buckler
      FoxyGameItemMessages.constantsShield, // Shield
      FoxyGameItemMessages.constantsLibram, // Libram
      FoxyGameItemMessages.constantsIdol, // Idol
      FoxyGameItemMessages.constantsCreatureTypeOptionsValue11, // Totem
      FoxyGameItemMessages.constantsSigil, // Sigil
    ],
    // 5: Reagent
    [FoxyGameItemMessages.constantsReagent], // Reagent
    // 6: Projectile
    [
      FoxyGameItemMessages.constantsWand2, // Wand
      FoxyGameItemMessages.constantsBolt, // Bolt
      FoxyGameItemMessages.constantsArrow, // Arrow
      FoxyGameItemMessages.constantsBullet, // Bullet
      FoxyGameItemMessages.constantsThrown2, // Thrown
    ],
    // 7: Trade Goods
    [
      FoxyGameItemMessages.constantsTradeGoods, // Trade Goods
      FoxyGameItemMessages.constantsParts, // Parts
      FoxyGameItemMessages.constantsExplosives, // Explosives
      FoxyGameItemMessages.constantsDevices, // Devices
      FoxyGameItemMessages.constantsJewelcrafting, // Jewelcrafting
      FoxyGameItemMessages.constantsCloth2, // Cloth
      FoxyGameItemMessages.constantsLeather2, // Leather
      FoxyGameItemMessages.constantsMetalsAndOres, // Metal & Stone
      FoxyGameItemMessages.constantsMeat, // Meat
      FoxyGameItemMessages.constantsHerb, // Herb
      FoxyGameItemMessages.constantsCreatureTypeOptionsValue4, // Elemental
      FoxyGameItemMessages.constantsOther, // Other
      FoxyGameItemMessages.constantsEnchanting, // Enchanting
      FoxyGameItemMessages.constantsMaterials, // Materials
      FoxyGameItemMessages.constantsArmorEnchant, // Armor Enchant
      FoxyGameItemMessages.constantsWeaponEnchant, // Weapon Enchant
    ],
    // 8: Generic (obsolete)
    [FoxyGameItemMessages.constantsGeneric], // Generic
    // 9: Recipe
    [
      FoxyGameItemMessages.constantsBook, // Book
      FoxyGameItemMessages.constantsLeatherworking, // Leatherworking
      FoxyGameItemMessages.constantsTailoring, // Tailoring
      FoxyGameItemMessages.constantsEngineering, // Engineering
      FoxyGameItemMessages.constantsBlacksmithing, // Blacksmithing
      FoxyGameItemMessages.constantsCooking, // Cooking
      FoxyGameItemMessages.constantsAlchemy, // Alchemy
      FoxyGameItemMessages.constantsFirstAid, // First Aid
      FoxyGameItemMessages.constantsEnchanting, // Enchanting
      FoxyGameItemMessages.constantsFishing, // Fishing
      FoxyGameItemMessages.constantsJewelcrafting, // Jewelcrafting
    ],
    // 10: Currency
    [FoxyGameItemMessages.constantsCurrency], // Currency
    // 11: Quiver
    [
      FoxyGameItemMessages.constantsQuiverObsolete, // Quiver Obsolete
      FoxyGameItemMessages.constantsAmmoPouchObsolete, // Ammo Pouch Obsolete
      FoxyGameItemMessages.constantsQuiver, // Quiver
      FoxyGameItemMessages.constantsAmmoPouch, // Ammo Pouch
    ],
    // 12: Quest
    [FoxyGameItemMessages.constantsNpcFlagOptionsValue2], // Quest
    // 13: Key
    [
      FoxyGameItemMessages.constantsKey, // Key
      FoxyGameItemMessages.constantsLockpick, // Lockpick
    ],
    // 14: Permanent (obsolete)
    [FoxyGameItemMessages.constantsPermanent], // Permanent
    // 15: Miscellaneous
    [
      FoxyGameItemMessages.constantsJunk, // Junk
      FoxyGameItemMessages.constantsReagent, // Reagent
      FoxyGameItemMessages.constantsCompanion, // Companion
      FoxyGameItemMessages.constantsHolidays, // Holiday
      FoxyGameItemMessages.constantsOther, // Other
      FoxyGameItemMessages.constantsUnitFlagOptionsValue134217728, // Mount
    ],
    // 16: Glyph
    [
      FoxyGameItemMessages.constantsConditionErrorTypeOptionsValue0, // None
      FoxyGameItemMessages.constantsConditionClassFlagsValue1, // Warrior
      FoxyGameItemMessages.constantsConditionClassFlagsValue2, // Paladin
      FoxyGameItemMessages.constantsConditionClassFlagsValue4, // Hunter
      FoxyGameItemMessages.constantsConditionClassFlagsValue8, // Rogue
      FoxyGameItemMessages.constantsConditionClassFlagsValue16, // Priest
      FoxyGameItemMessages.constantsConditionClassFlagsValue32, // Death Knight
      FoxyGameItemMessages.constantsConditionClassFlagsValue64, // Shaman
      FoxyGameItemMessages.constantsConditionClassFlagsValue128, // Mage
      FoxyGameItemMessages.constantsConditionClassFlagsValue256, // Warlock
      FoxyGameItemMessages.constantsConditionErrorTypeOptionsValue0, // None
      FoxyGameItemMessages.constantsConditionClassFlagsValue1024, // Druid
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
