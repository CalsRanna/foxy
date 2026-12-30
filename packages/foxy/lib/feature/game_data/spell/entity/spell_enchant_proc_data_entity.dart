import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_enchant_proc_data_entity.g.dart';

/// Weapon enchantment proc overrides (`spell_enchant_proc_data`).
@FoxyBriefEntity()
@FoxyFullEntity(table: 'spell_enchant_proc_data')
class SpellEnchantProcDataEntity with _SpellEnchantProcDataEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuSpellItemEnchantmentTitle,
    table: 'foxy.dbc_spell_item_enchantment',
    column: 'ID',
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellEnchantProcDataCustomChance,
    specialValues: {
      0: FoxyMetadataMessages.spellEnchantProcDataCustomChanceSpecialValues,
    },
    description:
        FoxyMetadataMessages.spellEnchantProcDataCustomChanceDescription,
  )
  @FoxyFullField('customChance')
  final int customChance;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellEnchantProcDataPpmChance,
    description: FoxyMetadataMessages.spellEnchantProcDataPpmChanceDescription,
  )
  @FoxyFullField('PPMChance')
  final double ppmChance;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellEnchantProcDataProcEx,
    flags: SpellFlags.spellProcHitMaskOptions,
  )
  @FoxyFullField('procEx')
  final int procEx;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellEnchantProcDataAttributeMask,
    flags: SpellFlags.enchantProcAttributeMaskOptions,
  )
  @FoxyFullField('attributeMask')
  final int attributeMask;

  const SpellEnchantProcDataEntity({
    this.entry = 0,
    this.customChance = 0,
    this.ppmChance = 0,
    this.procEx = 0,
    this.attributeMask = 0,
  });

  factory SpellEnchantProcDataEntity.fromJson(Map<String, dynamic> json) =>
      _SpellEnchantProcDataEntityMixin.fromJson(json);
}
