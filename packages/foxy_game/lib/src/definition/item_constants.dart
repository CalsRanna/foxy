// Item constant definitions

import 'package:foxy_game/game_defaults.dart';

abstract final class ItemConstants {
  /// Item subclass names (indexed by class)
  static const itemSubclasses = [
    // 0: Consumable
    [
      GameDefaults.definitionsItemConstantsConsumable, // Consumable
      GameDefaults.definitionsItemConstantsPotion, // Potion
      GameDefaults.definitionsItemConstantsElixir, // Elixir
      GameDefaults.definitionsItemConstantsFlask, // Flask
      GameDefaults.definitionsItemConstantsScroll, // Scroll
      GameDefaults.definitionsItemConstantsFoodAndDrinks, // Food & Drink
      GameDefaults.definitionsItemConstantsItemEnhancement, // Item Enhancement
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue65536, // Bandage
      GameDefaults.definitionsItemConstantsOther, // Other
    ],
    // 1: Container
    [
      GameDefaults.definitionsItemConstantsBag, // Bag
      GameDefaults.definitionsItemConstantsSoulBag, // Soul Bag
      GameDefaults.definitionsItemConstantsHerbBag, // Herb Bag
      GameDefaults.definitionsItemConstantsEnchantingBag, // Enchanting Bag
      GameDefaults.definitionsItemConstantsEngineeringBag, // Engineering Bag
      GameDefaults.definitionsItemConstantsGemBag, // Gem Bag
      GameDefaults.definitionsItemConstantsMiningBag, // Mining Bag
      GameDefaults
          .definitionsItemConstantsLeatherworkingBag, // Leatherworking Bag
      GameDefaults.definitionsItemConstantsInscriptionBag, // Inscription Bag
    ],
    // 2: Weapon
    [
      GameDefaults.definitionsItemConstantsAxe1H, // Axe 1H
      GameDefaults.definitionsItemConstantsAxe2H, // Axe 2H
      GameDefaults.definitionsItemConstantsBow, // Bow
      GameDefaults.definitionsItemConstantsGun, // Gun
      GameDefaults.definitionsItemConstantsMace1H, // Mace 1H
      GameDefaults.definitionsItemConstantsMace2H, // Mace 2H
      GameDefaults.definitionsItemConstantsPolearm, // Polearm
      GameDefaults.definitionsItemConstantsSword1H, // Sword 1H
      GameDefaults.definitionsItemConstantsSword2H, // Sword 2H
      GameDefaults.definitionsItemConstantsObsolete, // Obsolete
      GameDefaults.definitionsItemConstantsStaff, // Staff
      GameDefaults.definitionsItemConstantsExotic, // Exotic
      GameDefaults.definitionsItemConstantsExotic2, // Exotic
      GameDefaults.definitionsItemConstantsFistWeapon, // Fist Weapon
      GameDefaults.definitionsItemConstantsMisc, // Misc
      GameDefaults.definitionsItemConstantsDagger, // Dagger
      GameDefaults.definitionsItemConstantsThrown, // Thrown
      GameDefaults.definitionsItemConstantsSpear, // Spear
      GameDefaults.definitionsItemConstantsCrossbow, // Crossbow
      GameDefaults.definitionsItemConstantsWand, // Wand
      GameDefaults.definitionsItemConstantsFishingPole, // Fishing Pole
    ],
    // 3: Jewelry
    [
      GameDefaults
          .definitionsGemPropertyConstantsGemPropertyColorOptionsValue2, // Red
      GameDefaults
          .definitionsGemPropertyConstantsGemPropertyColorOptionsValue8, // Blue
      GameDefaults.definitionsGemPropertyConstantsGemPropertyColorOptionsValue4, // Yellow
      GameDefaults.definitionsItemConstantsPurple, // Purple
      GameDefaults.definitionsItemConstantsGreen, // Green
      GameDefaults.definitionsItemConstantsOrange, // Orange
      GameDefaults
          .definitionsGemPropertyConstantsGemPropertyColorOptionsValue1, // Meta
      GameDefaults.definitionsItemConstantsSimple, // Simple
      GameDefaults.definitionsItemConstantsPrismatic, // Prismatic
    ],
    // 4: Armor
    [
      GameDefaults.definitionsItemConstantsMisc, // Misc
      GameDefaults.definitionsItemConstantsCloth, // Cloth
      GameDefaults.definitionsItemConstantsLeather, // Leather
      GameDefaults.definitionsItemConstantsMail, // Mail
      GameDefaults.definitionsItemConstantsPlate, // Plate
      GameDefaults.definitionsItemConstantsBuckler, // Buckler
      GameDefaults.definitionsItemConstantsShield, // Shield
      GameDefaults.definitionsItemConstantsLibram, // Libram
      GameDefaults.definitionsItemConstantsIdol, // Idol
      GameDefaults.definitionsCreatureEnumsCreatureTypeOptionsValue11, // Totem
      GameDefaults.definitionsItemConstantsSigil, // Sigil
    ],
    // 5: Reagent
    [GameDefaults.definitionsItemConstantsReagent], // Reagent
    // 6: Projectile
    [
      GameDefaults.definitionsItemConstantsWand2, // Wand
      GameDefaults.definitionsItemConstantsBolt, // Bolt
      GameDefaults.definitionsItemConstantsArrow, // Arrow
      GameDefaults.definitionsItemConstantsBullet, // Bullet
      GameDefaults.definitionsItemConstantsThrown2, // Thrown
    ],
    // 7: Trade Goods
    [
      GameDefaults.definitionsItemConstantsTradeGoods, // Trade Goods
      GameDefaults.definitionsItemConstantsParts, // Parts
      GameDefaults.definitionsItemConstantsExplosives, // Explosives
      GameDefaults.definitionsItemConstantsDevices, // Devices
      GameDefaults.definitionsItemConstantsJewelcrafting, // Jewelcrafting
      GameDefaults.definitionsItemConstantsCloth2, // Cloth
      GameDefaults.definitionsItemConstantsLeather2, // Leather
      GameDefaults.definitionsItemConstantsMetalsAndOres, // Metal & Stone
      GameDefaults.definitionsItemConstantsMeat, // Meat
      GameDefaults.definitionsItemConstantsHerb, // Herb
      GameDefaults
          .definitionsCreatureEnumsCreatureTypeOptionsValue4, // Elemental
      GameDefaults.definitionsItemConstantsOther, // Other
      GameDefaults.definitionsItemConstantsEnchanting, // Enchanting
      GameDefaults.definitionsItemConstantsMaterials, // Materials
      GameDefaults.definitionsItemConstantsArmorEnchant, // Armor Enchant
      GameDefaults.definitionsItemConstantsWeaponEnchant, // Weapon Enchant
    ],
    // 8: Generic (obsolete)
    [GameDefaults.definitionsItemConstantsGeneric], // Generic
    // 9: Recipe
    [
      GameDefaults.definitionsItemConstantsBook, // Book
      GameDefaults.definitionsItemConstantsLeatherworking, // Leatherworking
      GameDefaults.definitionsItemConstantsTailoring, // Tailoring
      GameDefaults.definitionsItemConstantsEngineering, // Engineering
      GameDefaults.definitionsItemConstantsBlacksmithing, // Blacksmithing
      GameDefaults.definitionsItemConstantsCooking, // Cooking
      GameDefaults.definitionsItemConstantsAlchemy, // Alchemy
      GameDefaults.definitionsItemConstantsFirstAid, // First Aid
      GameDefaults.definitionsItemConstantsEnchanting, // Enchanting
      GameDefaults.definitionsItemConstantsFishing, // Fishing
      GameDefaults.definitionsItemConstantsJewelcrafting, // Jewelcrafting
    ],
    // 10: Currency
    [GameDefaults.definitionsItemConstantsCurrency], // Currency
    // 11: Quiver
    [
      GameDefaults.definitionsItemConstantsQuiverObsolete, // Quiver Obsolete
      GameDefaults
          .definitionsItemConstantsAmmoPouchObsolete, // Ammo Pouch Obsolete
      GameDefaults.definitionsItemConstantsQuiver, // Quiver
      GameDefaults.definitionsItemConstantsAmmoPouch, // Ammo Pouch
    ],
    // 12: Quest
    [GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue2], // Quest
    // 13: Key
    [
      GameDefaults.definitionsItemConstantsKey, // Key
      GameDefaults.definitionsItemConstantsLockpick, // Lockpick
    ],
    // 14: Permanent (obsolete)
    [GameDefaults.definitionsItemConstantsPermanent], // Permanent
    // 15: Miscellaneous
    [
      GameDefaults.definitionsItemConstantsJunk, // Junk
      GameDefaults.definitionsItemConstantsReagent, // Reagent
      GameDefaults.definitionsItemConstantsCompanion, // Companion
      GameDefaults.definitionsItemConstantsHolidays, // Holiday
      GameDefaults.definitionsItemConstantsOther, // Other
      GameDefaults
          .definitionsCreatureFlagsUnitFlagOptionsValue134217728, // Mount
    ],
    // 16: Glyph
    [
      GameDefaults.definitionsConditionErrorTypesConditionErrorTypeOptionsValue0, // None
      GameDefaults
          .definitionsConditionValueConfigConditionClassFlagsValue1, // Warrior
      GameDefaults
          .definitionsConditionValueConfigConditionClassFlagsValue2, // Paladin
      GameDefaults
          .definitionsConditionValueConfigConditionClassFlagsValue4, // Hunter
      GameDefaults
          .definitionsConditionValueConfigConditionClassFlagsValue8, // Rogue
      GameDefaults
          .definitionsConditionValueConfigConditionClassFlagsValue16, // Priest
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue32, // Death Knight
      GameDefaults
          .definitionsConditionValueConfigConditionClassFlagsValue64, // Shaman
      GameDefaults
          .definitionsConditionValueConfigConditionClassFlagsValue128, // Mage
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue256, // Warlock
      GameDefaults.definitionsConditionErrorTypesConditionErrorTypeOptionsValue0, // None
      GameDefaults
          .definitionsConditionValueConfigConditionClassFlagsValue1024, // Druid
    ],
  ];

  /// Valid `item_template.subclass` options for [itemClass].
  ///
  /// Excludes the unused placeholder slots `0` and `10` for `ITEM_CLASS_GLYPH`
  /// (`ItemTemplate.h::ItemSubclassGlyph` only defines `1..9, 11`).
  static Map<int, String> itemSubclassOptions(int itemClass) {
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
