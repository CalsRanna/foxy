import 'package:foxy/feature/game_data/spell/repository/skill_line_category_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_line_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_item_enchantment_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_range_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/talent_tab_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

/// Locale picker delegates for the `spell` game-data domain.
class SpellLocalePickerDelegates {
  static final instance = SpellLocalePickerDelegates._();

  static DbcLocaleFieldEditorDelegate get dbcSkillLineAlternateVerb =>
      instance._dbcSkillLineAlternateVerb;

  static DbcLocaleFieldEditorDelegate get dbcSkillLineCategoryName =>
      instance._dbcSkillLineCategoryName;

  static DbcLocaleFieldEditorDelegate get dbcSkillLineDescription =>
      instance._dbcSkillLineDescription;

  static DbcLocaleFieldEditorDelegate get dbcSkillLineDisplayName =>
      instance._dbcSkillLineDisplayName;

  static DbcLocaleFieldEditorDelegate get dbcSpellAuraDescription =>
      instance._dbcSpellAuraDescription;

  static DbcLocaleFieldEditorDelegate get dbcSpellDescription =>
      instance._dbcSpellDescription;

  static DbcLocaleFieldEditorDelegate get dbcSpellItemEnchantmentName =>
      instance._dbcSpellItemEnchantmentName;

  static DbcLocaleFieldEditorDelegate get dbcSpellName =>
      instance._dbcSpellName;

  static DbcLocaleFieldEditorDelegate get dbcSpellNameSubtext =>
      instance._dbcSpellNameSubtext;

  static DbcLocaleFieldEditorDelegate get dbcSpellRangeDisplayName =>
      instance._dbcSpellRangeDisplayName;

  static DbcLocaleFieldEditorDelegate get dbcSpellRangeDisplayNameShort =>
      instance._dbcSpellRangeDisplayNameShort;

  static DbcLocaleFieldEditorDelegate get dbcTalentTabName =>
      instance._dbcTalentTabName;

  late final _dbcSkillLineAlternateVerb =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.skillLineAlternateVerb,
        () => GetIt.instance.get<SkillLineRepository>(),
        (repo, id, field) => repo.getSkillLineLocales(id, field),
        (repo, id, field, values) =>
            repo.updateSkillLineLocales(id, field, values),
      );

  late final _dbcSkillLineCategoryName =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.skillLineCategoryName,
        () => GetIt.instance.get<SkillLineCategoryRepository>(),
        (repo, id, field) => repo.getSkillLineCategoryLocales(id, field),
        (repo, id, field, values) =>
            repo.updateSkillLineCategoryLocales(id, field, values),
      );

  late final _dbcSkillLineDescription =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.skillLineDescription,
        () => GetIt.instance.get<SkillLineRepository>(),
        (repo, id, field) => repo.getSkillLineLocales(id, field),
        (repo, id, field, values) =>
            repo.updateSkillLineLocales(id, field, values),
      );

  late final _dbcSkillLineDisplayName =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.skillLineDisplayName,
        () => GetIt.instance.get<SkillLineRepository>(),
        (repo, id, field) => repo.getSkillLineLocales(id, field),
        (repo, id, field, values) =>
            repo.updateSkillLineLocales(id, field, values),
      );

  late final _dbcSpellAuraDescription =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.spellAuraDescription,
        () => GetIt.instance.get<SpellRepository>(),
        (repo, id, field) => repo.getSpellLocales(id, field),
        (repo, id, field, values) => repo.updateSpellLocales(id, field, values),
      );

  late final _dbcSpellDescription = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.spellDescription,
    () => GetIt.instance.get<SpellRepository>(),
    (repo, id, field) => repo.getSpellLocales(id, field),
    (repo, id, field, values) => repo.updateSpellLocales(id, field, values),
  );

  late final _dbcSpellItemEnchantmentName =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.spellItemEnchantmentName,
        () => GetIt.instance.get<SpellItemEnchantmentRepository>(),
        (repo, id, field) => repo.getSpellItemEnchantmentLocales(id, field),
        (repo, id, field, values) =>
            repo.updateSpellItemEnchantmentLocales(id, field, values),
      );

  late final _dbcSpellName = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.spellName,
    () => GetIt.instance.get<SpellRepository>(),
    (repo, id, field) => repo.getSpellLocales(id, field),
    (repo, id, field, values) => repo.updateSpellLocales(id, field, values),
  );

  late final _dbcSpellNameSubtext = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.spellNameSubtext,
    () => GetIt.instance.get<SpellRepository>(),
    (repo, id, field) => repo.getSpellLocales(id, field),
    (repo, id, field, values) => repo.updateSpellLocales(id, field, values),
  );

  late final _dbcSpellRangeDisplayName =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.spellRangeDisplayName,
        () => GetIt.instance.get<SpellRangeRepository>(),
        (repo, id, field) => repo.getSpellRangeLocales(id, field),
        (repo, id, field, values) =>
            repo.updateSpellRangeLocales(id, field, values),
      );

  late final _dbcSpellRangeDisplayNameShort =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.spellRangeDisplayNameShort,
        () => GetIt.instance.get<SpellRangeRepository>(),
        (repo, id, field) => repo.getSpellRangeLocales(id, field),
        (repo, id, field, values) =>
            repo.updateSpellRangeLocales(id, field, values),
      );

  late final _dbcTalentTabName = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.talentTabName,
    () => GetIt.instance.get<TalentTabRepository>(),
    (repo, id, field) => repo.getTalentTabLocales(id, field),
    (repo, id, field, values) => repo.updateTalentTabLocales(id, field, values),
  );

  SpellLocalePickerDelegates._();
}
